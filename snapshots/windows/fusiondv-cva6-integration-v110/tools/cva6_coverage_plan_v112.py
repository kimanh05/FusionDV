#!/usr/bin/env python3
"""FusionDV CVA6 coverage-aware planner with verified round feedback.

Reads a REAL normalized CVA6 report using the EXISTING FusionDV coverage adapter.
Builds bounded target candidates from exact, observed missing bin names.
Optionally asks Windows-hosted Ollama/Qwen to pick a candidate with measured prior-round feedback.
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


def validated_feedback(path: Path, report):
    """Load REAL prior-round DUT feedback; reject mismatches to current coverage.

    A completion PASS is not architectural ISA equivalence, and raw newly-hit
    bins are not proof that a planner decision caused the coverage increase.
    """
    data = json.loads(path.read_text(encoding="utf-8"))
    required = ("agent_selected", "execution", "baseline_bins", "result_bins",
                "new_bins", "target_bins", "new_target_hits",
                "remaining_target_bins", "architectural_equivalence")
    if any(k not in data for k in required):
        raise ValueError(f"Incomplete prior-round feedback: missing {[k for k in required if k not in data]}")
    if data["agent_selected"] not in {a["id"] for a in ACTIONS}:
        raise ValueError("Prior action is not part of the approved action registry")
    if data["execution"] != "DUT_COMPLETED":
        raise ValueError("Cannot treat incomplete prior execution as measured feedback")
    start, end, delta = (data[k] for k in ("baseline_bins", "result_bins", "new_bins"))
    if any(type(x) is not int or x < 0 for x in (start, end, delta)):
        raise ValueError("Invalid numeric coverage fields in feedback")
    if end != report.covered or delta != end - start:
        raise ValueError("Prior feedback totals are inconsistent with current RTL coverage")
    targets, new, remaining = (data[k] for k in ("target_bins", "new_target_hits", "remaining_target_bins"))
    if not all(isinstance(x, list) and all(isinstance(v, str) for v in x) for x in (targets, new, remaining)):
        raise ValueError("Feedback target fields must contain bin-name lists")
    if (len(set(targets)) != len(targets) or len(set(new)) != len(new)
            or len(set(remaining)) != len(remaining)
            or set(new) & set(remaining) or set(targets) != set(new) | set(remaining)):
        raise ValueError("Target-hit and missing-bin lists in feedback are inconsistent")
    now = report.active_bins
    if not set(targets) <= set(now):
        raise ValueError("Feedback references bin IDs missing from current RTL coverage")
    if any(now[bid].hits == 0 for bid in new) or any(now[bid].hits != 0 for bid in remaining):
        raise ValueError("Prior feedback target hits do not match current RTL report")
    return {
        "previous_action": data["agent_selected"],
        "generator": data.get("generator", "UNKNOWN"),
        "previous_dut_execution": data["execution"],
        "previous_coverage_bins": {"before": start, "after": end, "delta": delta},
        "previous_target_bins": {"total": len(targets), "newly_hit": len(new),
                                 "still_missing": len(remaining), "still_missing_ids": remaining},
        "architectural_equivalence": data["architectural_equivalence"],
        "interpretation": "Measured RTL bin delta, not proof of ISA equivalence or causal improvement over baseline",
    }


def windows_ollama_choose(report, candidates, model: str, timeout: int, feedback=None):
    if not shutil.which("powershell.exe"):
        raise RuntimeError("powershell.exe not found: this mode expects Ollama running on Windows")
    system = (
        "You are the coverage-aware planner for FusionDV on CVA6. Select ONE id from "
        "the candidates supplied. These are tentative EXPERIMENT PREFLIGHTS, not verified "
        "test generators. Do not claim any coverage bin HIT, closure, or backend execution. "
        "Use target evidence, feasibility, and prior verified feedback if provided; "
        "prior coverage improvement is NOT proof of causal superiority over random selection. "
        "Do not claim prior architectural equivalence passed unless explicitly proven. "
        "Return only JSON with: action_id (exact candidate id), reason (brief), "
        "first_check (brief)."
    )
    context = {
        "dut": report.dut,
        "dut_config": report.dut_config,
        "model_id": report.model_id,
        "rtl_coverage": {"covered": report.covered, "total": report.total},
        "candidates": candidates,
        "verified_previous_round_feedback": feedback,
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
    p.add_argument("--feedback", type=Path, help="Measured prior-round DUT feedback JSON; validated against --report")
    p.add_argument("--model", default="qwen3:4b-instruct")
    p.add_argument("--llm-timeout", type=int, default=120)
    a = p.parse_args()
    report = load_report(a.report)
    if report.origin != "rtl" or report.aggregation != "cumulative":
        p.error("Requires an RTL cumulative coverage report; no synthetic data")
    feedback = validated_feedback(a.feedback, report) if a.feedback else None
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
        "verified_previous_round_feedback": feedback,
        "planner": "WINDOWS_OLLAMA_QWEN" if a.llm else "CANDIDATES_ONLY",
        "decision": None,
        "execution": "NOT_RUN",
        "closure_claim": "NOT_ESTABLISHED",
    }
    if a.llm:
        result["decision"] = windows_ollama_choose(report, candidates, a.model, a.llm_timeout, feedback)
        result["decision"]["execution_ready"] = False
    a.out.parent.mkdir(parents=True, exist_ok=True)
    a.out.write_text(json.dumps(result, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"RTL coverage: {report.covered}/{report.total}, missing {report.total-report.covered}")
    if feedback:
        prev = feedback["previous_target_bins"]
        print(f"VERIFIED PRIOR FEEDBACK: {feedback['previous_action']}; targets newly hit {prev['newly_hit']}/{prev['total']}; current missing {prev['still_missing']}")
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
    except (RuntimeError, ValueError, OSError, json.JSONDecodeError, subprocess.TimeoutExpired) as e:
        print(f"PLANNING_FAILED: {e}", file=sys.stderr)
        raise SystemExit(1)
