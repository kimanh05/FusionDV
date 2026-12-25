#!/usr/bin/env bash
set -euo pipefail
export PATH="$HOME/riscv-tools/tools/verilator-v5.052/bin:$PATH"
cd "$HOME/fusiondv-cva6-integration-v110"
for tool in python3 riscv64-unknown-elf-gcc riscv64-unknown-elf-nm verilator; do
    command -v "$tool"
done
verilator --version
sha256sum -c <<EOF
0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836  experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1/e0_observed_plus_validated_arch.dat
424154eaf2ba02e9466ee815d4e4a8f76ef90d72d49d4f21ff059d27f821bafc  reports/C70_traditional_20261105.zip
EOF
export PYTHONDONTWRITEBYTECODE=1
export PYTHONPATH=tools:.
python3 - <<'PY'
from c70_checkpoint_20261105 import OUT, sha
import json, zipfile
with zipfile.ZipFile(OUT) as archive:
    manifest = json.loads(archive.read('SHA256.json'))
    assert all(sha(archive.read(name)) == digest for name, digest in manifest.items())
    print('C70 manifest verified:', len(manifest), 'entries')
PY
python3 -m unittest discover -s tools -p test_cva6_differential_gate.py
python3 -m unittest discover -s tools -p test_cva6_compact_v116.py
