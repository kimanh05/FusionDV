
import json
from datetime import datetime, timezone
from pathlib import Path

import requests

from mock_tools import load_goals, execute_mock_tool


# ==================================================
# CONFIGURATION
# ==================================================

MODEL = "qwen3:4b-instruct"
OLLAMA_URL = "http://localhost:11434/api/chat"

MAX_ATTEMPTS = 3

BASE_DIR = Path(__file__).resolve().parent
HISTORY_FILE = BASE_DIR / "run_history.jsonl"

VALID_STRATEGIES = {"DATA", "SEQUENCE", "STATE"}


# ==================================================
# AGENT - STRATEGY SELECTION
# ==================================================

def select_strategy(goal, history):
    """
    Ask the local LLM to select a verification
    strategy based on the goal and run history.
    """

    # Do not provide the reference label to the LLM.
    public_goal = {
        "goal_id": goal["goal_id"],
        "name": goal["name"],
        "description": goal["description"],
        "status": goal["status"],
        "context": goal["context"]
    }

    system_prompt = """
You are the strategy-selection agent of FusionDV,
a RISC-V functional coverage closure harness.

Your task is to select a verification strategy
for an uncovered functional coverage goal.

Available strategies:

DATA:
For operand values, boundaries, arithmetic
corner cases and data-sensitive conditions.

SEQUENCE:
For instruction ordering, dependencies,
RAW relationships and targeted sequences.

STATE:
For privilege modes, traps, interrupts,
CSR preconditions and architectural reachability.

Important rules:
- A goal can involve multiple characteristics.
- Choose the best strategy for the current goal.
- Consider feedback from previous attempts.
- Do not invent execution results.
- A mock MISS does not necessarily mean the
  selected strategy was conceptually wrong.
- RISC-V signed DIV overflow is defined by
  the ISA: quotient equals the dividend.
  It is not undefined behavior and does not
  cause an arithmetic overflow trap.

Return only a JSON object with these fields:

{
  "classification": "DATA",
  "strategy": "DATA",
  "reason": "Short explanation"
}

classification and strategy must be one of:
DATA, SEQUENCE, STATE.
"""

    user_prompt = json.dumps(
        {
            "coverage_goal": public_goal,
            "previous_attempts": history
        },
        indent=2,
        ensure_ascii=False
    )

    payload = {
        "model": MODEL,
        "messages": [
            {
                "role": "system",
                "content": system_prompt
            },
            {
                "role": "user",
                "content": user_prompt
            }
        ],
        "format": "json",
        "stream": False,
        "options": {
            "temperature": 0
        }
    }

    response = requests.post(
        OLLAMA_URL,
        json=payload,
        timeout=240
    )

    response.raise_for_status()

    content = response.json()["message"]["content"]
    decision = json.loads(content)

    if not isinstance(decision, dict):
        raise ValueError("Agent response must be an object")

    strategy = decision.get("strategy")
    classification = decision.get("classification")

    if strategy not in VALID_STRATEGIES:
        raise ValueError(
            f"Invalid strategy from Agent: {strategy}"
        )

    if classification not in VALID_STRATEGIES:
        raise ValueError(
            f"Invalid classification: {classification}"
        )

    return decision


# ==================================================
# RUN HISTORY
# ==================================================

def save_history(record):
    """Append one execution record to JSONL."""

    with open(
        HISTORY_FILE,
        "a",
        encoding="utf-8"
    ) as f:
        f.write(
            json.dumps(record, ensure_ascii=False)
            + "\n"
        )


# ==================================================
# HARNESS EXECUTION LOOP
# ==================================================

def run_goal(goal):

    print("\n" + "=" * 55)
    print(f"GOAL: {goal['goal_id']}")
    print(f"NAME: {goal['name']}")
    print("=" * 55)

    current_history = []

    for attempt in range(1, MAX_ATTEMPTS + 1):

        print(f"\n--- ATTEMPT {attempt} ---")

        # Step 1: Agent decides strategy
        decision = select_strategy(
            goal,
            current_history
        )

        strategy = decision["strategy"]

        print("Agent classification:",
              decision["classification"])
        print("Selected strategy:", strategy)
        print("Reason:", decision.get("reason", ""))

        # Step 2: Harness executes selected tool
        result = execute_mock_tool(
            goal=goal,
            strategy=strategy,
            attempt=attempt
        )

        print("Tool result:", result["status"])

        # Step 3: Record result
        record = {
            "timestamp": datetime.now(
                timezone.utc
            ).isoformat(),
            "goal_id": goal["goal_id"],
            "attempt": attempt,
            "classification": decision["classification"],
            "strategy": strategy,
            "reason": decision.get("reason", ""),
            "status": result["status"],
            "execution_mode": "MOCK"
        }

        current_history.append(record)
        save_history(record)

        # Step 4: Feedback loop
        if result["status"] == "HIT":
            print("\nGOAL CLOSED (MOCK)")
            return True

        print("Goal is still MISS.")
        print("Sending feedback to Agent...")

    print("\nBUDGET EXHAUSTED - GOAL STILL MISS")
    return False


# ==================================================
# MAIN
# ==================================================

def main():

    print("===================================")
    print("       FUSIONDV AGENT HARNESS")
    print("===================================")
    print("Model:", MODEL)
    print("Execution mode: SYNTHETIC / MOCK")

    goals = load_goals()

    total = len(goals)
    closed = 0

    for goal in goals:

        try:
            if run_goal(goal):
                closed += 1

        except (
            requests.exceptions.RequestException,
            ValueError,
            KeyError,
            json.JSONDecodeError
        ) as error:
            print(
                f"Error processing {goal['goal_id']}: "
                f"{error}"
            )

    print("\n===================================")
    print("         RUN SUMMARY")
    print("===================================")
    print(f"Total goals: {total}")
    print(f"Mock closed goals: {closed}")
    print(f"Mock unclosed/errors: {total - closed}")
    print("History saved to:", HISTORY_FILE)


if __name__ == "__main__":
    main()
