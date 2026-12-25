#!/bin/bash
# FusionDV Mode B shim for DRVFuzz's CVA6 wrapper (RISCV_WRAPPER_CVA6_RV64_BIN).
# DRVFuzz runs: <bin> <elf> +elf_file=<elf> +tohost_addr=<hex> +trace_log_dir=<dir> +debug_disable
# The pinned WT Verilator model writes its coverage database to ./logs/round1b/coverage_smoke.dat and aborts if the
# directory is missing, so the shim creates it. It also adds the same harness arguments the FusionDV common runner
# uses (Verilator seed, cycle cap, +cov_log), so a native DUT run equals a common-runner DUT run of the same ELF.
# It does not change DRVFuzz, the DUT binary or the arguments DRVFuzz passes.
set -u
mkdir -p logs/round1b
exec "$HOME/fusiondv-r7-wip/riscv-tools/cva6-pulp-v1.0.0/work-ver-wt-r7/Variane_native_signature" \
     --seed=20261028 --max-cycles=200000 "$@" +time_out=200000 +cov_log
