#!/usr/bin/env python3
"""FusionDV CVA6 coverage-aware plan-only extension.

Reads a REAL normalized CVA6 report using the EXISTING FusionDV coverage adapter.
Builds bounded target candidates from exact, observed missing bin names.
Optionally asks the existing Windows-hosted Ollama/Qwen model to pick a candidate.
DOES NOT execute a generator, DUT, or fuzzing backend, and never claims closure.
Place this tool under FusionDV/tools/ in the WSL source copy.
"""
from __future__ import annotations

import argparse
import base64
import json
from pathlib import Path
import shutil
import subprocess
import sys
from datetime import datetime, timezone

ROOT = Path(__file__).resolve().parents[1]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))
from src.coverage.coverage_adapter import load_report


ACTIONS = (
    {
        "id": "SEQ_COMPRESSED_CONTROL",
        "strategy": "SEQUENCE",
        "backend": "RISCV-DV PyFlow",
        "target": "Compressed control flow",
        "selector": lambda x: x.startswith("cg_compressed.cp_c_ctrl_opcode.")
        or x.startswith("cg_compressed.cp_branch_outcome."),
        "preflight": "Verify PyFlow branch/jump generation with +no_branch_jump=0 in a single new seed; inspect generated .S before CVA6 execution.",
        "execution_ready": False,
    },
    {
        "id": "DATA_M_DIVISION_CORNERS",
        "strategy": "DATA",
        "backend": "DRVFuzz upstream",
        "target": "Remaining M-extension divisor cases",
        "selector": lambda x: x in {
            "cg_m_ext.cross_div_opcode_divisor_zero.DIVW_x_divisor_zero",
            "cg_m_ext.cross_div_opcode_divisor_zero.REMU_x_divisor_nonzero",
            "cg_m_ext.cp_operand_corner.max_signed",
            "cg_m_ext.cp_operand_corner.min_signed",
        },
        "preflight": "Verify original DRVFuzz produces exact RV64M opcode/operand cases and exports a CVA6-loadable program; existing v1.10 DIV_OVERFLOW goal is not an exact mapping.",
        "execution_ready": False,
    },
    {
        "id": "SEQ_ATOMIC_SUPPORT",
        "strategy": "SEQUENCE",
        "backend": "RISCV-DV PyFlow",
        "target": "LR/SC/AMO A-extension",
        "selector": lambda x: x.startswith("cg_atomic."),
        "preflight": "Confirm the installed PyFlow release supports and actually emits A-extension LR/SC/AMO tests with legal writable memory; do not assume available.",
        "execution_ready": False,
    },
)


def make_candidates(report):
    holes = {b.id for b in report.bins if b.enabled and b.hits == 0}
    candidates = []
    for definition in ACTIONS:
        bins = sorted(x for x in holes if definition["selector"](x))
        if not bins:
            continue
        candidates.append({
            "id": definition["id"],
            "target": definition["target"],
            "strategy": definition["strategy"],
            "backend": definition["backend"],
            "missing_bin_count": len(bins),
            "example_bin_ids": bins[:12],
            "preflight": definition["preflight"],
            "execution_ready": definition["execution_ready"],
        })

    # 'ignore_bins' is declared in local m_ext_cov.sv for these unsigned cross cases.
    # Their presence in .dat requires build/tool review, not a HIT claim or auto-exclusion.
    review = sorted(x for x in holes if x.startswith("cg_m_ext.cross_div_opcode_signed_overflow.")
                    and any(("." + op + "_x_") in x for op in ("DIVU", "DIVUW", "REMU", "REMUW")))
    return candidates, review


def windows_ollama_choose(report, candidates, model: str, timeout: int):
    if not shutil.which("powershell.exe"):
        raise RuntimeError("powershell.exe not found: this mode expects Ollama running on Windows")
    system = (
        "You are the coverage-aware planner for FusionDV on CVA6. Select ONE id from "
        "the candidates supplied. These are tentative EXPERIMENT PREFLIGHTS, not verified "
        "test generators. Do not claim any coverage bin HIT, closure, or backend execution. "
        "Use target evidence and feasibility, not only a count of missing bins. "
        "Return only JSON with: action_id (exact candidate id), reason (brief), "
        "first_check (brief)."
    )
    context = {
        "dut": report.dut,
        "dut_config": report.dut_config,
        "model_id": report.model_id,
        "rtl_coverage": {"covered": report.covered, "total": report.total},
        "candidates": candidates,
        "notes": (
            "Unsigned DIVU/DIVUW/REMU/REMUW signed-overflow cross bins are excluded "
            "from action candidates pending ignore_bins/build consistency audit. "
            "Native BMCFuzz formal backend is not configured."
        ),
    }
    payload = {
        "model": model, "stream": False, "format": "json",
        "options": {"temperature": 0, "num_predict": 250},
        "messages": [
            {"role": "system", "content": system},
            {"role": "user", "content": json.dumps(context, ensure_ascii=False)},
        ],
    }
    payload64 = base64.b64encode(json.dumps(payload, ensure_ascii=False).encode("utf-8")).decode("ascii")
    ps = (
        "[Console]::OutputEncoding=[System.Text.Encoding]::UTF8\n"
        f"$body=[System.Text.Encoding]::UTF8.GetString([Convert]::FromBase64String('{payload64}'))\n"
        "try {\n"
        f" $r=Invoke-RestMethod -Uri 'http://127.0.0.1:11434/api/chat' -Method POST -ContentType 'application/json; charset=utf-8' -Body $body -TimeoutSec {timeout}\n"
        " Write-Output $r.message.content\n"
        "} catch { [Console]::Error.WriteLine($_.Exception.Message); exit 1 }\n"
    )
    encoded_command = base64.b64encode(ps.encode("utf-16le")).decode("ascii")
    done = subprocess.run(
        ["powershell.exe", "-NoProfile", "-NonInteractive", "-EncodedCommand", encoded_command],
        text=True, capture_output=True, timeout=timeout + 20,
    )
    if done.returncode != 0:
        raise RuntimeError(f"Windows Ollama call failed (rc={done.returncode}): {done.stderr.strip()[:600]}")
    try:
        raw = json.loads(done.stdout.strip())
    except json.JSONDecodeError as ex:
        raise RuntimeError(f"Qwen response is not valid JSON: {done.stdout[:400]!r}") from ex
    allowed = {x["id"] for x in candidates}
    if not isinstance(raw, dict) or raw.get("action_id") not in allowed:
        raise RuntimeError(f"Qwen selected an unrecognized action; allowlist={sorted(allowed)}; response={raw!r}")
    return {"action_id": raw["action_id"],
            "reason": str(raw.get("reason", ""))[:500],
            "first_check": str(raw.get("first_check", ""))[:500]}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--report", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--llm", action="store_true", help="Ask Windows Ollama/Qwen for a plan-only candidate selection")
    p.add_argument("--model", default="qwen3:4b-instruct")
    p.add_argument("--llm-timeout", type=int, default=120)
    a = p.parse_args()
    report = load_report(a.report)
    if report.origin != "rtl" or report.aggregation != "cumulative":
        p.error("Requires an RTL cumulative coverage report; no synthetic data")
    candidates, ignored_review = make_candidates(report)
    if not candidates:
        p.error("No supported coverage goal candidates found in uncovered bins")
    result = {
        "created_at_utc": datetime.now(timezone.utc).isoformat(),
        "run_id": report.run_id,
        "source_report": str(a.report.resolve()),
        "dut": report.dut,
        "model_id": report.model_id,
        "coverage": {"covered": report.covered, "total": report.total,
                     "missing": report.total - report.covered},
        "unsigned_overflow_cross_bin_review": {"count": len(ignored_review), "bin_ids": ignored_review,
             "note": "SV declares ignore_bins; Verilator database still contains these. No denominator adjustment pending audit."},
        "candidates": candidates,
        "planner": "WINDOWS_OLLAMA_QWEN" if a.llm else "CANDIDATES_ONLY",
        "decision": None,
        "execution": "NOT_RUN",
        "closure_claim": "NOT_ESTABLISHED",
    }
    if a.llm:
        result["decision"] = windows_ollama_choose(report, candidates, a.model, a.llm_timeout)
        result["decision"]["execution_ready"] = False
    a.out.parent.mkdir(parents=True, exist_ok=True)
    a.out.write_text(json.dumps(result, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"RTL coverage: {report.covered}/{report.total}, missing {report.total-report.covered}")
    for c in candidates:
        print(f"CANDIDATE {c['id']}: {c['missing_bin_count']} missing bins; strategy={c['strategy']} (requires preflight)")
    print(f"Unsigned cross bins needing review (no auto-exclude): {len(ignored_review)}")
    if result["decision"]:
        print("QWEN SELECTED:", result["decision"]["action_id"])
        print("REASON:", result["decision"]["reason"])
        print("FIRST CHECK:", result["decision"]["first_check"])
    print("EXECUTION=NOT_RUN; CLOSURE_CLAIM=NOT_ESTABLISHED")
    print("OUTPUT:", a.out)


if __name__ == "__main__":
    try:
        main()
    except (RuntimeError, subprocess.TimeoutExpired) as e:
        print(f"PLANNING_FAILED: {e}", file=sys.stderr)
        raise SystemExit(1)
