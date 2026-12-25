#!/usr/bin/env python3
"""FusionDV large-scale *synthetic* routing benchmark.

Scope: test selection of initial verification strategies, not real RTL closure,
not an adaptive LLM loop, not cross-strategy handoff.

Dependencies: requests (only required when LLM is enabled).
"""

import argparse
import csv
import hashlib
import json
import math
import random
import re
import statistics
import time
from collections import Counter, defaultdict
from pathlib import Path

MODEL_DEFAULT = "qwen3:4b-instruct"
API_DEFAULT = "http://localhost:11434/api/chat"
STRATEGIES = ("DATA", "SEQUENCE", "STATE")
SEED_DATASET = 20261009

# 36 distinct scenarios (12 per class); ten wording/context variants each = 360 goals.
# Each entry has a base technical situation and two legitimate alternative phrasings.
ARCHETYPES = {
    "DATA": [
        ("RV64 DIV where the signed dividend is INT_MIN and divisor is -1", "Exercise the signed quotient overflow operand pair on RV64 DIV", "Target the minimum signed dividend divided by negative one"),
        ("DIV with a zero divisor and nonzero dividend", "Exercise division-by-zero operand values for integer DIV", "Target divisor zero in signed integer division"),
        ("REM with zero divisor and a negative dividend", "Exercise the integer remainder corner case when divisor equals zero", "Target a zero-divisor operand pattern on REM"),
        ("SLT comparing the signed minimum and signed maximum", "Exercise signed comparison using opposite integer extrema", "Target lower and upper signed boundaries in SLT"),
        ("SLTU comparing unsigned zero against all-one bits", "Exercise unsigned comparison using the minimum and maximum bit patterns", "Target all-ones versus zero operands in SLTU"),
        ("SRA with negative source data and maximum masked shift amount", "Exercise arithmetic right shift with sign bit set and extreme shamt", "Target arithmetic shift boundary operands"),
        ("ADDI using the smallest sign-extended immediate", "Exercise arithmetic immediate sign extension at the lower limit", "Target the negative immediate boundary for ADDI"),
        ("XOR of the all-ones bit pattern with alternating bits", "Exercise XOR with specific complementary operand patterns", "Target an exact pair of bit patterns in XOR"),
        ("MULH with signed minimum and negative one operands", "Exercise upper-product signed multiplication at extreme input values", "Target signed operand boundaries for MULH"),
        ("DIVU with unsigned divisor zero", "Exercise the unsigned division zero-divisor value", "Target denominator zero in DIVU"),
        ("ADDW with operands causing 32-bit wraparound and sign extension", "Exercise 32-bit arithmetic boundary inputs on RV64 ADDW", "Target the word arithmetic overflow input pair on ADDW"),
        ("FMIN.S with positive zero and negative zero operands", "Exercise floating minimum with both signed-zero inputs", "Target the signed-zero operand combination for FMIN.S"),
    ],
    "SEQUENCE": [
        ("LW immediately followed by ADD reading the loaded destination register", "Trigger a read-after-write dependence from LW into the next ADD", "Exercise adjacent load-to-arithmetic register dependence"),
        ("ADD immediately followed by BEQ consuming its result", "Exercise a producer ADD followed by a dependent conditional branch", "Target arithmetic-result-to-branch instruction ordering"),
        ("MUL followed by SUB consuming the multiplication destination", "Exercise ordered multiply and subtract with a register dependence", "Target producer-to-consumer chaining from MUL to SUB"),
        ("LD followed by SD using the newly loaded register as store data", "Exercise a load-to-store data dependence in consecutive instructions", "Target consecutive memory operations with a register data dependency"),
        ("AUIPC followed by ADDI using the AUIPC destination register", "Exercise a two-instruction PC-relative address computation", "Target adjacent AUIPC-to-ADDI register dependence"),
        ("Three ADD instructions forming a chain of dependent register results", "Exercise a multi-step RAW chain across consecutive arithmetic instructions", "Target three ordered producer-consumer arithmetic operations"),
        ("ADDI followed immediately by JALR using its destination as target base", "Exercise dependent target construction before an indirect jump", "Target ordering of arithmetic target preparation and JALR"),
        ("LW followed by BEQ testing the value that was just loaded", "Exercise a load-to-conditional-branch RAW relationship", "Target consecutive load and dependent branch sequence"),
        ("FLW immediately followed by FADD.S consuming the loaded FP destination", "Exercise a floating load-to-add register dependency", "Target adjacent FP memory-to-arithmetic instructions"),
        ("ADD immediately followed by SW storing the newly produced value", "Exercise arithmetic producer followed by store-data consumer", "Target consecutive ALU-to-memory data dependency"),
        ("C.LW followed by ADD consuming the compact load destination", "Exercise compressed load followed by dependent 32-bit arithmetic", "Target mixed-width instruction dependence across C.LW and ADD"),
        ("Two consecutive shifts with the second reading the first result", "Exercise an ordered producer-consumer dependency across shift instructions", "Target back-to-back shift register dependence"),
    ],
    "STATE": [
        ("Execute delegated ECALL from U-mode with an S-mode trap handler", "Reach a supervisor trap entry after configuring exception delegation", "Target privilege and delegation prerequisites for supervisor exception handling"),
        ("MRET with mstatus.MPP configured for a specific return privilege", "Reach an architectural return state gated by MPP before MRET", "Target M-mode return with prepared status-register state"),
        ("SRET restores a selected SPP privilege state", "Reach supervisor return with SPP and SPIE preconditions", "Target state restoration following supervisor trap handling"),
        ("Deliver delegated supervisor timer interrupt while SIE is enabled", "Reach an S-mode timer interrupt with interrupt-enable CSR conditions", "Target supervisor interrupt eligibility and trap entry"),
        ("Deliver supervisor external interrupt after delegation and pending bits", "Reach a supervisor external interrupt under configured pending and enable state", "Target external interrupt privilege-state prerequisites"),
        ("Perform virtual-memory access when satp selects Sv39 and page tables are valid", "Reach address translation with an enabled supervisor page-table mode", "Target mapping-state prerequisites for Sv39 memory access"),
        ("Attempt U-mode load rejected by PMP permissions", "Reach a protection fault after configuring PMP and user privilege", "Target memory protection state for an unprivileged load"),
        ("Execute WFI in S-mode with mstatus.TW set", "Reach the supervisor WFI privilege-gating condition", "Target TW-controlled waiting-instruction state"),
        ("Execute SRET in S-mode while mstatus.TSR is set", "Reach the TSR privilege restriction on supervisor return", "Target supervisor return under trapped-SRET status state"),
        ("Use MPRV to perform data access under an alternate effective privilege", "Reach an M-mode memory operation governed by MPRV and MPP", "Target effective-privilege configuration for a memory access"),
        ("Supervisor load from a U page with sstatus.SUM set", "Reach user-page supervisor access under SUM permission rules", "Target supervisor data-access permission state"),
        ("Supervisor reads an execute-only page when sstatus.MXR is set", "Reach MXR-controlled permission to read an executable page", "Target permission-register and virtual-memory state for data read"),
    ],
}

PREFIXES = (
    "Coverage MISS: ",
    "Uncovered functional goal: ",
    "Observed missing scenario: ",
    "Regression report marks this case uncovered: ",
    "Goal awaiting targeted stimulus: ",
)
SUFFIXES = (
    ". Focus only on the specified behavior.",
    ". The initial random regression did not hit this scenario.",
    ". No previous targeted testcase is available.",
    ". Existing attempts have not met this coverage goal.",
    ". Goal metadata contains no preferred verification tool.",
)

SYSTEM_PROMPT = """You are the FusionDV initial strategy router for RISC-V functional coverage.
Pick exactly ONE first strategy for an uncovered goal:
DATA: a target determined predominantly by special operand values or bit patterns.
SEQUENCE: a target determined predominantly by instruction ordering or dependencies.
STATE: a target determined predominantly by architectural status, privilege,
traps/interrupts, CSR settings, address translation or reachability prerequisites.
A target can have multiple characteristics; select its principal bottleneck.
Signed RISC-V DIV overflow (INT_MIN / -1) has a defined quotient and no overflow trap.
You must not invent any test outcome. Return ONLY JSON: {"strategy":"DATA"}.
"""


def stable_unit(key):
    data = hashlib.sha256(key.encode("utf-8")).digest()
    return int.from_bytes(data[:8], "big") / (2**64)


def generate_goals():
    items = []
    for strategy, scenarios in ARCHETYPES.items():
        for scenario_index, phrasings in enumerate(scenarios):
            for variant in range(10):
                # Keep the three phrasings approximately evenly represented.
                phrase = phrasings[variant % 3]
                prefix = PREFIXES[(variant + scenario_index) % len(PREFIXES)]
                suffix = SUFFIXES[(variant * 3 + scenario_index) % len(SUFFIXES)]
                items.append({
                    "archetype": f"{ {'DATA': 'D', 'SEQUENCE': 'Q', 'STATE': 'T'}[strategy]}{scenario_index + 1:02d}",
                    "category": strategy,
                    "difficulty": ("explicit", "paraphrased", "reframed")[variant % 3],
                    "description": prefix + phrase + suffix,
                })
    assert len(items) == 360
    rng = random.Random(SEED_DATASET)
    rng.shuffle(items)
    for i, item in enumerate(items, 1):
        item["goal_id"] = f"SG{i:04d}"
    return items


def rule_based(description):
    """Transparent, relatively strong keyword baseline; not a model of a human engineer."""
    t = description.lower()
    state = (
        "u-mode", "s-mode", "m-mode", "supervisor", "privilege", "trap", "interrupt",
        "mstatus", "sstatus", "sret", "mret", "satp", "sv39", "pmp", "page table",
        "delegat", "permission", "csr", "status-register", "effective-privilege",
        "mprv", "mpp", "spp", "spie", "sie", "tw-controlled", "tsr", "mxr", "sum",
        "protection", "virtual-memory", "page-table", "unprivileged",
    )
    sequence = (
        "followed", "immediately", "consecutive", "adjacent", "dependen", "ordering",
        "producer", "consumer", "back-to-back", "chain", "multi-step", "sequence",
        "indirect jump", "result-to-branch", "two-instruction", "register dependence",
    )
    # Avoid accidental substring matching, e.g. "SUM" in "consuming".
    def found(term):
        if len(term) <= 4:
            return re.search(r"(?<![a-z0-9])" + re.escape(term) + r"(?![a-z0-9])", t) is not None
        return term in t
    if any(found(word) for word in state):
        return "STATE"
    if any(found(word) for word in sequence):
        return "SEQUENCE"
    return "DATA"


def cache_key(goal, model):
    blob = json.dumps({"model": model, "prompt": SYSTEM_PROMPT,
                       "goal_id": goal["goal_id"],
                       "description": goal["description"]},
                      sort_keys=True, ensure_ascii=False)
    return hashlib.sha256(blob.encode("utf-8")).hexdigest()


def load_cache(path):
    seen = {}
    if path.exists():
        with path.open("r", encoding="utf-8") as f:
            for line in f:
                if line.strip():
                    try:
                        row = json.loads(line)
                        if row.get("strategy") in STRATEGIES:
                            seen[row["key"]] = row
                    except (ValueError, KeyError):
                        continue
    return seen


def infer_llm(goal, model, url, timeout, max_retries=2):
    user = json.dumps({"goal_id": goal["goal_id"], "status": "MISS",
                       "description": goal["description"]}, ensure_ascii=False)
    payload = {"model": model, "messages": [
        {"role": "system", "content": SYSTEM_PROMPT},
        {"role": "user", "content": user},
    ], "stream": False, "format": "json", "options": {"temperature": 0}}
    last_error = None
    for _ in range(max_retries + 1):
        try:
            started = time.monotonic()
            r = __import__("requests").post(url, json=payload, timeout=timeout)
            r.raise_for_status()
            seconds = time.monotonic() - started
            answer = json.loads(r.json()["message"]["content"])
            strategy = answer["strategy"]
            if strategy not in STRATEGIES:
                raise ValueError(f"Invalid strategy: {strategy}")
            return strategy, seconds
        except Exception as exc:
            last_error = exc
    raise RuntimeError(f"LLM routing failed for {goal['goal_id']}: {last_error}")


def goal_probability(goal, strategy):
    # Hidden simulation rules: empirical calibration is NOT claimed.
    base = {"DATA": 0.66, "SEQUENCE": 0.57, "STATE": 0.47}
    if strategy == goal["category"]:
        p = base[goal["category"]]
    else:
        p = 0.10
    # per-archetype / per-variant variability, fixed before any model result.
    drift = (stable_unit("prob:" + goal["goal_id"] + ":" + strategy) - .5) * .20
    return max(0.025, min(.90, p + drift))


def simulate_one(goal, strategy, seed, budget):
    # Common-random-numbers pairing for policies on the same goal/seed/attempt.
    p = goal_probability(goal, strategy)
    for attempt in range(1, budget + 1):
        u = stable_unit(f"run:{seed}:{goal['goal_id']}:{attempt}")
        if u < p:
            return 1, attempt
    return 0, budget


def csv_write(path, fieldnames, rows):
    with path.open("w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fieldnames, extrasaction="ignore")
        w.writeheader()
        w.writerows(rows)


def rate_ci(values):
    """Normal CI over 100 run-level seed values (descriptive, not IID-goal CI)."""
    if not values:
        return 0, 0, 0
    m = statistics.mean(values)
    if len(values) <= 1:
        return m, m, m
    se = statistics.stdev(values) / math.sqrt(len(values))
    return m, max(0, m - 1.96 * se), min(1, m + 1.96 * se)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--goals", type=int, default=360, help="1..360; keep prefix for reproducible cache")
    ap.add_argument("--seeds", type=int, default=100, help="number of Monte Carlo seeds")
    ap.add_argument("--attempts", type=int, default=3, help="tool calls allowed for each goal")
    ap.add_argument("--model", default=MODEL_DEFAULT)
    ap.add_argument("--url", default=API_DEFAULT)
    ap.add_argument("--timeout", type=int, default=240)
    ap.add_argument("--out", default="fusiondv_large_results")
    ap.add_argument("--skip-llm", action="store_true", help="run baseline-only offline smoke test")
    args = ap.parse_args()

    if not 1 <= args.goals <= 360 or args.seeds < 1 or args.attempts < 1:
        ap.error("goals must be 1..360 and seeds/attempts must be >=1")
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    goals = generate_goals()[:args.goals]

    print("=== FUSIONDV LARGE SYNTHETIC BENCHMARK ===", flush=True)
    print(f"Unique synthetic goals: {len(goals)} / 360", flush=True)
    print(f"Scenario archetypes represented: {len(set(g['archetype'] for g in goals))} / 36")
    print(f"Seeds: {args.seeds} | Max attempts: {args.attempts}", flush=True)
    print(f"LLM: {'DISABLED (baseline smoke test)' if args.skip_llm else args.model}", flush=True)
    print("No RTL, ISS or genuine functional-coverage measurement is performed.\n", flush=True)

    csv_write(out / "synthetic_goals.csv",
              ["goal_id", "archetype", "category", "difficulty", "description"], goals)

    cache_path = out / "llm_routing_cache.jsonl"
    cached = load_cache(cache_path)
    llm_decisions = {}
    llm_latencies = []
    if not args.skip_llm:
        for i, goal in enumerate(goals, 1):
            k = cache_key(goal, args.model)
            if k in cached:
                decision, latency = cached[k]["strategy"], cached[k].get("llm_seconds", 0)
            else:
                decision, latency = infer_llm(goal, args.model, args.url, args.timeout)
                row = {"key": k, "goal_id": goal["goal_id"], "strategy": decision,
                       "llm_seconds": round(latency, 3), "model": args.model}
                with cache_path.open("a", encoding="utf-8") as f:
                    f.write(json.dumps(row, ensure_ascii=False) + "\n")
                cached[k] = row
            llm_decisions[goal["goal_id"]] = decision
            llm_latencies.append(latency)
            if i % 10 == 0 or i == len(goals):
                correct = sum(llm_decisions[g["goal_id"]] == g["category"] for g in goals[:i])
                print(f"[LLM] {i}/{len(goals)} | match labels {correct}/{i} | cached {len(cached)}", flush=True)

    decisions = []
    for goal in goals:
        row = {**goal, "rule_strategy": rule_based(goal["description"]),
               "llm_strategy": llm_decisions.get(goal["goal_id"], ""),
               "rule_correct": int(rule_based(goal["description"]) == goal["category"]),
               "llm_correct": (int(llm_decisions[goal["goal_id"]] == goal["category"])
                               if not args.skip_llm else "")}
        decisions.append(row)
    csv_write(out / "routing_decisions.csv",
              ["goal_id", "archetype", "category", "difficulty", "description",
               "rule_strategy", "llm_strategy", "rule_correct", "llm_correct"], decisions)

    policies = ["FIXED_DATA", "FIXED_SEQUENCE", "FIXED_STATE", "RANDOM_BALANCED",
                "RULE_BASED", "ORACLE_REFERENCE"]
    if not args.skip_llm:
        policies.append("LLM_ROUTER")

    tool_cost = {"DATA": 1.0, "SEQUENCE": 1.4, "STATE": 3.0}
    totals = {p: Counter() for p in policies}
    rates_by_seed = defaultdict(list)
    detailed = out / "synthetic_trials.csv"
    columns = ["seed", "goal_id", "archetype", "category", "policy", "strategy",
               "closed_mock", "attempts", "simulated_cost", "execution_mode"]
    with detailed.open("w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=columns)
        w.writeheader()
        for seed in range(args.seeds):
            per_seed = defaultdict(lambda: Counter())
            for goal in goals:
                for policy in policies:
                    if policy == "FIXED_DATA":
                        strategy = "DATA"
                    elif policy == "FIXED_SEQUENCE":
                        strategy = "SEQUENCE"
                    elif policy == "FIXED_STATE":
                        strategy = "STATE"
                    elif policy == "RANDOM_BALANCED":
                        n = int(stable_unit(f"policy:{seed}:{goal['goal_id']}") * 3)
                        strategy = STRATEGIES[min(n, 2)]
                    elif policy == "RULE_BASED":
                        strategy = rule_based(goal["description"])
                    elif policy == "ORACLE_REFERENCE":
                        strategy = goal["category"]
                    else:
                        strategy = llm_decisions[goal["goal_id"]]
                    closed, attempts = simulate_one(goal, strategy, seed, args.attempts)
                    cost = round(attempts * tool_cost[strategy], 2)
                    w.writerow({"seed": seed, "goal_id": goal["goal_id"],
                                "archetype": goal["archetype"], "category": goal["category"],
                                "policy": policy, "strategy": strategy,
                                "closed_mock": closed, "attempts": attempts,
                                "simulated_cost": cost, "execution_mode": "SYNTHETIC_MOCK"})
                    totals[policy]["trials"] += 1
                    totals[policy]["closed"] += closed
                    totals[policy]["attempts"] += attempts
                    totals[policy]["cost100"] += int(cost * 100)
                    per_seed[policy]["total"] += 1
                    per_seed[policy]["closed"] += closed
            for p in policies:
                rates_by_seed[p].append(per_seed[p]["closed"] / per_seed[p]["total"])
            if (seed + 1) % 20 == 0 or seed + 1 == args.seeds:
                print(f"[Simulation] {seed+1}/{args.seeds} seeds", flush=True)

    summary = []
    for p in policies:
        cnt = totals[p]
        mean, low, high = rate_ci(rates_by_seed[p])
        summary.append({"policy": p, "trials": cnt["trials"], "closed_mock": cnt["closed"],
                        "closure_pct": round(mean * 100, 2),
                        "seed_ci95_low_pct": round(low * 100, 2),
                        "seed_ci95_high_pct": round(high * 100, 2),
                        "mean_attempts": round(cnt["attempts"] / cnt["trials"], 3),
                        "mean_simulated_cost": round(cnt["cost100"] / 100 / cnt["trials"], 3)})
    csv_write(out / "benchmark_summary.csv",
              ["policy", "trials", "closed_mock", "closure_pct", "seed_ci95_low_pct",
               "seed_ci95_high_pct", "mean_attempts", "mean_simulated_cost"], summary)

    accuracy = {
        "rule_correct": sum(r["rule_correct"] for r in decisions),
        "llm_correct": (sum(r["llm_correct"] for r in decisions) if not args.skip_llm else None),
        "goals": len(goals),
        "archetypes": len(set(g["archetype"] for g in goals)),
        "model": (args.model if not args.skip_llm else "NOT_RUN"),
        "cached_llm_decisions": (len(llm_decisions) if not args.skip_llm else 0),
        "llm_inference_seconds_cache_inclusive": round(sum(llm_latencies), 2),
        "benchmark_kind": "synthetic initial router, NOT adaptive agent and NOT RTL",
        "simulation_assumptions": {
            "matching_strategy_success_base": {"DATA": .66, "SEQUENCE": .57, "STATE": .47},
            "non_matching_success_base": .10,
            "per_goal_probability_drift": "uniform deterministic +/- 0.10",
            "cost_units_per_tool_call": tool_cost,
        }
    }
    (out / "run_manifest.json").write_text(
        json.dumps(accuracy, ensure_ascii=False, indent=2), encoding="utf-8")
    print("\n--- ROUTING ACCURACY ON LABELLED SYNTHETIC GOALS ---")
    print(f"RULE_BASED: {accuracy['rule_correct']}/{len(goals)}")
    if not args.skip_llm:
        print(f"LLM_ROUTER: {accuracy['llm_correct']}/{len(goals)}")
    print("\n--- MOCK CLOSURE (PAIRED SIMULATION) ---")
    print(f"{'POLICY':19} {'HIT%':>7} {'95% CI*':>17} {'CALLS':>8} {'COST':>8}")
    for r in summary:
        ci = f"{r['seed_ci95_low_pct']:.1f}-{r['seed_ci95_high_pct']:.1f}"
        print(f"{r['policy']:19} {r['closure_pct']:>7.2f} {ci:>17} {r['mean_attempts']:>8.2f} {r['mean_simulated_cost']:>8.2f}")
    print("* CI over simulation seeds, not confidence for real DUT outcomes.")
    print(f"\nSaved CSV/JSON to: {out.resolve()}")
    print("LIMITATIONS: 36 generated archetypes; 360 paraphrased cases are NOT 360")
    print("independent verification requirements. No real RTL/coverage or handoff executed.")
    print("If RULE_BASED ties LLM, report the tie; do not claim LLM improvement.")


if __name__ == "__main__":
    main()
