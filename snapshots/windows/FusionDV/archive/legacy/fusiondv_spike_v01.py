
import json
import subprocess
from datetime import datetime, timezone
from pathlib import Path

import requests


# ==================================================
# 1. CONFIGURATION
# ==================================================

MODEL = "qwen3:4b-instruct"
OLLAMA_URL = "http://localhost:11434/api/chat"

WSL_DISTRIBUTION = "Ubuntu"
SPIKE_ADAPTER_PATH = (
    "/home/kiman/fusiondv-spike/spike_adapter.py"
)

BASE_DIR = Path(__file__).resolve().parent
HISTORY_FILE = BASE_DIR / "run_history_spike.jsonl"

GOAL = {
    "goal_id": "G001",
    "name": "DIV signed overflow",
    "status": "MISS",
    "description": (
        "Execute RV64 DIV with rs1 = INT_MIN "
        "and rs2 = -1. Verify that the quotient "
        "equals INT_MIN without an overflow trap."
    ),
    "context": {
        "instruction": "DIV",
        "xlen": 64,
        "rs1": "0x8000000000000000",
        "rs2": "0xffffffffffffffff",
        "expected_quotient": "0x8000000000000000"
    }
}

TOOL_MAPPING = {
    "data_sensitive_tool": "DATA",
    "sequence_generation_tool": "SEQUENCE",
    "state_reachability_tool": "STATE"
}


# ==================================================
# 2. AGENT TOOLS
# ==================================================

def build_tools():

    descriptions = {
        "data_sensitive_tool": (
            "Generate or execute targeted RISC-V "
            "operand corner-case tests."
        ),
        "sequence_generation_tool": (
            "Handle instruction sequences, ordering "
            "and data dependencies."
        ),
        "state_reachability_tool": (
            "Handle privilege modes, CSR states, "
            "traps and interrupts."
        )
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
                            "type": "string"
                        }
                    },
                    "required": ["goal_id"]
                }
            }
        })

    return tools


# ==================================================
# 3. LOCAL LLM AGENT
# ==================================================

SYSTEM_PROMPT = """
You are the strategy-selection Agent of FusionDV.

Classify a RISC-V functional coverage goal and
request exactly one appropriate verification tool.

Available strategies:

DATA:
Operand values, arithmetic boundaries,
data-sensitive corner cases.

SEQUENCE:
Instruction sequences, ordering,
RAW dependencies.

STATE:
Privilege modes, CSR, interrupts,
trap and return-state reachability.

Select only from the supplied tools.

The Python Harness validates and executes tools.
You do not execute them yourself.

Never fabricate HIT or MISS results.

For RISC-V signed DIV overflow (INT_MIN / -1),
the quotient is INT_MIN and no arithmetic
overflow trap is generated.

Request exactly one tool call.
"""


def select_tool(goal):

    response = requests.post(
        OLLAMA_URL,
        json={
            "model": MODEL,
            "messages": [
                {
                    "role": "system",
                    "content": SYSTEM_PROMPT
                },
                {
                    "role": "user",
                    "content": json.dumps(goal)
                }
            ],
            "tools": build_tools(),
            "stream": False,
            "options": {
                "temperature": 0
            }
        },
        timeout=240
    )

    response.raise_for_status()

    message = response.json()["message"]
    calls = message.get("tool_calls") or []

    if len(calls) != 1:
        raise RuntimeError(
            f"Expected 1 tool call, got {len(calls)}"
        )

    function = calls[0]["function"]
    tool_name = function["name"]

    arguments = function.get("arguments", {})

    if isinstance(arguments, str):
        arguments = json.loads(arguments)

    if not isinstance(arguments, dict):
        raise RuntimeError("Invalid tool arguments")

    if tool_name not in TOOL_MAPPING:
        raise RuntimeError(
            f"Unknown tool: {tool_name}"
        )

    if arguments.get("goal_id") != goal["goal_id"]:
        raise RuntimeError("Invalid goal_id")

    return tool_name, TOOL_MAPPING[tool_name]


# ==================================================
# 4. WSL / SPIKE EXECUTION BRIDGE
# ==================================================

def execute_spike_adapter():

    command = [
        "wsl.exe",
        "-d",
        WSL_DISTRIBUTION,
        "--",
        "python3",
        SPIKE_ADAPTER_PATH
    ]

    execution = subprocess.run(
        command,
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        timeout=120
    )

    if execution.returncode != 0:
        raise RuntimeError(
            "WSL Spike Adapter failed.\n"
            f"STDOUT: {execution.stdout}\n"
            f"STDERR: {execution.stderr}"
        )

    try:
        feedback = json.loads(
            execution.stdout.strip()
        )
    except json.JSONDecodeError as error:
        raise RuntimeError(
            "Invalid JSON from Spike Adapter: "
            + execution.stdout
        ) from error

    if feedback.get("goal_id") != GOAL["goal_id"]:
        raise RuntimeError("Unexpected feedback goal_id")

    if feedback.get("execution_mode") != "SPIKE_ISS":
        raise RuntimeError("Unexpected execution mode")

    if feedback.get("status") not in (
        "HIT", "MISS"
    ):
        raise RuntimeError(
            "Invalid execution status: "
            + str(feedback.get("status"))
        )

    return feedback


# ==================================================
# 5. RUN HISTORY
# ==================================================

def save_history(record):

    with HISTORY_FILE.open(
        "a",
        encoding="utf-8"
    ) as file:

        file.write(
            json.dumps(
                record,
                ensure_ascii=False
            ) + "\n"
        )


# ==================================================
# 6. HARNESS EXECUTION
# ==================================================

def main():

    print("=" * 50)
    print("       FUSIONDV + REAL SPIKE V0.1")
    print("=" * 50)

    print("Model:", MODEL)
    print("Goal:", GOAL["goal_id"])
    print("Execution: WSL2 / Spike ISS")
    print()

    print("[1] Agent analyzing coverage goal...")

    tool_name, strategy = select_tool(GOAL)

    print("Agent selected:", tool_name)
    print("Strategy:", strategy)

    print()
    print("[2] Harness validating tool...")

    # Only G001 DATA has a real implementation.
    # Never substitute a MOCK result for a real tool.
    if tool_name != "data_sensitive_tool":
        raise RuntimeError(
            "Selected tool has no real adapter yet: "
            + tool_name
        )

    print("Tool validated.")

    print()
    print("[3] Calling Ubuntu WSL2...")

    feedback = execute_spike_adapter()

    print("WSL / Spike execution completed.")

    print()
    print("[4] Feedback from Spike:")

    print(
        json.dumps(
            feedback,
            indent=2,
            ensure_ascii=False
        )
    )

    record = {
        "timestamp": datetime.now(
            timezone.utc
        ).isoformat(),
        "goal_id": GOAL["goal_id"],
        "model": MODEL,
        "selected_strategy": strategy,
        "selected_tool": tool_name,
        "execution_mode": "SPIKE_ISS",
        "feedback": feedback
    }

    save_history(record)

    print()
    print("=" * 50)
    print("                SUMMARY")
    print("=" * 50)

    print("Agent strategy:", strategy)
    print("Spike status:", feedback["status"])
    print("Execution mode: SPIKE_ISS")
    print("History:", HISTORY_FILE)

    print()
    print("NOTE:")
    print("This is a directed ISS execution test.")
    print("It is NOT DUT RTL functional coverage.")


if __name__ == "__main__":

    try:
        main()

    except Exception as error:
        print()
        print("ERROR:", error)
        raise SystemExit(1)
