
import json
from pathlib import Path


BASE_DIR = Path(__file__).resolve().parent

SUPPORTED_STRATEGIES = {
    "DATA",
    "SEQUENCE",
    "STATE"
}


def load_goals():
    """Load synthetic coverage goals from JSON."""
    file_path = BASE_DIR / "coverage_goals.json"

    with open(file_path, "r", encoding="utf-8") as f:
        data = json.load(f)

    return data["goals"]


def execute_mock_tool(goal, strategy, attempt=1):
    """
    Simulate a verification tool execution.

    This does NOT execute RTL or collect real coverage.
    The result follows predefined demonstration rules.
    """

    if strategy not in SUPPORTED_STRATEGIES:
        raise ValueError(
            f"Unsupported strategy: {strategy}"
        )

    if attempt < 1:
        raise ValueError("Attempt must be >= 1")

    reference = goal["reference_strategy"]

    # A matching strategy succeeds on attempt 2.
    # A mismatched strategy stays MISS.
    # This rule is only for testing the harness flow.
    hit = (
        strategy == reference
        and attempt >= 2
    )

    return {
        "goal_id": goal["goal_id"],
        "strategy": strategy,
        "attempt": attempt,
        "status": "HIT" if hit else "MISS",
        "execution_mode": "MOCK",
        "valid_for_real_coverage": False
    }


if __name__ == "__main__":

    goals = load_goals()

    print("=== FUSIONDV MOCK VERIFICATION ===")

    for goal in goals:

        print(f"\nGoal: {goal['goal_id']}")
        print(f"Name: {goal['name']}")

        # Temporary manual strategy selection.
        # The LLM Agent will replace this step later.
        strategy = goal["reference_strategy"]

        for attempt in range(1, 4):

            result = execute_mock_tool(
                goal=goal,
                strategy=strategy,
                attempt=attempt
            )

            print(
                f"Attempt {attempt}: "
                f"{strategy} -> {result['status']}"
            )

            if result["status"] == "HIT":
                break
