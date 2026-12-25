#!/usr/bin/env bash
set -eu
r=/tmp/fusiondv-r2-dqbiil/release
sed -n '150,206p' "$r/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv"
tar -tzf "$r/source/cva6-pulp-v1.0.0-source.tar.gz" | grep -E '(pmp/(src/.*sv)|/lzc.sv|/cf_math_pkg.sv)$' | head -20
cat "$r"/fusiondv-cva6-integration-v110/src/backends/state/cva6_jalr_proxy_v120.sv.in | head -35
ls "$r"/runs/auto-baseline
