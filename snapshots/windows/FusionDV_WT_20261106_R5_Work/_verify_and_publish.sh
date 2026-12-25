#!/usr/bin/env bash
set -euo pipefail
workspace="$PWD/FusionDV_WT_20261106_R5_Work"
r4="$PWD/FusionDV_WT_20261106_R4"
work=/tmp/fusiondv-r5-work-uka5m6
zip_name=FusionDV_Mentor_20261106_Agent_BMC_WT_R5.zip
scratch=$(mktemp -d /tmp/fusiondv-r5-release-XXXXXX)
cd "$r4"
sha256sum -c FusionDV_Mentor_20261106_Agent_BMC_WT_R4.zip.sha256
cd "$work"
python3 - "$workspace" <<'PY'
import json, shutil, sys, time
from pathlib import Path

workspace = Path(sys.argv[1])
root = Path("evidence/r5")
providers = ("windows-ollama", "deterministic")
for _ in range(120):
    summaries = {}
    for provider in providers:
        path = root / provider / "summary.json"
        if path.is_file():
            try:
                summaries[provider] = json.loads(path.read_text())
            except json.JSONDecodeError:
                pass
    if all("final" in summaries.get(provider, {}) for provider in providers):
        break
    time.sleep(5)
else:
    raise SystemExit("Timed out waiting for both final campaign summaries")

lines = [
    "# Kết quả WT R5", "",
    "Hai nhánh chạy từ 1.664 observed / 1.621 validated / 2.020 applicable. "
    "Qwen chạy qua Ollama Windows. Claude chỉ chạy mock.", "",
    "| Nhánh | Vòng | Backend | Gate | Δ observed | Δ validated | Giây | Token vào/ra |",
    "|---|---:|---|---|---:|---:|---:|---|",
]
totals = []
for provider, summary in summaries.items():
    assert len(summary["rounds"]) == 4
    folder = root / provider
    dest = workspace / folder
    dest.mkdir(parents=True, exist_ok=True)
    for name in ("summary.json", "campaign_config.json"):
        shutil.copyfile(folder / name, dest / name)
    for row in summary["rounds"]:
        index = row["round"]
        rd = folder / f"round1wt_{index}"
        ctx = json.loads((rd / "selector_context.json").read_text())
        assert len(ctx["candidates"]) >= 2 and len(ctx["recent_outcomes"]) == index - 1
        assert row["selected_by"] == provider and row["gate"] == "PASS_SCOPED"
        accepted = [m for f in rd.glob("decision_[0-9]*_metrics.json")
                    if "_bridge_" not in f.name
                    and (m := json.loads(f.read_text()))["status"] == "ACCEPTED"]
        assert len(accepted) == 1
        use = accepted[0].get("usage", {})
        if provider == "windows-ollama":
            assert use.get("input_tokens", 0) > 0 and use.get("output_tokens", 0) > 0
        tokens = f'{use.get("input_tokens", "-")}/{use.get("output_tokens", "-")}'
        lines.append(f'| {provider} | {index} | {row["action"]} | {row["gate"]} | '
                     f'{len(row["observed_delta"])} | {len(row["validated_delta"])} | '
                     f'{row["seconds"]} | {tokens} |')
        target = workspace / rd
        target.mkdir(parents=True, exist_ok=True)
        for path in [*rd.glob("decision*"), rd / "selector_context.json", rd / "feedback.json"]:
            if path.is_file():
                shutil.copyfile(path, target / path.name)
    totals.append(f'- {provider} kết thúc tại {summary["final"][0]} observed / '
                  f'{summary["final"][1]} validated / {summary["denominator"]} applicable.')
    for row in summary["rounds"]:
        if row["validated_delta"]:
            totals.append(f'  - Vòng {row["round"]} nhận credit cho ' +
                          ", ".join(f"`{b}`" for b in row["validated_delta"]) + ".")
lines.extend(["", *totals, "",
              "So sánh là hai lần chạy từ cùng checkpoint với cùng ngân sách. "
              "Một lần chạy mỗi nhánh chỉ cho thấy kết quả trên kịch bản này."])
report = "\n".join(lines) + "\n"
(root / "KET_QUA_WT_R5_VI.md").write_text(report)
(workspace / root / "KET_QUA_WT_R5_VI.md").write_text(report)
print(report)
PY
python3 "$workspace/_build_r5.py" "$r4/FusionDV_Mentor_20261106_Agent_BMC_WT_R4.zip" "$work" "$workspace" "$scratch/$zip_name"
mkdir "$scratch/fresh"
unzip -q "$scratch/$zip_name" -d "$scratch/fresh"
ln -s ~/riscv-tools/oss-cad-suite "$scratch/fresh/riscv-tools/oss-cad-suite"
cd "$scratch/fresh"
bash verify_r5.sh 2>&1 | tee "$workspace/VERIFY_R5.log"
cd "$scratch"
sha256sum "$zip_name" | tee "$workspace/$zip_name.sha256"
cp --no-clobber "$zip_name" "$workspace/$zip_name"
cd "$workspace"
sha256sum -c "$zip_name.sha256"
