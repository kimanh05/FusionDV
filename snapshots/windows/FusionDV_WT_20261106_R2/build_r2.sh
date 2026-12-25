#!/usr/bin/env bash
set -euo pipefail
d=/tmp/fusiondv-r2-dqbiil
ws="$PWD/FusionDV_WT_20261106_R2"
old="$PWD/FusionDV_Agent_WT_20261106/FusionDV_Mentor_20261106_Agent_BMC_WT.zip.sha256"
name=FusionDV_Mentor_20261106_Agent_BMC_WT_R2.zip
build=$(mktemp -d /tmp/fusiondv-r2-pack-XXXXXX)
python3 "$ws/report_r2.py" "$d/release"
python3 "$ws/package_r2.py" "$d/base.zip" "$old" "$d/release" "$build"
cd "$build"
sha256sum -c "$name.sha256"
mkdir clean
unzip -q "$name" -d clean
ln -s ~/riscv-tools/oss-cad-suite clean/riscv-tools/oss-cad-suite
cd clean
{
  bash setup.sh
  for mode in smoke campaign benchmark; do
    bash run.sh "$mode" --help >/dev/null
    echo "CLI help passed: $mode"
  done
  root=$PWD
  cd fusiondv-cva6-integration-v110/tools
  FUSIONDV_PMP_EVIDENCE="$root/evidence/r2" python3 -m unittest     test_cva6_agent test_cva6_campaign_wt test_cva6_compact_v116     test_cva6_orchestrator_regression test_cva6_deviation test_cva6_candidate_state     test_cva6_differential_gate test_cva6_wt_r2
  echo "Clean extraction verified: $root"
} 2>&1 | tee "$build/VERIFY_R2.log"
grep -q 'STATE target available: cg_pmp.cp_pmp_permission_scenario.R_allow_load' "$build/VERIFY_R2.log"
grep -q 'STATE target available: cg_pmp.cp_pmp_permission_scenario.W_allow_store' "$build/VERIFY_R2.log"
cd "$ws"
test ! -e "$name"
cp "$build/$name" "$name.partial"
mv -n "$name.partial" "$name"
cp "$build/$name.sha256" "$build/VERIFY_R2.log" ./
cp "$d/release/runs/BAO_CAO_BAN_GIAO_VI.md" ./
sha256sum -c "$name.sha256" | tee -a VERIFY_R2.log
