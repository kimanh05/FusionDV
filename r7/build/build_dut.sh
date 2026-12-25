#!/usr/bin/env bash
# Rebuild Variane_native_signature with the recorded Verilator arguments.
# Usage: build_dut.sh <label> [patch-file]
# Runs in a private mount namespace: the copied tree is bound over the host path so
# coverage keys keep their absolute path, while the host tree is never written.
set -euo pipefail
LABEL=$1; PATCH=${2:-}
HERE=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
HOST=$HOME/riscv-tools/cva6-pulp-v1.0.0
SRC=$HERE/src-$LABEL; OUT=$HERE/out-$LABEL
HARNESS=$HERE/../../riscv-tools/cva6-pulp-v1.0.0/work-ver-wt/ariane_tb_native_signature.cpp
test ! -e "$SRC" -a ! -e "$OUT"
mkdir -p "$OUT"
rsync -a --exclude 'work-ver*' --exclude 'logs' --exclude '.git' --exclude 'trace_*.dasm' --exclude '*.bak_*' "$HOST/" "$SRC/"
if [ -n "$PATCH" ]; then (cd "$SRC" && patch -p1 --no-backup-if-mismatch < "$PATCH"); fi
cp "$HARNESS" "$SRC/tests/round1/ariane_tb_native_signature.cpp"
export HOST SRC OUT HERE
unshare --user --map-root-user --mount bash -euo pipefail -c '
  mount --bind "$SRC" "$HOST"
  cd "$HOST"
  export VERILATOR_ROOT=$HOME/riscv-tools/tools/verilator-v5.052/share/verilator
  export PATH=$HOME/riscv-tools/tools/verilator-v5.052/bin:$PATH
  export CVA6_REPO_DIR=$HOST TARGET_CFG=cv64a6_imafdc_sv39
  export HPDCACHE_DIR=$HOST/core/cache_subsystem/hpdcache
  export HPDCACHE_TARGET_CFG=$HOST/core/include/cva6_hpdcache_default_config_pkg.sv
  python3 -B -c "import json,os,sys; os.execvp(\"verilator\", [\"verilator\"]+json.load(open(sys.argv[1])))" "$HERE/verilator_args.json"
  W=work-ver-cov-scoped-hpdcfg
  make -C $W -f Variane_testharness.mk -j6 VM_USER_CLASSES="SimDTM SimJTAG msim_helper remote_bitbang ariane_tb_native_signature" Variane_testharness
  cp $W/Variane_testharness "$OUT/Variane_native_signature"
'
sha256sum "$OUT/Variane_native_signature"
echo BUILD_OK "$LABEL"
