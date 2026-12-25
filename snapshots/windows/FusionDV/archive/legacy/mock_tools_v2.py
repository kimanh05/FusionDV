
import hashlib
import random

from mock_tools import load_goals


STRATEGIES = ("DATA", "SEQUENCE", "STATE")

# Synthetic success probabilities.
# These are assumed values, NOT experimental
# measurements from a real RISC-V DUT.
SUCCESS_PROBABILITIES = {
    "G001": {
        "DATA": 0.80,
        "SEQUENCE": 0.15,
        "STATE": 0.05
    },
    "G002": {
        "DATA": 0.10,
        "SEQUENCE": 0.75,
        "STATE": 0.10
    },
    "G003": {
        "DATA": 0.05,
        "SEQUENCE": 0.15,
        "STATE": 0.55
    }
}


def execute_mock_tool_v2(
    goal,
    strategy,
    attempt,
    seed=42
):
    """
    Simulate one verification execution.

    Uses reproducible random sampling.
    Does not run actual RTL or collect coverage.
    """

    goal_id = goal["goal_id"]

    if strategy not in STRATEGIES:
        raise ValueError(
            f"Unsupported strategy: {strategy}"
        )

    if attempt < 1:
        raise ValueError(
            "Attempt must be >= 1"
        )

    if goal_id not in SUCCESS_PROBABILITIES:
        raise ValueError(
            f"No mock model for goal: {goal_id}"
        )

    probability = SUCCESS_PROBABILITIES[
        goal_id
    ][strategy]

    # Stable random sampling for reproducibility.
    sample_key = (
        f"{seed}:{goal_id}:{strategy}:{attempt}"
    )

    digest = hashlib.sha256(
        sample_key.encode("utf-8")
    ).digest()

    random_seed = int.from_bytes(
        digest[:8],
        byteorder="big"
    )

    rng = random.Random(random_seed)
    sample = rng.random()

    hit = sample < probability

    return {
        "goal_id": goal_id,
        "strategy": strategy,
        "attempt": attempt,
        "status": "HIT" if hit else "MISS",
        "execution_mode": "MOCK",
        "success_probability": probability,
        "random_sample": round(sample, 4),
        "valid_for_real_coverage": False
    }


if __name__ == "__main__":

    goals = load_goals()

    print("=== FUSIONDV MOCK TOOLS V0.2 ===")

    for goal in goals:

        print(f"\nGoal: {goal['goal_id']}")

        for strategy in STRATEGIES:

            result = execute_mock_tool_v2(
                goal=goal,
                strategy=strategy,
                attempt=1,
                seed=42
            )

            print(
                f"{strategy:8} | "
                f"p={result['success_probability']:.2f} | "
                f"sample={result['random_sample']:.4f} | "
                f"{result['status']}"
            )
