set -eu
cd /tmp/fusiondv-r2-dqbiil/release
args=(campaign --provider deterministic --rounds 7 --plateau 2 --seconds 180 --timeout 90 --out runs/plateau-r2)
bash run.sh "${args[@]}"
bash run.sh "${args[@]}" --resume
python3 - <<'PY'
import json
s=json.load(open('runs/plateau-r2/summary.json'))
print(s['stop'],s['final'],[(r['round'],r['commits'],r['gate'],r['validated_delta']) for r in s['rounds']])
PY
