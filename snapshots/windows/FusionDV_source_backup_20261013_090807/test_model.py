
import requests

OLLAMA_URL = "http://localhost:11434/api/chat"
MODEL = "qwen3:4b-instruct"

messages = [
    {
        "role": "system",
        "content": (
            "You are an expert in RISC-V Design Verification. "
            "Classify functional coverage holes as DATA, "
            "SEQUENCE, or STATE. "
            "Recommend an appropriate verification strategy. "
            "Follow RISC-V ISA specifications."
        )
    },
    {
        "role": "user",
        "content": (
            "Coverage Goal: DIV with rs1 = INT_MIN and rs2 = -1. "
            "Status: MISS. "
            "Classify this hole and recommend a strategy."
        )
    }
]

payload = {
    "model": MODEL,
    "messages": messages,
    "stream": False,
    "options": {
        "temperature": 0
    }
}

print("Connecting to local Qwen3...")

try:
    response = requests.post(
        OLLAMA_URL,
        json=payload,
        timeout=180
    )
    response.raise_for_status()

    result = response.json()

    print("\n=== MODEL RESPONSE ===")
    print(result["message"]["content"])

except requests.exceptions.RequestException as e:
    print(f"Connection error: {e}")
