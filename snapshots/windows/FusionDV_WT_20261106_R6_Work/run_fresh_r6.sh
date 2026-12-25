#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
verification="$here/${FUSIONDV_R6_VERIFY_DIR:-r6-live-verification}"
mkdir -p "$verification"
exec 9>"$verification/verification.lock"
flock -n 9
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
archive="$here/../FusionDV_WT_20261106_R5_Work/FusionDV_Mentor_20261106_Agent_BMC_WT_R5.zip"
if [[ $# == 0 ]]; then
    fresh=$(mktemp -d /tmp/fusiondv-r6-fresh-XXXXXX)
    unzip -q "$archive" -d "$fresh"
    (cd "$fresh"; sha256sum -c --quiet SHA256SUMS)
else
    fresh=$(realpath -- "$1")
    [[ "$fresh" == /tmp/fusiondv-r6-fresh-* ]]
fi
cd "$fresh"
{
    uname -srmo
    lscpu | sed -n '/^CPU(s):/p; /^Model name:/p'
    free -m
    python3 --version
    riscv64-unknown-elf-gcc --version | sed -n '1p'
    printf '%s\n' 'Replay order: deterministic, windows-ollama. Sequential runs. Provider latency included.'
} > "$verification/environment.log"
if [[ -d /home/kiman/riscv-tools/oss-cad-suite && ! -e riscv-tools/oss-cad-suite ]]; then
    ln -s /home/kiman/riscv-tools/oss-cad-suite riscv-tools/oss-cad-suite
fi
printf '%s\n' "$fresh" > "$verification/fresh_path.txt"
bash setup.sh
cp "$here"/fusiondv-cva6-integration-v110/tools/*.py fusiondv-cva6-integration-v110/tools/
cp "$here"/wt_evidence.json .
(
    cd fusiondv-cva6-integration-v110/tools
    python3 -m unittest -v test_cva6_agent test_cva6_compact_v116 test_cva6_hole_analysis test_cva6_wt_evidence
) 2>&1 | tee "$verification"/regression.log
mkdir -p runs
flags=(--post-r3 --rounds 2 --plateau 0 --timeout 90 --llm-timeout 240 --seconds 900 --wt-evidence wt_evidence.json)
status=0
for provider in deterministic windows-ollama; do
    test ! -e "$verification/r6-$provider"
    bash run.sh campaign "${flags[@]}" --provider "$provider" --out "runs/r6-$provider" || status=1
    cp -r "runs/r6-$provider" "$verification"/
done
exit "$status"

