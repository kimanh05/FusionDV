#!/usr/bin/env python3
"""Exit nonzero unless two campaign summaries end at the same coverage."""
import json
import sys

first, second = (json.load(open(path))["final"] for path in sys.argv[1:3])
if first != second:
    raise SystemExit(f"Final coverage differs: {first} != {second}")
