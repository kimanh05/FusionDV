#!/usr/bin/env python3
"""FusionDV v0.9.3 unified ISS backend runner.

DATA -> original DRVFuzz adapter (via existing Windows agent/WSL integration)
SEQUENCE -> original RISCV-DV PyFlow + GCC + Spike, via WSL pipeline

Routing is deterministic. Optional DATA 'llm' selects DRVFuzz SDModel params;
it does NOT route between tools. No SimFuzz, BMCFuzz or DUT coverage.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import importlib.util
import json
import os
from pathlib import Path
import re
import secrets
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[2]
DATA_GOALS = ("DIV_OVERFLOW", "DIV_BY_ZERO_NONZERO", "REM_OVERFLOW", "REM_BY_ZERO_NEGATIVE")
SEQUENCE_GOALS = ("LW_ADD_ADJACENT_RAW",)
ALL_GOALS = DATA_GOALS + SEQUENCE_GOALS
VALID_STATUSES = {"HIT", "MISS", "UNVERIFIED", "OBSERVED_UNVERIFIED", "FAIL"}


def goal_strategy(goal: str) -> str:
    if goal in DATA_GOALS:
        return "DATA"
    if goal in SEQUENCE_GOALS:
        return "SEQUENCE"
    raise ValueError(f"Unknown goal {goal!r}; valid goals: {', '.join(ALL_GOALS)}")


def plan_for_attempt(goal: str, policy: str, attempt: int, fixed_prob: float, profile: str) -> dict:
    strategy = goal_strategy(goal)
    if strategy == "DATA":
        prob = fixed_prob if policy == "fixed" else (0.5, 0.75, 1.0)[min(attempt - 1, 2)]
        return {"goal_id": goal, "strategy": strategy, "backend": "DRVFuzz",
                "sdmodel": True, "sdmodel_probability": prob,
                "note": "goal_id is tracking metadata, not a DRVFuzz generation constraint"}
    active_profile = profile if policy == "fixed" else ("hazard", "combined", "random")[(attempt - 1) % 3]
    return {"goal_id": goal, "strategy": strategy, "backend": "RISCV-DV_PyFlow",
            "profile": active_profile, "note": "hazard profiles do not guarantee LW->ADD RAW"}


def load_agent():
    path = ROOT / "src/agent/fusiondv_agent_v07.py"
    if not path.is_file():
        raise FileNotFoundError(path)
    spec = importlib.util.spec_from_file_location("fusiondv_v093_legacy_agent", path)
    if spec is None or spec.loader is None:
        raise RuntimeError(f"Could not import {path}")
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    return module


def execute_data(goal: str, planned: dict, options, prior: dict | None) -> dict:
    if os.name != "nt":
        raise RuntimeError("DATA v0.9.3 requires Windows Python because its existing agent uses wsl.exe")
    agent = load_agent()
    if options.policy == "llm":
        previous = None if prior is None else {"attempt": prior["attempt"],
                  "last_goal_result": prior["status"], "last_plan": prior["plan"]}
        action = agent.llm_plan(goal, previous, options.model, "drvfuzz", options.ollama_url)
    else:
        action = agent.validate_plan(goal, "run_drvfuzz_sdmodel", {
            "goal_id": goal, "sdmodel": planned["sdmodel"],
            "sdmodel_probability": planned["sdmodel_probability"]}, "drvfuzz")
    feedback = agent.run_drvfuzz(action, options.distro, options.wsl_timeout, options.spike_timeout)
    if feedback.get("goal_id") != goal or feedback.get("execution_mode") != "SPIKE_ISS":
        raise RuntimeError("DATA integrity check failed: goal or scope mismatch")
    if feedback.get("backend") != "DRVFuzz" or feedback.get("tohost_exit_signal") is not True:
        raise RuntimeError("DATA integrity check failed: backend or tohost mismatch")
    status = feedback.get("status")
    if status not in VALID_STATUSES:
        raise RuntimeError(f"Unsupported DATA status: {status!r}")
    return {"status": status, "plan": action, "feedback": feedback}


def execute_sequence(goal: str, planned: dict, options, run_id: str, attempt: int) -> dict:
    if os.name != "nt":
        raise RuntimeError("SEQUENCE via unified runner currently requires Windows/WSL; for native WSL use tools/sequence_pipeline_v093.py")
    agent = load_agent()
    script = ROOT / "tools/sequence_pipeline_v093.py"
    if not script.is_file():
        raise FileNotFoundError(f"Missing {script}. Install v0.9.3 pipeline first.")
    seq_run_id = f"{run_id}_a{attempt:02d}"
    cmd = ["python3", agent.to_wsl_path(script), "run", "--run-id", seq_run_id,
           "--profile", planned["profile"], "--seed", str(options.seed + attempt - 1),
           "--instr-cnt", str(options.instr_cnt), "--hazard-ratio", str(options.hazard_ratio),
           "--loadstore-ratio", str(options.loadstore_ratio),
           "--gen-timeout", str(options.gen_timeout), "--spike-timeout", str(options.spike_timeout)]
    max_time = options.gen_timeout + options.gcc_timeout + options.spike_timeout + 180
    # Separate stdout from result JSON; avoid using output lines as untrusted paths beyond /home/.
    proc = agent.call_wsl(options.distro, cmd, max_time)
    markers = [line.partition("FEEDBACK_JSON=")[2].strip() for line in proc.stdout.splitlines()
               if line.startswith("FEEDBACK_JSON=")]
    if proc.returncode not in (0, 4) or len(markers) != 1:
        raise RuntimeError(f"SEQUENCE failed rc={proc.returncode}; stdout={proc.stdout[-1300:]}; stderr={proc.stderr[-800:]}")
    path = markers[0]
    if not re.fullmatch(r"/[\w./-]+/sequence_feedback_v093\.json", path) or ".." in Path(path).parts:
        raise RuntimeError("Unexpected SEQUENCE feedback path")
    read = agent.call_wsl(options.distro, ["cat", path], 30)
    if read.returncode != 0:
        raise RuntimeError(f"Could not read SEQUENCE feedback: {read.stderr[-500:]}")
    feedback = json.loads(read.stdout)
    if feedback.get("goal_id") != goal or feedback.get("execution_mode") != "SPIKE_ISS_TRACE_ONLY":
        raise RuntimeError("SEQUENCE integrity check failed: goal or scope mismatch")
    if feedback.get("dut_coverage_measured") is not False:
        raise RuntimeError("SEQUENCE unexpectedly reports DUT coverage")
    status = feedback.get("status")
    if status not in VALID_STATUSES:
        raise RuntimeError(f"Unsupported SEQUENCE status: {status!r}")
    if (proc.returncode == 4) != (status == "FAIL"):
        raise RuntimeError("SEQUENCE process/status mismatch")
    return {"status": status, "plan": planned, "feedback": feedback,
            "feedback_path_wsl": path, "pipeline_stdout_tail": proc.stdout[-1800:]}


def main(argv=None) -> int:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--goal", choices=ALL_GOALS, required=True)
    p.add_argument("--policy", choices=("fixed", "rule", "llm"), default="fixed",
                   help="LLM is available for DATA parameter selection only, NOT multi-backend routing")
    p.add_argument("--budget", type=int, default=1)
    p.add_argument("--fixed-prob", type=float, default=1.0)
    p.add_argument("--profile", choices=("hazard", "random", "combined"), default="hazard")
    p.add_argument("--seed", type=int, default=43)
    p.add_argument("--instr-cnt", type=int, default=300)
    p.add_argument("--hazard-ratio", type=int, default=4)
    p.add_argument("--loadstore-ratio", type=int, default=4)
    p.add_argument("--gen-timeout", type=int, default=240)
    p.add_argument("--gcc-timeout", type=int, default=120)
    p.add_argument("--spike-timeout", type=int, default=30)
    p.add_argument("--wsl-timeout", type=int, default=300)
    p.add_argument("--distro", default="Ubuntu")
    p.add_argument("--model", default="qwen3:4b-instruct")
    p.add_argument("--ollama-url", default="http://localhost:11434/api/chat")
    p.add_argument("--dry-run", action="store_true", help="Show routing and planned actions; DO NOT call a backend")
    opts = p.parse_args(argv)
    if not 1 <= opts.budget <= 20:
        p.error("--budget must be 1..20")
    if opts.fixed_prob not in (0.0, 0.25, 0.5, 0.75, 1.0):
        p.error("--fixed-prob must be 0, .25, .5, .75 or 1")
    if opts.policy == "llm" and goal_strategy(opts.goal) == "SEQUENCE":
        p.error("LLM sequence selection is not implemented; use --policy fixed or rule")
    if opts.instr_cnt < 200 or opts.hazard_ratio < 1 or opts.loadstore_ratio < 1:
        p.error("SEQUENCE params must satisfy instr_cnt>=200 and ratios>=1")
    if opts.instr_cnt * min(opts.hazard_ratio, opts.loadstore_ratio) // 1000 < 1:
        p.error("SEQUENCE stream ratios too low to insert one stream")
    if min(opts.gen_timeout, opts.gcc_timeout, opts.spike_timeout, opts.wsl_timeout) < 1:
        p.error("all timeouts must be positive")
    plans = [plan_for_attempt(opts.goal, opts.policy if opts.policy != "llm" else "fixed",
                              i, opts.fixed_prob, opts.profile) for i in range(1, opts.budget+1)]
    if opts.dry_run:
        print(json.dumps({"execution": "NOT_RUN", "routing": "DETERMINISTIC",
                          "goal_id": opts.goal, "policy": opts.policy, "plans": plans,
                          "llm_note": "LLM DATA action is selected live, not in this dry-run" if opts.policy == "llm" else None,
                          "dut_coverage_measured": False}, indent=2))
        return 0
    if os.name != "nt":
        print("ERROR: Unified execute should run in Windows PowerShell (WSL native sequence can use pipeline CLI).", file=sys.stderr)
        return 2
    run_id = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ_") + secrets.token_hex(3)
    output_dir = ROOT / "experiments" / "runs_v093" / run_id
    output_dir.mkdir(parents=True, exist_ok=False)
    attempts = []
    started = time.perf_counter()
    status = "ERROR"
    prior = None
    try:
        for i, plan in enumerate(plans, 1):
            print(f"ATTEMPT {i}/{opts.budget} goal={opts.goal} backend={plan['backend']} policy={opts.policy}", flush=True)
            t0 = time.perf_counter()
            try:
                if plan["strategy"] == "DATA":
                    response = execute_data(opts.goal, plan, opts, prior)
                else:
                    response = execute_sequence(opts.goal, plan, opts, run_id, i)
                status = response["status"]
                record = {"attempt": i, "status": status, "seconds": round(time.perf_counter()-t0, 3), **response}
                attempts.append(record)
                prior = record
                print(f"  -> {status} ({record['seconds']} s)", flush=True)
                if status in ("HIT", "FAIL"):
                    break
            except Exception as exc:
                status = "ERROR"
                error = {"attempt": i, "status": status,
                         "seconds": round(time.perf_counter()-t0, 3), "plan": plan,
                         "error": f"{type(exc).__name__}: {exc}"}
                attempts.append(error)
                print(f"  -> ERROR: {error['error']}", file=sys.stderr)
                break
    except KeyboardInterrupt:
        status = "INTERRUPTED"
    summary = {"schema_version": "fusiondv.v093.iss.1", "run_id": run_id,
               "goal_id": opts.goal, "strategy": goal_strategy(opts.goal),
               "router": "DETERMINISTIC_GOAL_REGISTRY", "policy": opts.policy,
               "status": status, "attempts_used": len(attempts), "budget": opts.budget,
               "total_seconds": round(time.perf_counter()-started, 3),
               "execution_scope": "ISS_ONLY", "dut_functional_coverage_measured": False,
               "simfuzz_integrated": False, "bmc_integrated": False,
               "attempts": attempts}
    result = output_dir / "result.json"
    result.write_text(json.dumps(summary, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"=== FusionDV v0.9.3: {status} | {goal_strategy(opts.goal)} | {len(attempts)}/{opts.budget} attempt(s) ===")
    print(f"RESULT_JSON={result}")
    return 1 if status in ("ERROR", "FAIL", "INTERRUPTED") else 0

if __name__ == "__main__":
    raise SystemExit(main())
