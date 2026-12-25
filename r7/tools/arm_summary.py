#!/usr/bin/env python3
"""Print the headline numbers of finished campaign arms."""
import json
import sys
from pathlib import Path

for arm in sys.argv[1:]:
    summary = json.loads((Path(arm) / "summary.json").read_text())
    print(Path(arm).name, {k: summary.get(k) for k in ("provider", "model", "baseline", "final", "stop", "seconds")})
