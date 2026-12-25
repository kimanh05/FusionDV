#!/usr/bin/env bash
set -eu
c=~/riscv-tools/cva6-pulp-v1.0.0
grep -RinE 'cp_pmp_permission_scenario|cp_.*wfi' "$c/src" "$c/verif/sim" --include='*.sv' --include='*.svh' --include='*.cpp' --include='*.h' | cut -c1-240 | head -35
cat "$c/core/pmp/src/pmp_entry.sv"
ls -l /tmp/fusiondv-r2-*/release/runs || true
