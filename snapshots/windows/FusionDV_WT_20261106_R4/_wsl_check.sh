set -euo pipefail
root=~/fusiondv-wt-r4-work
python3 "$1/_build_r4.py" "$1" "$root"
exec > >(tee "$1/VERIFY_R4.log") 2>&1
cd "$1"
sha256sum -c FusionDV_Mentor_20261106_Agent_BMC_WT_R4.zip.sha256
fresh=$(mktemp -d /tmp/fusiondv-r4-fresh-XXXXXX)
unzip -q FusionDV_Mentor_20261106_Agent_BMC_WT_R4.zip -d "$fresh"
cd "$fresh"
ln -s ~/riscv-tools/oss-cad-suite riscv-tools/oss-cad-suite
bash setup.sh
PYTHONPATH=fusiondv-cva6-integration-v110/tools python3 -m unittest test_cva6_hole_analysis test_cva6_campaign_wt
bash run.sh audit-capabilities --preflight --output reproduced.json > reproduced-summary.json
cmp reproduced.json evidence/r4/hole_inventory.json
cmp reproduced-summary.json evidence/r4/audit_capabilities.json
bash run.sh explain-hole cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_max_in_range > explained.json
bash run.sh campaign --post-r3 --provider deterministic --rounds 2 --plateau 0 --timeout 90 --out evidence/r4/wt_run --resume
python3 - <<'PY'
import json
from pathlib import Path
s = json.loads(Path("evidence/r4/wt_run/summary.json").read_text())
assert s["baseline"] == s["final"] == [1664,1621] and s["denominator"] == 2020
assert len(s["rounds"]) == 2 and all(r["gate"] == "PASS_SCOPED" for r in s["rounds"])
assert len({r["action"] for r in s["rounds"]}) == 2
print("Fresh extraction audit and resume match: 1664 observed / 1621 validated / 2020")
PY
printf '\n' >> evidence/r4/wt_run/round1wt_1/native_bins.json
if bash run.sh campaign --post-r3 --provider deterministic --rounds 2 --plateau 0 --timeout 90 --out evidence/r4/wt_run --resume > rejected.log 2>&1; then
  echo "ERROR: resume accepted a modified native file"; exit 1
fi
grep -q 'Resume evidence mismatch' rejected.log
echo "Tampered resume rejected"
echo "R4 verification complete"