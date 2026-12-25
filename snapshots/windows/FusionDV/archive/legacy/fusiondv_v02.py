
import json
from datetime import datetime, timezone
from pathlib import Path

import requests

from mock_tools import load_goals
from mock_tools_v2 import execute_mock_tool_v2


# ==================================================
# 1. CONFIGURATION
# ==================================================

MODEL = "qwen3:4b-instruct"
OLLAMA_URL = "http://localhost:11434/api/chat"

MAX_ATTEMPTS = 3
MIN_RETRY_ATTEMPTS = 2
EXPERIMENT_SEED = 42

BASE_DIR = Path(__file__).resolve().parent
HISTORY_FILE = BASE_DIR / "run_history_v02.jsonl"

TOOL_MAPPING = {
    "data_sensitive_tool": "DATA",
    "sequence_generation_tool": "SEQUENCE",
    "state_reachability_tool": "STATE"
}


# ==================================================
# 2. TOOL DEFINITIONS
# ==================================================

def build_tools():

    descriptions = {
        "data_sensitive_tool":
            "Generate targeted operand and boundary values.",

        "sequence_generation_tool":
            "Generate targeted instruction sequences "
            "and dependencies.",

        "state_reachability_tool":
            "Explore privilege, CSR, interrupt "
            "and trap states."
    }

    tools = []

    for name, description in descriptions.items():

        tools.append({
            "type": "function",
            "function": {
                "name": name,
                "description": description,
                "parameters": {
                    "type": "object",
                    "properties": {
                        "goal_id": {
                            "type": "string",
                            "description": "Coverage goal ID"
                        }
                    },
                    "required": ["goal_id"]
                }
            }
        })

    return tools


# ==================================================
# 3. AGENT SYSTEM PROMPT
# ==================================================

SYSTEM_PROMPT = """
You are the strategy-selection Agent of FusionDV.

FusionDV is an Agent Harness for handling uncovered
functional coverage goals in RISC-V CPU verification.

Your task is to select the appropriate verification
tool based on the current goal and execution feedback.

AVAILABLE STRATEGIES:

DATA:
- Operand boundary values
- Arithmetic corner cases
- Data-sensitive conditions

SEQUENCE:
- Instruction ordering
- RAW dependencies
- Targeted instruction sequences

STATE:
- Privilege modes
- Traps and interrupts
- CSR preconditions
- Architectural state reachability

IMPORTANT RULES:

1. Choose exactly one available tool.
2. Use only the exact tool names provided.
3. Never invent tool execution results.
4. The Python Harness executes tools, not you.
5. A single MISS does not prove a strategy is wrong.
6. Consider previous execution feedback.
7. Retry a suitable strategy when justified.
8. Switch strategies only with a reasonable explanation.
9. All verification tools are MOCK tools in this experiment.
10. Continue the synthetic experiment without a real DUT.
11. Never claim MOCK HIT means actual RTL coverage.
12. Follow the Harness execution restrictions.

RISC-V ISA NOTE:

For signed DIV overflow (INT_MIN / -1),
the quotient equals the dividend.
This behavior is defined by the RISC-V ISA.
No arithmetic overflow trap is generated.

You must request exactly one tool call at a time.
"""


# ==================================================
# 4. CALL LOCAL LLM AGENT
# ==================================================

def call_agent(messages, allowed_tool_name=None):

    available_tools = build_tools()

    # Harness restricts tool choices when retry is required.
    if allowed_tool_name is not None:

        available_tools = [
            tool
            for tool in available_tools
            if tool["function"]["name"] == allowed_tool_name
        ]

        if not available_tools:
            raise ValueError(
                f"Unknown allowed tool: {allowed_tool_name}"
            )

    response = requests.post(
        OLLAMA_URL,
        json={
            "model": MODEL,
            "messages": messages,
            "tools": available_tools,
            "stream": False,
            "options": {
                "temperature": 0
            }
        },
        timeout=240
    )

    response.raise_for_status()

    return response.json()["message"]


# ==================================================
# 5. EXPERIENCE STORE / RUN HISTORY
# ==================================================

def save_record(record):

    with open(
        HISTORY_FILE,
        "a",
        encoding="utf-8"
    ) as f:

        f.write(
            json.dumps(
                record,
                ensure_ascii=False
            ) + "\n"
        )


# ==================================================
# 6. HARNESS EXECUTION LOOP
# ==================================================

def run_goal(goal):

    goal_id = goal["goal_id"]

    # Do not reveal the reference label to the Agent.
    public_goal = {
        key: value
        for key, value in goal.items()
        if key != "reference_strategy"
    }

    messages = [
        {
            "role": "system",
            "content": SYSTEM_PROMPT
        },
        {
            "role": "user",
            "content": json.dumps(
                public_goal,
                ensure_ascii=False
            )
        }
    ]

    print("\n" + "=" * 55)
    print("GOAL:", goal_id)
    print("NAME:", goal["name"])
    print("=" * 55)

    attempts_used = 0
    first_strategy = None

    last_strategy = None
    same_strategy_attempts = 0

    for attempt in range(1, MAX_ATTEMPTS + 1):

        print(f"\n--- ATTEMPT {attempt} ---")

        # ------------------------------------------
        # STEP 1: HARNESS RETRY POLICY
        # ------------------------------------------

        allowed_tool_name = None

        if (
            last_strategy is not None
            and same_strategy_attempts < MIN_RETRY_ATTEMPTS
        ):

            allowed_tool_name = next(
                name
                for name, strategy in TOOL_MAPPING.items()
                if strategy == last_strategy
            )

            print(
                "Harness policy: retry",
                last_strategy
            )

        # ------------------------------------------
        # STEP 2: AGENT SELECTS A TOOL
        # ------------------------------------------

        message = call_agent(
            messages,
            allowed_tool_name=allowed_tool_name
        )

        calls = message.get("tool_calls") or []

        if len(calls) != 1:
            raise ValueError(
                "Expected exactly one tool call; "
                f"received {len(calls)}"
            )

        function = calls[0]["function"]

        tool_name = function["name"]
        arguments = function.get("arguments", {})

        if isinstance(arguments, str):
            arguments = json.loads(arguments)

        # ------------------------------------------
        # STEP 3: HARNESS VALIDATION
        # ------------------------------------------

        if tool_name not in TOOL_MAPPING:
            raise ValueError(
                f"Unsupported tool: {tool_name}"
            )

        if (
            allowed_tool_name is not None
            and tool_name != allowed_tool_name
        ):
            raise ValueError(
                "Tool rejected by Harness retry policy"
            )

        if not isinstance(arguments, dict):
            raise ValueError("Invalid tool arguments")

        if arguments.get("goal_id") != goal_id:
            raise ValueError("Invalid goal_id")

        strategy = TOOL_MAPPING[tool_name]

        if first_strategy is None:
            first_strategy = strategy

        # Track consecutive attempts with same strategy.
        if strategy == last_strategy:
            same_strategy_attempts += 1
        else:
            last_strategy = strategy
            same_strategy_attempts = 1

        print("Agent selected:", tool_name)
        print("Strategy:", strategy)

        # ------------------------------------------
        # STEP 4: EXECUTE MOCK VERIFICATION TOOL
        # ------------------------------------------

        result = execute_mock_tool_v2(
            goal=goal,
            strategy=strategy,
            attempt=attempt,
            seed=EXPERIMENT_SEED
        )

        attempts_used += 1

        print(
            "Mock probability:",
            result["success_probability"]
        )

        print(
            "Random sample:",
            result["random_sample"]
        )

        print("Tool result:", result["status"])

        # ------------------------------------------
        # STEP 5: SAVE EXECUTION HISTORY
        # ------------------------------------------

        record = {
            "timestamp": datetime.now(
                timezone.utc
            ).isoformat(),

            "model": MODEL,
            "goal_id": goal_id,
            "attempt": attempt,

            "strategy": strategy,
            "tool": tool_name,

            "status": result["status"],

            "probability": result["success_probability"],
            "sample": result["random_sample"],

            "seed": EXPERIMENT_SEED,
            "execution_mode": "MOCK",

            "harness_forced_retry": (
                allowed_tool_name is not None
            )
        }

        save_record(record)

        # ------------------------------------------
        # STEP 6: CHECK COVERAGE RESULT
        # ------------------------------------------

        if result["status"] == "HIT":

            print("\nGOAL CLOSED (MOCK)")

            return {
                "closed": True,
                "attempts": attempts_used,
                "first_strategy": first_strategy
            }

        # ------------------------------------------
        # STEP 7: FEEDBACK TO AGENT
        # ------------------------------------------

        # Do not expose internal synthetic probabilities
        # or random samples to the Agent.
        agent_feedback = {
            "goal_id": goal_id,
            "strategy": strategy,
            "status": result["status"],
            "execution_mode": "MOCK"
        }

        messages.append(message)

        messages.append({
            "role": "tool",
            "tool_name": tool_name,
            "content": json.dumps(agent_feedback)
        })

        print("Feedback sent to Agent.")

        if attempt < MAX_ATTEMPTS:

            messages.append({
                "role": "user",
                "content": (
                    "The previous attempt returned MOCK MISS. "
                    "A single MISS does not necessarily mean "
                    "that the selected strategy is inappropriate. "
                    "Consider the feedback and request exactly "
                    "one available verification tool. "
                    "Follow all Harness restrictions."
                )
            })

    print("\nBUDGET EXHAUSTED - MOCK MISS")

    return {
        "closed": False,
        "attempts": attempts_used,
        "first_strategy": first_strategy
    }


# ==================================================
# 7. MAIN EXPERIMENT
# ==================================================

def main():

    print("===================================")
    print("    FUSIONDV AGENT HARNESS V0.2")
    print("===================================")

    print("Model:", MODEL)
    print("Mode: SYNTHETIC / MOCK")
    print("Seed:", EXPERIMENT_SEED)
    print("Retry policy:", MIN_RETRY_ATTEMPTS)

    goals = load_goals()

    total = len(goals)
    closed = 0
    first_choices_correct = 0
    total_attempts = 0
    errors = 0

    for goal in goals:

        try:

            result = run_goal(goal)

            if result["closed"]:
                closed += 1

            total_attempts += result["attempts"]

            if (
                result["first_strategy"]
                == goal["reference_strategy"]
            ):
                first_choices_correct += 1

        except Exception as error:

            errors += 1

            print(
                f"ERROR [{goal['goal_id']}]: "
                f"{type(error).__name__}: {error}"
            )

    # ------------------------------------------
    # EXPERIMENT SUMMARY
    # ------------------------------------------

    print("\n===================================")
    print("             SUMMARY")
    print("===================================")

    print("Total goals:", total)
    print("Mock closed:", closed)
    print("Errors:", errors)

    print(
        "Correct first strategy:",
        first_choices_correct,
        "/",
        total
    )

    print(
        "Total successful tool executions recorded:",
        total_attempts
    )

    if total > 0:

        print(
            "Mock closure rate:",
            f"{closed / total * 100:.2f}%"
        )

        print(
            "First strategy accuracy:",
            f"{first_choices_correct / total * 100:.2f}%"
        )

    print("History:", HISTORY_FILE)


if __name__ == "__main__":
    main()
