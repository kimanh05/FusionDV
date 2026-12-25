
import csv
import hashlib
import json
from pathlib import Path

import requests


# ============================================
# CONFIGURATION
# ============================================

MODEL = "qwen3:4b-instruct"
OLLAMA_URL = "http://localhost:11434/api/chat"

NUM_SEEDS = 50
MAX_ATTEMPTS = 3

BASE_DIR = Path(__file__).resolve().parent

STRATEGIES = ("DATA", "SEQUENCE", "STATE")

# Synthetic assumptions, not RTL measurements.
MATCH_PROBABILITY = {
    "DATA": 0.72,
    "SEQUENCE": 0.62,
    "STATE": 0.52
}

MISMATCH_PROBABILITY = 0.10


# ============================================
# SYNTHETIC COVERAGE DATASET
# ============================================

GOALS = [
    # DATA
    ("G001", "DIV with INT_MIN divided by -1", "DATA"),
    ("G002", "DIV with divisor equal to zero", "DATA"),
    ("G003", "REM with signed operand boundary values", "DATA"),
    ("G004", "SLT with minimum and maximum signed operands", "DATA"),

    # SEQUENCE
    ("G005", "LW followed immediately by dependent ADD using RAW", "SEQUENCE"),
    ("G006", "ADD followed by dependent BEQ instruction", "SEQUENCE"),
    ("G007", "Back-to-back dependent arithmetic instructions", "SEQUENCE"),
    ("G008", "LR followed by SC with required instruction ordering", "SEQUENCE"),

    # STATE
    ("G009", "S-mode delegated interrupt followed by SRET", "STATE"),
    ("G010", "M-mode trap return with configured MPP state", "STATE"),
    ("G011", "Supervisor exception delegation using medeleg", "STATE"),
    ("G012", "SRET with configured SPP and SPIE architectural state", "STATE")
]


# ============================================
# LLM STRATEGY ROUTER
# ============================================

def llm_select(goal_id, description):

    system_prompt = """
You are the FusionDV strategy-selection agent.

Classify an uncovered RISC-V functional coverage goal.

Choose exactly one:
DATA: operand boundaries, specific data values.
SEQUENCE: instruction ordering or dependencies.
STATE: privilege modes, CSR states, traps,
interrupts, architectural reachability.

RISC-V signed division overflow is defined,
not undefined behavior.

Return only JSON:
{"strategy": "DATA"}

The strategy must be DATA, SEQUENCE, or STATE.
"""

    response = requests.post(
        OLLAMA_URL,
        json={
            "model": MODEL,
            "messages": [
                {
                    "role": "system",
                    "content": system_prompt
                },
                {
                    "role": "user",
                    "content": json.dumps({
                        "goal_id": goal_id,
                        "description": description,
                        "status": "MISS"
                    })
                }
            ],
            "format": "json",
            "stream": False,
            "options": {"temperature": 0}
        },
        timeout=240
    )

    response.raise_for_status()

    content = response.json()["message"]["content"]
    result = json.loads(content)

    strategy = result.get("strategy")

    if strategy not in STRATEGIES:
        raise ValueError(
            f"Invalid strategy for {goal_id}: {strategy}"
        )

    return strategy


# ============================================
# RULE-BASED BASELINE
# ============================================

def rule_based_select(description):

    text = description.lower()

    state_words = [
        "s-mode", "m-mode", "trap", "sret",
        "interrupt", "delegation", "medeleg",
        "mpp", "spp", "spie"
    ]

    sequence_words = [
        "followed", "dependent", "raw",
        "back-to-back", "ordering"
    ]

    if any(word in text for word in state_words):
        return "STATE"

    if any(word in text for word in sequence_words):
        return "SEQUENCE"

    return "DATA"


# ============================================
# SYNTHETIC EXECUTION
# ============================================

def mock_execute(goal_id, reference, strategy,
                 seed, attempt):

    if strategy == reference:
        probability = MATCH_PROBABILITY[reference]
    else:
        probability = MISMATCH_PROBABILITY

    # Common random numbers:
    # same seed, goal and attempt across policies.
    key = f"{seed}:{goal_id}:{attempt}"

    digest = hashlib.sha256(
        key.encode("utf-8")
    ).digest()

    sample = int.from_bytes(
        digest[:8], "big"
    ) / (2 ** 64)

    return sample < probability


def simulate_goal(goal_id, reference,
                  strategy, seed):

    for attempt in range(1, MAX_ATTEMPTS + 1):

        hit = mock_execute(
            goal_id,
            reference,
            strategy,
            seed,
            attempt
        )

        if hit:
            return True, attempt

    return False, MAX_ATTEMPTS


# ============================================
# CSV OUTPUT
# ============================================

def write_csv(filename, fieldnames, rows):

    path = BASE_DIR / filename

    with open(
        path, "w",
        newline="",
        encoding="utf-8-sig"
    ) as f:

        writer = csv.DictWriter(
            f, fieldnames=fieldnames
        )

        writer.writeheader()
        writer.writerows(rows)

    print("Saved:", path)


# ============================================
# BENCHMARK
# ============================================

def main():

    print("=================================")
    print("     FUSIONDV BENCHMARK V0.1")
    print("=================================")
    print("Mode: SYNTHETIC / MOCK")
    print("Model:", MODEL)
    print("Goals:", len(GOALS))
    print("Random seeds:", NUM_SEEDS)

    choices = []
    llm_correct = 0

    print("\n--- LLM ROUTING ---")

    # Query the LLM once per goal.
    # Routing decisions are cached for all seeds.
    for goal_id, description, reference in GOALS:

        selected = llm_select(goal_id, description)

        correct = selected == reference

        if correct:
            llm_correct += 1

        choices.append({
            "goal_id": goal_id,
            "description": description,
            "reference": reference,
            "llm_strategy": selected,
            "correct": correct
        })

        print(
            goal_id,
            "| expected:", reference,
            "| LLM:", selected,
            "|", "OK" if correct else "WRONG"
        )

    print(
        "\nLLM selection accuracy:",
        f"{llm_correct}/{len(GOALS)}"
    )

    write_csv(
        "benchmark_choices.csv",
        [
            "goal_id", "description",
            "reference", "llm_strategy", "correct"
        ],
        choices
    )

    llm_choices = {
        row["goal_id"]: row["llm_strategy"]
        for row in choices
    }

    policies = ["FIXED", "RULE_BASED", "LLM_ROUTER"]

    results = []

    print("\n--- SYNTHETIC EXECUTIONS ---")

    for seed in range(NUM_SEEDS):

        for goal_id, description, reference in GOALS:

            for policy in policies:

                if policy == "FIXED":
                    strategy = "DATA"

                elif policy == "RULE_BASED":
                    strategy = rule_based_select(
                        description
                    )

                else:
                    strategy = llm_choices[goal_id]

                closed, attempts = simulate_goal(
                    goal_id,
                    reference,
                    strategy,
                    seed
                )

                results.append({
                    "seed": seed,
                    "goal_id": goal_id,
                    "reference": reference,
                    "policy": policy,
                    "strategy": strategy,
                    "closed": int(closed),
                    "attempts": attempts,
                    "execution_mode": "MOCK"
                })

    write_csv(
        "benchmark_results.csv",
        [
            "seed", "goal_id", "reference",
            "policy", "strategy", "closed",
            "attempts", "execution_mode"
        ],
        results
    )

    # Summary: one trial = one goal at one seed.
    print("\n=================================")
    print("             SUMMARY")
    print("=================================")

    for policy in policies:

        subset = [
            r for r in results
            if r["policy"] == policy
        ]

        total = len(subset)
        closed = sum(r["closed"] for r in subset)
        attempts = sum(r["attempts"] for r in subset)

        closure_rate = 100 * closed / total
        avg_attempts = attempts / total

        print(f"\nPolicy: {policy}")
        print(f"Trials: {total}")
        print(f"Mock closed: {closed}")
        print(f"Mock closure rate: {closure_rate:.2f}%")
        print(f"Average attempts: {avg_attempts:.2f}")

    print("\nIMPORTANT:")
    print("All HIT/MISS values are synthetic.")
    print("No RTL or real functional coverage was run.")
    print("This benchmark evaluates initial routing,")
    print("not adaptive strategy transitions.")


if __name__ == "__main__":
    main()
