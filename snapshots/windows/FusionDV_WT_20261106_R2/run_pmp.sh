set -eu
d=/tmp/fusiondv-r2-dqbiil/release
t="$d/fusiondv-cva6-integration-v110/tools"
for name in cva6_pmp_formal.py cva6_state_proxy_v120.py; do
  sed 's/\r$//' "FusionDV_WT_20261106_R2/$name" > "$t/$name"
done
cd "$d"
for bin in R_allow_load W_allow_store; do
  bash run.sh smoke --provider deterministic --goal STATE --state-target "cg_pmp.cp_pmp_permission_scenario.$bin" --timeout 90 --out "runs/pmp-$bin${1:-}" || true
  python3 -c 'import json,sys; r=json.load(open(sys.argv[1]))["rounds"][0]; print({k:v for k,v in r.items() if k not in ("evidence_sha256","deviation")})' "runs/pmp-$bin${1:-}/summary.json"
done
