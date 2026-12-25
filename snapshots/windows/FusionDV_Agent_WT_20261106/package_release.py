#!/usr/bin/env python3
"""Build an additive release from a checked base ZIP and an explicit overlay."""
import copy
import hashlib
import json
import shutil
import sys
import zipfile
from pathlib import Path

BASE_NAME = "FusionDV_Mentor_20261106_Campaign_WT.zip"
NAME = "FusionDV_Mentor_20261106_Agent_BMC_WT.zip"
TOOLS = "fusiondv-cva6-integration-v110/tools"


def file_hash(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def main(base, stage, output):
    source = Path(__file__).resolve().parent
    expected = base.with_name(BASE_NAME + ".sha256").read_text().split()[0]
    if file_hash(base) != expected:
        raise ValueError("Base ZIP SHA mismatch")
    files = {
        **{f"{TOOLS}/{name}.py": stage / TOOLS / f"{name}.py" for name in (
            "cva6_campaign_wt", "cva6_agent", "cva6_state_proxy_v120", "cva6_qwen_compact_v116",
            "test_cva6_campaign_wt", "test_cva6_agent")},
        **{name: source / name for name in ("README.md", "setup.sh", "run.sh",
                                             "export_cva6_source.sh", "package_release.py")},
        "BAO_CAO_BAN_GIAO_VI.md": source / "BAO_CAO_BAN_GIAO_VI.md",
        "evidence/WT_BUG_LEDGER_VI.md": source.parent /
        "FusionDV_Work_20261105/reaudit/followup_wt/BAO_CAO_TIEP_TUC_WT_VI.md",
        **{f"evidence/reaudit/{name}": source.parent / "FusionDV_Work_20261105/reaudit" / name
           for name in ("evidence_wsl.tar.gz", "replay_summary.json")},
        "source/cva6-pulp-v1.0.0-source.tar.gz": stage / "cva6-pulp-v1.0.0-source.tar.gz",
        "evidence/agent-unit-tests.log": stage / "evidence/agent-unit-tests.log",
    }
    for name in ("agent-release-wt", "agent-release-even", "agent-final-beq", "agent-release-data"):
        evidence = stage / "evidence" / name
        summary = json.loads((evidence / "summary.json").read_text())
        if len(summary["rounds"]) != (2 if name == "agent-release-wt" else 1):
            raise ValueError(f"Missing verified rounds in {name}")
        if name in ("agent-release-even", "agent-final-beq") and not summary["rounds"][0]["state_replay"]["native_target_hit"]:
            raise ValueError(f"Missing native BMC target in {name}")
        if name != "agent-release-data" and any(row["gate"] != "PASS_SCOPED" for row in summary["rounds"]):
            raise ValueError(f"Gate did not pass in {name}")
        for item in ("summary.json", "campaign_config.json"):
            files[f"evidence/{name}/{item}"] = evidence / item
        for row in summary["rounds"]:
            run = evidence / f"round1wt_{row['round']}"
            files[f"evidence/{name}/{run.name}/feedback.json"] = run / "feedback.json"
            for item, digest in row["evidence_sha256"].items():
                path = run / item
                if not path.resolve().is_relative_to(run) or file_hash(path) != digest:
                    raise ValueError(f"Evidence SHA mismatch in {path}")
                files[f"evidence/{name}/{run.name}/{item}"] = path
    final = output / NAME
    if final.exists():
        raise FileExistsError(final)
    partial = final.with_suffix(".partial")
    with zipfile.ZipFile(base) as old, zipfile.ZipFile(partial, "w", zipfile.ZIP_DEFLATED, compresslevel=1) as new:
        manifest = {}
        old_manifest = {name: digest for digest, name in
                        (line.split(maxsplit=1) for line in old.read("SHA256SUMS").decode().splitlines())}
        if set(old_manifest) != set(old.namelist()) - {"SHA256SUMS"}:
            raise ValueError("Base ZIP membership differs from manifest")
        for name, expected_digest in old_manifest.items():
            if name in files:
                continue
            with old.open(name) as stream:
                actual = hashlib.file_digest(stream, "sha256").hexdigest()
            if actual != expected_digest:
                raise ValueError(f"Base member SHA mismatch: {name}")
            info = copy.copy(old.getinfo(name))
            with old.open(name) as stream, new.open(info, "w", force_zip64=True) as target:
                shutil.copyfileobj(stream, target)
            manifest[name] = actual
        for name, path in files.items():
            new.write(path, name)
            manifest[name] = file_hash(path)
        new.writestr("SHA256SUMS", "".join(f"{value}  {key}\n" for key, value in sorted(manifest.items())))
    with zipfile.ZipFile(partial) as check:
        if check.testzip() is not None:
            raise ValueError("ZIP failed CRC check")
    partial.replace(final)
    final.with_suffix(".zip.sha256").write_text(f"{file_hash(final)}  {NAME}\n")
    print(final)


if __name__ == "__main__":
    main(*(Path(arg).resolve() for arg in sys.argv[1:]))
