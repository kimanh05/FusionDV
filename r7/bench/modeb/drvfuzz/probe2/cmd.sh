#!/bin/bash
set -u
D=$HOME/riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz
export RISCV=/usr
export RISCV_WRAPPER_CVA6_RV64_BIN=$HOME/fusiondv-r7-wip/r7/bench/modeb/drvfuzz/shim/cva6_wt_dut.sh
export RISCV_WRAPPER_SPIKE_BIN=$HOME/fusiondv-r7-wip/riscv-tools/cva6-pulp-v1.0.0/work-ver-wt/spike
export RUST_LOG=info
cd $D
exec taskset -c 0,1 /usr/bin/time -v timeout 300 $D/target/release/DRVFuzz diff-spike --testcase-config "$1/testcase_config.toml" --run-dir "$1/run" --riscv-impl cva6 --max-runs "${2:-1}" --impl-timeout "$1/impl_timeout.toml" --run-options "$1/run_options.toml" --sdmodel --sdmodel-probability 0.5
