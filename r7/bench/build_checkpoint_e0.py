#!/usr/bin/env python3
"""Build r7/bench/checkpoint_e0.json from the R7 audit replays (see tools/fusiondv_checkpoints.py).

E0 = riscv-arch-test (C70/E0_arch_INCLUDED, minus FusionDV-written 'directed-*' tests) + riscv-dv PyFlow ELFs
(C70/E0_652_filelist), replayed by the R7 audit on the R7 DUT, credited with the R7 per-bin oracle and
restricted to bins the R7 ledger credits. Nothing is re-simulated here.
"""
import json
import sys
import time
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
import fusiondv_checkpoints as checkpoints  # noqa: E402

record = dict(schema="fusiondv.bench.checkpoint.v2", name="E0", built=time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
              definition=__doc__.strip(), **checkpoints.derive_e0())
(R / "r7/bench/checkpoint_e0.json").write_text(json.dumps(record, indent=0) + "\n")
print(json.dumps({k: v for k, v in record.items() if k not in ("observed", "validated", "inputs")}, indent=1))
