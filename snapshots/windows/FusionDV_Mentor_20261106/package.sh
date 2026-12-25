#!/usr/bin/env bash
# Package only the isolated Linux release tree. Run from the Windows workspace.
set -euo pipefail
root="$(realpath "$1")"
out="$(realpath -m "$2")"
support="$(cd "$(dirname "$0")" && pwd)"
archive="$out/FusionDV_Mentor_20261106.tar.gz"
mkdir -p "$out"
stage="$(mktemp -d)"
trap 'rm -r -- "$stage"' EXIT
for dir in evidence riscv-tools fusiondv-cva6-integration-v110; do
  cp -al -- "$root/$dir" "$stage/$dir"
done
cp -- "$support/"{README.md,RUN_HISTORY.md,TESTPLAN.md,EXCLUSIONS.md,verify_release.py} "$stage/"
if [[ -L "$stage/riscv-tools/oss-cad-suite" ]]; then
  unlink "$stage/riscv-tools/oss-cad-suite"
fi
cd "$stage"
find . -type d -name __pycache__ -prune -exec rm -r -- {} +
f=fusiondv-cva6-integration-v110/experiments/cva6_closure
# Keep runtime history outside the seed state for a clean first launch.
mkdir -p evidence/smoke-final
for name in orchestrator_v116 round1smokesequence round1smokestate; do
  if [[ -d "$f/$name" ]]; then
    mv -- "$f/$name" "evidence/smoke-final/$name"
  fi
done
for path in riscv-tools/cva6-pulp-v1.0.0/{.fusiondv-dut-worker.lock,trace_hart_0.dasm,trace_rvfi_hart_00.dasm,logs/round1b/coverage_smoke.dat}; do
  if [[ -f "$path" ]]; then unlink "$path"; fi
done
find . -type f ! -name SHA256SUMS -print0 | LC_ALL=C sort -z | xargs -0 sha256sum > SHA256SUMS
sha256sum -c SHA256SUMS --quiet
tar --sort=name --mtime='2026-11-05 00:00:00Z' --owner=0 --group=0 --numeric-owner -cf - . \
  | gzip -n -1 > "$archive.partial"
gzip -t "$archive.partial"
mv -- "$archive.partial" "$archive"
(cd "$out" && sha256sum "$(basename "$archive")" > "$(basename "$archive").sha256.partial")
mv -- "$archive.sha256.partial" "$archive.sha256"
cp SHA256SUMS "$out/SHA256SUMS"

