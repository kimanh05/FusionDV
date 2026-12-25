#!/usr/bin/env python3

import os
import sys
from pathlib import Path

real = os.environ["E0_REAL_VERILATOR"]
source = os.environ["E0_IRQ_SOURCE"]
original = Path(os.environ["E0_ORIGINAL_TB"]).resolve()

args = sys.argv[1:]

# Forward version and informational invocations unchanged.
if "--top-module" not in args:
    os.execv(real, [real] + args)

matches = []

for i, token in enumerate(args):
    if token.startswith("-"):
        continue

    candidate = Path(token)

    try:
        if candidate.resolve() == original:
            matches.append(i)
    except OSError:
        pass

if len(matches) != 1:
    print(
        "[E0_IRQ_WRAPPER] ERROR: Expected exactly one "
        f"original testbench, found {len(matches)}",
        file=sys.stderr,
        flush=True
    )
    sys.exit(1)

args[matches[0]] = source

print(
    "[E0_IRQ_WRAPPER] Replaced original testbench with:",
    source,
    file=sys.stderr,
    flush=True
)

os.execv(real, [real] + args)
