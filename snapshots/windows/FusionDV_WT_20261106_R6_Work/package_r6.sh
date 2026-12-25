#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
base="$here/../FusionDV_WT_20261106_R5_Work/FusionDV_Mentor_20261106_Agent_BMC_WT_R5.zip"
name=FusionDV_Mentor_20261106_Agent_BMC_WT_R6.zip
verification="$here/${FUSIONDV_R6_VERIFY_DIR:-r6-live-verification}"
if [[ ! -s "$verification/reproducibility.log" ]]; then
    echo "R6 release blocked: live WSL replay, resume and tamper verification are required." >&2
    exit 1
fi
exec 9>"$verification/verification.lock"
flock -n 9
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
grep -q 'Both resumes verified' "$verification/reproducibility.log"
grep -q 'Tampered native evidence rejected' "$verification/reproducibility.log"
test ! -e "$here/$name"
stage=$(mktemp -d /tmp/fusiondv-r6-package-XXXXXX)
unzip -q "$base" -d "$stage/release"
cd "$stage/release"
sha256sum -c --quiet SHA256SUMS
mkdir -p evidence/r6
cp SHA256SUMS evidence/r6/R5_SHA256SUMS
cp "$here"/fusiondv-cva6-integration-v110/tools/*.py fusiondv-cva6-integration-v110/tools/
cp "$here"/wt_evidence.json "$here"/BAO_CAO_R6_VI.md .
cp -r "$here"/inputs "$verification"/r6-windows-ollama "$verification"/r6-deterministic evidence/r6/
cp "$here"/wt_evidence.json.sha256 "$here"/README_R6_VI.md .
cp "$verification"/regression.log "$verification"/reproducibility.log "$verification"/environment.log evidence/r6/
cp "$here"/verification_r6_offline.log "$here"/wsl_restore_r6.log evidence/r6/
cp "$here"/r6_replay_identity.py evidence/r6/
for log in "$here"/recovery_r6_*.log "$here"/ollama_micro_*.json; do
    if [[ -f "$log" ]]; then
        cp "$log" evidence/r6/
    fi
done
PYTHONPATH="$here" python3 - <<'PY'
import hashlib, json
from pathlib import Path
from r6_replay_identity import load_image_sha256
conditions = []
metrics = {}
outcomes = {}
for provider in ("windows-ollama", "deterministic"):
    folder = Path("evidence/r6/r6-" + provider)
    config = json.loads((folder / "campaign_config.json").read_text())
    summary = json.loads((folder / "summary.json").read_text())
    assert summary["denominator"] == 2020 and summary["baseline"] == [1664, 1621], summary
    assert len(summary["rounds"]) == 2 and all(r["selected_by"] == provider for r in summary["rounds"]), summary
    assert all(r.get("gate") == "PASS_SCOPED" and r.get("directed_replay", {}).get("native_target_hit")
               and r["agent_plan"]["target_id"] in r["validated_delta"] for r in summary["rounds"]), summary
    assert summary["final"] == [1664, 1623], summary
    assert summary["seconds"] <= config["seconds"], summary
    outcomes[provider] = {}
    for row in summary["rounds"]:
        directory = folder / f"round1wt_{row['round']}"
        assert json.loads((directory / "feedback.json").read_text()) == row
        for name, pin in row["evidence_sha256"].items():
            artifact = (directory / name).resolve()
            assert artifact.is_relative_to(directory.resolve()), name
            assert hashlib.sha256(artifact.read_bytes()).hexdigest() == pin, name
        trace = json.loads((directory / "normalized.json").read_text())
        assert trace["rtl"] == trace["spike"] and len(trace["rtl"]) == 17
        assert row["first_tohost"] == [1, 1], row
        target = row["agent_plan"]["target_id"]
        assert row["observed_delta"] == [] and row["validated_delta"] == [target], row
        outcomes[provider][target] = [load_image_sha256(directory / "generator/generated/program.elf"),
                                      row["native_sha256"]]
    conditions.append(([config[k] for k in ("seconds", "rounds", "timeout", "llm_timeout", "max_cycles")],
                       summary["scope"], summary["checkpoint_sha256"]))
    metrics[provider] = dict(seconds=summary["seconds"], baseline=summary["baseline"], final=summary["final"],
                             observed_gain=summary["observed_delta_total"],
                             validated_gain=summary["validated_delta_total"],
                             dut_cycles=summary["reported_dut_cycles"], **summary["performance"])
    for filename, pin in config["source_sha256"].items():
        assert hashlib.sha256((Path("fusiondv-cva6-integration-v110/tools") / filename).read_bytes()).hexdigest() == pin, filename
    assert hashlib.sha256(Path("wt_evidence.json").read_bytes()).hexdigest() == config["wt_evidence_sha256"]
assert conditions[0] == conditions[1], conditions
assert outcomes["windows-ollama"] == outcomes["deterministic"], outcomes
Path("evidence/r6/comparison.json").write_text(json.dumps(dict(
    scope=conditions[0][1], checkpoint=conditions[0][2], metrics=metrics,
    environment="environment.log", order=["deterministic", "windows-ollama"],
    limitations="Single sequential pair. Qwen includes provider startup and inference."
), indent=2) + "\n")
PY
find . -type f ! -path './SHA256SUMS' -print0 | LC_ALL=C sort -z | xargs -0 sha256sum > SHA256SUMS
if command -v zip >/dev/null; then
    zip -q -r -y "$stage/$name" .
else
    python3 - "$stage/$name" <<'PY'
import sys
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

with ZipFile(sys.argv[1], "x", compression=ZIP_DEFLATED, compresslevel=6) as archive:
    for path in sorted(Path(".").rglob("*")):
        if path.is_symlink():
            raise ValueError(f"Installing zip is required to preserve symlink: {path}")
        if path.is_file():
            archive.write(path, arcname=path.as_posix())
PY
fi
unzip -tq "$stage/$name"
unzip -q "$stage/$name" -d "$stage/verify"
(
    cd "$stage/verify"
    sha256sum -c --quiet SHA256SUMS
    sha256sum -c wt_evidence.json.sha256
    bash setup.sh
    (
        cd fusiondv-cva6-integration-v110/tools
        python3 -m unittest -q test_cva6_agent test_cva6_compact_v116 test_cva6_hole_analysis test_cva6_wt_evidence
    )
    mkdir runs
    bash run.sh campaign --post-r3 --rounds 2 --plateau 0 --timeout 90 --llm-timeout 240 \
        --seconds 900 --wt-evidence wt_evidence.json --provider deterministic --out runs/package-check
    bash run.sh campaign --post-r3 --rounds 2 --plateau 0 --timeout 90 --llm-timeout 240 \
        --seconds 900 --wt-evidence wt_evidence.json --provider deterministic --out runs/package-check --resume
    PYTHONPATH=evidence/r6 python3 - <<'PY'
import json
from pathlib import Path
from r6_replay_identity import load_image_sha256

def outcomes(path):
    path = Path(path)
    report = json.loads(path.read_text())
    return (report["denominator"], report["baseline"], report["final"],
            [[load_image_sha256(path.parent / f"round1wt_{row['round']}/generator/generated/program.elf"),
              *[row.get(key) for key in ("gate", "native_sha256", "observed_delta", "validated_delta",
                                        "commits", "first_tohost", "directed_replay")]]
             for row in report["rounds"]])

assert outcomes("runs/package-check/summary.json") == outcomes("evidence/r6/r6-deterministic/summary.json")
print("Fresh package deterministic replay matches the recorded load image and native coverage.")
PY
)
cp --no-clobber "$stage/$name" "$here/$name"
(cd "$here"; sha256sum "$name" > "$name.sha256"; sha256sum -c "$name.sha256")

