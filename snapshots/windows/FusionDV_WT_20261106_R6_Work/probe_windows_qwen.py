"""Run a standalone live Windows Ollama decision from a captured WT packet."""
import argparse
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent / "fusiondv-cva6-integration-v110/tools"))
import cva6_agent as agents
import cva6_wt_planner as planner
from cva6_wt_evidence import encoded

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("context", type=Path)
parser.add_argument("output", type=Path)
args = parser.parse_args()
context = json.loads(args.context.read_bytes())
args.output.mkdir()
def save(path, value):
    path.write_bytes(encoded(value))
save(args.output / "selector_context.json", context)
plan, provider = agents.select(agents.ProviderAgent("ollama", "qwen3:4b-instruct"),
                               context, args.output, 240, 0, "stop",
                               lambda raw: planner.validate(raw, context), save)
print(json.dumps({"provider": provider, "decision": plan}, ensure_ascii=False))

