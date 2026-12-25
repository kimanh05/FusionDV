
import json
import requests

from mock_tools import load_goals, execute_mock_tool

MODEL = "qwen3:4b-instruct"
URL = "http://localhost:11434/api/chat"

TOOL_NAMES = {
    "data_sensitive_tool": "DATA",
    "sequence_generation_tool": "SEQUENCE",
    "state_reachability_tool": "STATE"
}

# Define the tools available to the LLM.
tools = []

for tool_name, strategy in TOOL_NAMES.items():
    descriptions = {
        "DATA": "Target operand boundary and special data values.",
        "SEQUENCE": "Target instruction ordering and dependencies.",
        "STATE": "Target privilege, trap, interrupt and architectural state."
    }

    tools.append({
        "type": "function",
        "function": {
            "name": tool_name,
            "description": descriptions[strategy],
            "parameters": {
                "type": "object",
                "properties": {
                    "goal_id": {
                        "type": "string",
                        "description": "ID of the coverage goal."
                    }
                },
                "required": ["goal_id"]
            }
        }
    })


def ask_agent(messages):
    response = requests.post(
        URL,
        json={
            "model": MODEL,
            "messages": messages,
            "tools": tools,
            "stream": False,
            "options": {"temperature": 0}
        },
        timeout=240
    )

    response.raise_for_status()
    return response.json()["message"]


def main():
    goals = load_goals()

    # Start with G001 only.
    goal = goals[0]

    # Hide the reference strategy from the Agent.
    public_goal = {
        key: value
        for key, value in goal.items()
        if key != "reference_strategy"
    }

    system_prompt = """
You are the FusionDV verification strategy agent.

Choose exactly one available tool to address
the uncovered RISC-V functional coverage goal.

DATA: operand-dependent corner cases.
SEQUENCE: instruction ordering and dependencies.
STATE: architectural state and reachability.

Do not invent HIT/MISS results.
Do not claim a tool has executed until you
receive its result.

RISC-V signed DIV overflow has defined behavior:
the quotient equals the dividend and no
arithmetic overflow trap is generated.

You must call one appropriate tool.


Strategy transition rules:
- A single MISS does not prove the strategy is wrong.
- Distinguish a mock execution from real coverage.
- Do not switch strategies without supporting evidence.
- Prefer retrying a suitable strategy with modified
  parameters before escalating to another strategy.
- Never invent tool names.
- Only use tools explicitly provided by the Harness.
- Do not claim that a tool has executed unless the
  Harness returned its execution result.

"""

    messages = [
        {
            "role": "system",
            "content": system_prompt
        },
        {
            "role": "user",
            "content": json.dumps(
                public_goal,
                ensure_ascii=False
            )
        }
    ]

    print("=== FUSIONDV TOOL CALLING TEST ===")
    print("Goal:", goal["goal_id"])
    print("Asking Agent to choose a tool...")

    message = ask_agent(messages)

    calls = message.get("tool_calls") or []

    if not calls:
        print("Agent did not call any tool.")
        print("Response:", message.get("content"))
        return

    if len(calls) != 1:
        print("Rejected: expected exactly one tool call.")
        return

    call = calls[0]
    function = call["function"]

    tool_name = function["name"]
    arguments = function.get("arguments", {})

    if isinstance(arguments, str):
        arguments = json.loads(arguments)

    print("\nAgent requested:", tool_name)
    print("Arguments:", arguments)

    # Harness validates the tool request.
    if tool_name not in TOOL_NAMES:
        print("Rejected: unsupported tool.")
        return

    if arguments.get("goal_id") != goal["goal_id"]:
        print("Rejected: invalid goal ID.")
        return

    strategy = TOOL_NAMES[tool_name]

    # Harness executes the mock tool.
    result = execute_mock_tool(
        goal=goal,
        strategy=strategy,
        attempt=1
    )

    print("\nHarness executed:", tool_name)
    print("Execution mode:", result["execution_mode"])
    print("Tool status:", result["status"])

    # Return the tool result to the Agent.
    messages.append(message)

    messages.append({
        "role": "tool",
        "tool_name": tool_name,
        "content": json.dumps(result)
    })


    # Ask Agent to analyze feedback without calling
    # another tool in this single-call experiment.
    messages.append({
        "role": "user",
        "content": (
            "Analyze the previous tool result. "
            "This is a MOCK execution. "
            "A single MISS does not prove the strategy "
            "was incorrect. "
            "Do not request another tool execution. "
            "Explain whether the selected strategy "
            "is still conceptually appropriate and "
            "what should happen next."
        )
    })

    response = requests.post(
        URL,
        json={
            "model": MODEL,
            "messages": messages,
            "stream": False,
            "options": {"temperature": 0}
        },
        timeout=240
    )

    response.raise_for_status()

    print("\n=== AGENT FEEDBACK ===")
    print(
        response.json()["message"].get("content", "")
    )



if __name__ == "__main__":
    main()
