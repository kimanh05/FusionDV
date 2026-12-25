#!/usr/bin/env python3
"""FusionDV v0.8: real DRVFuzz+Spike ISS benchmark (Windows/WSL).

Four policies get the SAME initial v0.5 RISCV-DV ISS baseline and the SAME
maximum number of NEW DRVFuzz executions per independent trial:
  fixed_off, fixed_on, rule, llm

Each DRVFuzz run is random; this version cannot pair seeds. Tool-call 'goal_id'
is tracking metadata ONLY, not a DRVFuzz generation constraint.
Results are ISS trace/oracle observations, NOT DUT functional coverage.

Put this next to fusiondv_agent_v07.py, fusiondv_drvfuzz_adapter.py and
fusiondv_trace_checker.py in C:\\Users\\kiman\\FusionDV; run from Windows PowerShell.
"""
from __future__ import annotations

import argparse
import csv
from datetime import datetime, timezone
import importlib.util
import json
import math
from pathlib import Path
import secrets
import statistics
import sys
import time
from typing import Any

ROOT = Path(__file__).resolve().parents[1]
POLICIES = ("fixed_off", "fixed_on", "rule", "llm")
TRIAL_FIELDS = (
    "trial", "policy", "status", "closed_all", "hit_total", "hits_new", "remaining",
    "calls", "backend_seconds", "planner_seconds", "total_seconds", "instructions",
    "isa_results_checked", "errors", "run_id",
)


def utc_now() -> str:
    return datetime.now(timezone.utc).isoformat()


def write_json(path: Path, obj: Any) -> None:
    path.write_text(json.dumps(obj, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def append_jsonl(path: Path, obj: Any) -> None:
    with path.open("a", encoding="utf-8") as f:
        f.write(json.dumps(obj, ensure_ascii=False) + "\n")
        f.flush()


def load_jsonl(path: Path) -> list[dict[str, Any]]:
    if not path.is_file():
        return []
    rows = []
    for line_no, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        if not line.strip():
            continue
        try:
            val = json.loads(line)
        except json.JSONDecodeError as exc:
            raise ValueError(f"Malformed {path}:{line_no}") from exc
        if not isinstance(val, dict):
            raise ValueError(f"Expected JSON object at {path}:{line_no}")
        rows.append(val)
    return rows


def import_agent():
    # Import sibling v0.7 but don't run its command-line main().
    target = ROOT / "src/agent/fusiondv_agent_v07.py"
    if not target.is_file():
        raise FileNotFoundError(f"Missing {target}. Install the refactored src/ agent module.")
    spec = importlib.util.spec_from_file_location("fusiondv_agent_v07", target)
    if spec is None or spec.loader is None:
        raise RuntimeError(f"Could not import {target}")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def choose_focus(initial_missing: list[str], aggregate: dict[str, str]) -> str | None:
    return next((goal for goal in initial_missing if aggregate[goal] != "HIT"), None)


def fixed_plan(agent, goal: str, policy: str, fixed_prob: float) -> dict[str, Any]:
    enabled = policy == "fixed_on"
    return agent.validate_plan(
        goal, "run_drvfuzz_sdmodel",
        {"goal_id": goal, "sdmodel": enabled,
         "sdmodel_probability": fixed_prob if enabled else 0.0}, "drvfuzz",
    )


def choose_plan(agent, *, policy: str, goal: str,
                previous: dict[str, Any] | None, options) -> dict[str, Any]:
    if policy.startswith("fixed_"):
        return fixed_plan(agent, goal, policy, options.fixed_prob)
    if policy == "rule":
        return agent.rule_plan(goal, previous, "drvfuzz")
    if policy == "llm":
        return agent.llm_plan(goal, previous, options.model, "drvfuzz", options.ollama_url)
    raise ValueError(f"Unsupported policy {policy}")


def ensure_verified_feedback(agent, feedback: dict[str, Any], goal: str) -> None:
    if feedback.get("backend") != "DRVFuzz" or feedback.get("execution_mode") != "SPIKE_ISS":
        raise ValueError("Unexpected backend or measurement scope")
    if feedback.get("goal_id") != goal or feedback.get("tohost_exit_signal") is not True:
        raise ValueError("Goal metadata or tohost completion mismatch")
    statuses = feedback.get("all_goals")
    if not isinstance(statuses, dict) or set(statuses) != set(agent.GOALS):
        raise ValueError("Expected exactly 4 goal statuses")
    if any(s not in ("HIT", "MISS", "UNVERIFIED") for s in statuses.values()):
        raise ValueError("Unsafe/unknown goal status")
    metrics = feedback.get("metrics")
    if not isinstance(metrics, dict) or metrics.get("isa_result_mismatches") != 0:
        raise ValueError("Missing/failed independent ISA oracle")
    counts = feedback.get("goal_counts", {})
    for g in agent.GOALS:
        count = counts.get(g, {})
        events = count.get("matching_retired_instructions")
        passes = count.get("oracle_pass_count")
        if type(events) is not int or type(passes) is not int or not 0 <= passes <= events:
            raise ValueError(f"Invalid oracle counts for {g}")
        if statuses[g] == "HIT" and passes < 1:
            raise ValueError(f"HIT without an oracle-verified event for {g}")


def run_trial(agent, *, trial: int, policy: str, initial: dict[str, str],
              options, run_id: str, attempts_file: Path) -> dict[str, Any]:
    aggregate = dict(initial)
    initial_missing = [g for g in agent.GOALS if initial[g] == "MISS"]
    prev: dict[str, Any] | None = None
    prev_goal: str | None = None
    calls = 0
    planner_seconds = 0.0
    backend_seconds = 0.0
    instr = 0
    oracle_checks = 0
    error_msg = None
    start_total = time.perf_counter()

    print(f"  trial={trial:02d} policy={policy:9s} budget={options.budget}", flush=True)
    for slot in range(1, options.budget + 1):
        focus = choose_focus(initial_missing, aggregate)
        if focus is None:
            break
        if focus != prev_goal:
            prev = None
        attempt_number = 1 if prev is None else prev["attempt"] + 1
        planned_at = time.perf_counter()
        try:
            plan = choose_plan(agent, policy=policy, goal=focus, previous=prev, options=options)
            planner_elapsed = time.perf_counter() - planned_at
            planner_seconds += planner_elapsed
            if plan.get("tool") != "run_drvfuzz_sdmodel" or plan.get("goal_id") != focus:
                raise ValueError("Benchmark supports only original DRVFuzz backend")
        except Exception as exc:
            planner_seconds += time.perf_counter() - planned_at
            error_msg = f"Planner: {type(exc).__name__}: {exc}"
            append_jsonl(attempts_file, {"timestamp": utc_now(), "run_id": run_id,
                         "trial": trial, "policy": policy, "slot": slot,
                         "goal": focus, "phase": "plan", "error": error_msg})
            print(f"    ERROR {error_msg}", flush=True)
            break

        backend_at = time.perf_counter()
        try:
            feedback = agent.run_drvfuzz(plan, options.distro,
                                         options.wsl_timeout, options.spike_timeout)
            backend_elapsed = time.perf_counter() - backend_at
            backend_seconds += backend_elapsed
            calls += 1
            ensure_verified_feedback(agent, feedback, focus)
            for goal, outcome in feedback["all_goals"].items():
                if outcome == "HIT":
                    aggregate[goal] = "HIT"
            m = feedback["metrics"]
            instr += int(m.get("instruction_log_entries", 0))
            oracle_checks += int(m.get("isa_results_checked", 0))
            append_jsonl(attempts_file, {
                "timestamp": utc_now(), "run_id": run_id, "trial": trial,
                "policy": policy, "slot": slot, "goal": focus, "plan": plan,
                "planner_seconds": round(planner_elapsed, 3),
                "backend_seconds": round(backend_elapsed, 3),
                "feedback": feedback, "union_after": dict(aggregate),
            })
            prev = {"attempt": attempt_number, "last_plan": plan,
                    "last_goal_result": feedback["status"],
                    "last_all_iss_goals": feedback["all_goals"],
                    "important_note": "DRVFuzz goal_id is metadata, not a constraint"}
            prev_goal = focus
            found = sum(v == "HIT" for v in aggregate.values())
            print(f"    {slot}: target={focus} mode={'ON' if plan['sdmodel'] else 'OFF'} "
                  f"p={plan['sdmodel_probability']:.2f} "
                  f"observed={found}/{len(agent.GOALS)} "
                  f"backend={backend_elapsed:.2f}s", flush=True)
        except Exception as exc:
            backend_elapsed = time.perf_counter() - backend_at
            backend_seconds += backend_elapsed
            # An unsuccessful backend invocation still consumes the budget.
            calls += 1 if calls < slot else 0
            error_msg = f"Backend: {type(exc).__name__}: {exc}"
            append_jsonl(attempts_file, {"timestamp": utc_now(), "run_id": run_id,
                         "trial": trial, "policy": policy, "slot": slot,
                         "goal": focus, "plan": plan, "phase": "backend",
                         "backend_seconds": round(backend_elapsed, 3),
                         "error": error_msg})
            print(f"    ERROR {error_msg}", flush=True)
            break

    hits = sum(v == "HIT" for v in aggregate.values())
    remaining = [g for g in initial_missing if aggregate[g] != "HIT"]
    return {"timestamp": utc_now(), "run_id": run_id,
            "trial": trial, "policy": policy,
            "status": "ERROR" if error_msg else "OK",
            "closed_all": not remaining and not error_msg,
            "hit_total": hits, "hits_new": hits - sum(s == "HIT" for s in initial.values()),
            "remaining": remaining, "calls": calls,
            "backend_seconds": round(backend_seconds, 3),
            "planner_seconds": round(planner_seconds, 3),
            "total_seconds": round(time.perf_counter() - start_total, 3),
            "instructions": instr, "isa_results_checked": oracle_checks,
            "errors": 1 if error_msg else 0, "error_detail": error_msg,
            "aggregate_iss_goals": aggregate,
            "measurement_scope": "Spike ISS goals; NOT DUT functional coverage"}


def wilson95(successes: int, trials: int) -> list[float] | None:
    """95% Wilson binomial interval; descriptive only (not a causal estimate)."""
    if trials < 1:
        return None
    z = 1.959963984540054
    p = successes / trials
    denom = 1 + z * z / trials
    center = (p + z * z / (2 * trials)) / denom
    radius = z * math.sqrt((p * (1 - p) + z * z / (4 * trials)) / trials) / denom
    return [round(max(0.0, center - radius), 4),
            round(min(1.0, center + radius), 4)]


def mean_sd(values: list[float]) -> tuple[float | None, float | None]:
    if not values:
        return None, None
    return round(statistics.mean(values), 3), round(statistics.stdev(values), 3) if len(values) > 1 else 0.0


def summarise(rows: list[dict[str, Any]], policies: list[str], requested_trials: int,
              max_budget: int) -> dict[str, Any]:
    result: dict[str, Any] = {}
    for p in policies:
        p_rows = [r for r in rows if r["policy"] == p]
        ok = [r for r in p_rows if r["status"] == "OK"]
        closed = [r for r in ok if r["closed_all"]]
        success = len(closed)
        n_valid = len(ok)
        result[p] = {
            "completed_trials": len(p_rows), "valid_trials": n_valid,
            "error_trials": len(p_rows) - n_valid,
            "full_closure_trials": success,
            "closure_rate_valid": (round(success / n_valid, 4) if n_valid else None),
            "closure_rate_valid_wilson95": wilson95(success, n_valid),
            "closure_rate_all_completed": (round(success / len(p_rows), 4) if p_rows else None),
            "mean_hit_total_valid": mean_sd([r["hit_total"] for r in ok])[0],
            "mean_calls_valid": mean_sd([r["calls"] for r in ok])[0],
            "mean_calls_success": mean_sd([r["calls"] for r in closed])[0],
            "mean_backend_seconds_valid": mean_sd([r["backend_seconds"] for r in ok])[0],
            "mean_planner_seconds_valid": mean_sd([r["planner_seconds"] for r in ok])[0],
            "mean_total_seconds_valid": mean_sd([r["total_seconds"] for r in ok])[0],
            "mean_instructions_valid": mean_sd([r["instructions"] for r in ok])[0],
            "mean_isa_results_checked_valid": mean_sd([r["isa_results_checked"] for r in ok])[0],
        }
    return {"requested_trials_per_policy": requested_trials,
            "max_new_testcases_per_trial": max_budget,
            "scope": "Spike ISS, not DUT functional coverage",
            "stochastic_limitation": "No matched DRVFuzz RNG seeds; independent random samples",
            "policies": result}


def fmt(x: Any, percent: bool = False) -> str:
    if x is None:
        return "—"
    if percent:
        return f"{100 * float(x):.1f}%"
    return f"{float(x):.2f}" if isinstance(x, float) else str(x)


def write_reports(folder: Path, rows: list[dict[str, Any]], policies: list[str],
                  trials: int, budget: int, initial: dict[str, str]) -> None:
    result = summarise(rows, policies, trials, budget)
    result["updated_utc"] = utc_now()
    result["baseline_iss_goals"] = initial
    write_json(folder / "summary.json", result)
    with (folder / "trials.csv").open("w", newline="", encoding="utf-8-sig") as f:
        writer = csv.DictWriter(f, fieldnames=TRIAL_FIELDS)
        writer.writeheader()
        for row in rows:
            writer.writerow({k: json.dumps(row[k], ensure_ascii=False) if k == "remaining" else row.get(k)
                             for k in TRIAL_FIELDS})
    header = ["Policy", "Valid / done", "Errors", "4/4 (valid)",
              "95% CI", "Mean calls", "Mean end-to-end (s)", "Mean checked ISA"]
    table = ["| " + " | ".join(header) + " |", "|" + "---|" * len(header)]
    for p in policies:
        s = result["policies"][p]
        table.append("| " + " | ".join([
            p, f"{s['valid_trials']} / {s['completed_trials']}", str(s["error_trials"]),
            fmt(s["closure_rate_valid"], True),
            (" / ".join(fmt(x, True) for x in s["closure_rate_valid_wilson95"])
             if s["closure_rate_valid_wilson95"] else "—"),
            fmt(s["mean_calls_valid"]), fmt(s["mean_total_seconds_valid"]),
            fmt(s["mean_isa_results_checked_valid"]),
        ]) + " |")
    text = "\n".join([
        "# FusionDV v0.8 — DRVFuzz ISS Benchmark", "",
        f"Requested: {trials} independent trials/policy; budget <= {budget} new DRVFuzz executions/trial.",
        "", *table, "",
        "**Scope:** Four oracle-checked ISS trace conditions on Spike; NOT DUT functional coverage.",
        "All policies start from the same historical RISCV-DV v0.5 baseline ISS result.",
        "A goal HIT may be accumulated across separate Spike executions.",
        "'4/4' means all four conditions were observed in the suite, not one DUT run.",
        "DRVFuzz RNG seed cannot currently be controlled; trials are unpaired random samples.",
        "SDModel probability is injection probability, not probability of goal closure.",
        "Valid-rate excludes error trials; count errors separately. Wilson 95% intervals are descriptive only.",
        "Results are preliminary when N is small; overlapping CIs are not a formal policy superiority test.",
        "", "## Baseline", "", "```json", json.dumps(initial, indent=2), "```", "",
    ])
    (folder / "report.md").write_text(text, encoding="utf-8")


def parse_args(argv: list[str] | None = None):
    parser = argparse.ArgumentParser(description="Benchmark original DRVFuzz SDModel policies on Spike ISS (not DUT coverage)")
    parser.add_argument("--trials", type=int, default=3, help="Independent trials PER policy. Start with 3; use 30 later.")
    parser.add_argument("--budget", type=int, default=2, help="Maximum NEW DRVFuzz executions per trial, shared across holes.")
    parser.add_argument("--policies", nargs="+", choices=POLICIES, default=list(POLICIES))
    parser.add_argument("--fixed-prob", type=float, default=0.5, help="Constant SDModel probability in fixed_on policy")
    parser.add_argument("--baseline-history", type=Path, default=ROOT / "run_history_pipeline_v05.jsonl")
    parser.add_argument("--model", default="qwen3:4b-instruct")
    parser.add_argument("--ollama-url", default="http://localhost:11434/api/chat")
    parser.add_argument("--distro", default="Ubuntu")
    parser.add_argument("--spike-timeout", type=int, default=30)
    parser.add_argument("--wsl-timeout", type=int, default=300)
    parser.add_argument("--output", type=Path, default=None, help="Experiment output folder")
    parser.add_argument("--resume", action="store_true", help="Continue matching incomplete experiment")
    opts = parser.parse_args(argv)
    if opts.trials < 1 or opts.budget < 1 or opts.budget > 10:
        parser.error("--trials must be >=1 and --budget must be 1..10")
    if opts.fixed_prob not in (0.0, 0.25, 0.5, 0.75, 1.0):
        parser.error("--fixed-prob must be one of 0,0.25,0.5,0.75,1")
    if opts.spike_timeout < 1 or opts.wsl_timeout < opts.spike_timeout:
        parser.error("invalid timeouts")
    if len(opts.policies) != len(set(opts.policies)):
        parser.error("Duplicate policies not allowed")
    if opts.resume and opts.output is None:
        parser.error("--resume requires --output <existing folder>")
    return opts


def run(options, agent=None) -> Path:
    agent = agent or import_agent()
    baseline = agent.latest_baseline(options.baseline_history)
    initial = {g: baseline["summary"]["goals"][g]["iss_condition"] for g in agent.GOALS}
    if set(initial.values()) - {"HIT", "MISS"}:
        raise ValueError("Invalid baseline statuses")
    if all(status == "HIT" for status in initial.values()):
        raise ValueError("Baseline already HIT on all goals: no holes to benchmark")
    folder = (options.output or (ROOT / "benchmarks_v08" /
             (datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S") + "_" + secrets.token_hex(3)))).resolve()
    config = {"version": "v0.8", "trials": options.trials, "budget": options.budget,
              "policies": options.policies, "fixed_prob": options.fixed_prob,
              "model": options.model, "ollama_url": options.ollama_url,
              "distro": options.distro, "spike_timeout": options.spike_timeout,
              "wsl_timeout": options.wsl_timeout,
              "baseline_history": str(options.baseline_history.resolve()),
              "baseline_run": baseline.get("run_id"), "baseline_iss_goals": initial,
              "no_seed_pairing": True}
    cfg_path = folder / "config.json"
    if options.resume:
        if not cfg_path.is_file():
            raise ValueError(f"No config.json to resume in {folder}")
        previous = json.loads(cfg_path.read_text(encoding="utf-8"))
        if previous != config:
            raise ValueError("Resume config differs from original; use the exact same parameters")
    else:
        if folder.exists() and any(folder.iterdir()):
            raise FileExistsError(f"Output folder not empty: {folder} (use --resume)")
        folder.mkdir(parents=True, exist_ok=True)
        write_json(cfg_path, config)

    trials_file = folder / "trials.jsonl"
    attempts_file = folder / "attempts.jsonl"
    rows = load_jsonl(trials_file)
    keyset = {(r["trial"], r["policy"]) for r in rows}
    if len(keyset) != len(rows):
        raise ValueError("Duplicate completed trial keys; refusing misleading summary")
    print("=== FUSIONDV v0.8 — 4-POLICY REAL ISS BENCHMARK ===", flush=True)
    print(f"Baseline ISS: {initial}", flush=True)
    print(f"Each policy: {options.trials} trials; up to {options.budget} new DRVFuzz tests/trial", flush=True)
    print("Unpaired RNG; all HIT/MISS are ISS-level only, NOT DUT functional coverage.", flush=True)
    print("Output:", folder, flush=True)
    total = len(options.policies) * options.trials
    try:
        for trial in range(1, options.trials + 1):
            # Rotate policy order to moderate sequential time/system effects.
            order = options.policies[(trial - 1) % len(options.policies):] + \
                    options.policies[:(trial - 1) % len(options.policies)]
            for policy in order:
                if (trial, policy) in keyset:
                    continue
                row = run_trial(agent, trial=trial, policy=policy, initial=initial,
                                options=options, run_id=folder.name, attempts_file=attempts_file)
                append_jsonl(trials_file, row)
                rows.append(row)
                keyset.add((trial, policy))
                write_reports(folder, rows, options.policies, options.trials, options.budget, initial)
                print(f"    => {row['status']}  ISS {row['hit_total']}/{len(agent.GOALS)} "
                      f"calls={row['calls']}  ({len(rows)}/{total} finished)", flush=True)
    except KeyboardInterrupt:
        print("\nInterrupted. Completed trials saved. Resume using --output ... --resume.", flush=True)
        write_reports(folder, rows, options.policies, options.trials, options.budget, initial)
        return folder

    write_reports(folder, rows, options.policies, options.trials, options.budget, initial)
    print("\n=== SUMMARY (VALID TRIALS ONLY) ===", flush=True)
    sums = summarise(rows, options.policies, options.trials, options.budget)["policies"]
    for p in options.policies:
        s = sums[p]
        print(f"  {p:9s} 4/4={fmt(s['closure_rate_valid'], True):>6} "
              f"valid={s['valid_trials']}/{s['completed_trials']} "
              f"mean_calls={fmt(s['mean_calls_valid'])} "
              f"mean_time={fmt(s['mean_total_seconds_valid'])}s", flush=True)
    print("Report:", folder / "report.md")
    print("CSV:", folder / "trials.csv")
    print("Raw records:", folder / "trials.jsonl", "and", folder / "attempts.jsonl")
    return folder


def main(argv: list[str] | None = None) -> int:
    args = parse_args(argv)
    try:
        run(args)
    except Exception as exc:
        print(f"ERROR: {type(exc).__name__}: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
