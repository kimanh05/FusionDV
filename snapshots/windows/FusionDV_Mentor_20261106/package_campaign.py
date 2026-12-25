#!/usr/bin/env python3
"""Build the mentor ZIP from the verified previous manifest plus explicit WT additions."""
import argparse
import hashlib
import json
import shutil
import stat
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
INTEGRATION = Path("fusiondv-cva6-integration-v110")
WT_RUNTIME = Path("riscv-tools/cva6-pulp-v1.0.0/work-ver-wt")
HTML = "CVA6_Functional_Coverage_Detailed_Cross_Report_20261105_WT.html"
NAME = "FusionDV_Mentor_20261106_Campaign_WT.zip"


def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def insert(archive, name, path):
    info = zipfile.ZipInfo(str(name), (2026, 11, 5, 0, 0, 0))
    info.create_system = 3
    info.external_attr = (stat.S_IFREG | (path.stat().st_mode & 0o777)) << 16
    info.compress_type = zipfile.ZIP_DEFLATED
    with archive.open(info, "w", force_zip64=True) as target, path.open("rb") as source:
        shutil.copyfileobj(source, target)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("stage", type=Path, help="isolated unpacked prior release plus WT files")
    cli.add_argument("--out", type=Path, default=HERE)
    args = cli.parse_args()
    stage, output = args.stage.resolve(), args.out.resolve()
    output.mkdir(parents=True, exist_ok=True)
    files = {}
    def add(name, path, expected=None):
        name = Path(name)
        if name.is_absolute() or ".." in name.parts or name in files:
            raise ValueError(f"Invalid or duplicate archive path {name}")
        if path.is_symlink() or not path.is_file():
            raise ValueError(f"Expected regular file {path}")
        actual = digest(path)
        if expected is not None and actual != expected:
            raise ValueError(f"SHA256 mismatch {path}")
        files[name] = (path, actual)

    # Exact historical allowlist. Files outside the previous manifest are never
    # inherited, including WSL caches, private config and old runtime directories.
    for line in (stage / "SHA256SUMS").read_text().splitlines():
        expected, name = line.split(maxsplit=1)
        path = Path(name)
        if path == Path("README.md"):
            add("LEGACY_README.md", stage / path, expected)
        else:
            add(path, stage / path, expected)
    for name in ("cva6_campaign_wt.py", "test_cva6_campaign_wt.py"):
        add(INTEGRATION / "tools" / name, stage / INTEGRATION / "tools" / name)
    for name in ("observed.dat", "validated.dat", "frozen_policy.tsv"):
        path = Path("evidence/wt_stage_f") / name
        add(path, stage / path)
    for name in ("Variane_native_signature", "spike", "ariane_tb_native_signature.cpp", "pins.json"):
        add(WT_RUNTIME / name, stage / WT_RUNTIME / name)
    for name in ("QUICKSTART_CAMPAIGN.md", "CAMPAIGN_RELEASE.md", HTML):
        add("README.md" if name == "QUICKSTART_CAMPAIGN.md" else name, HERE / name)
    live = Path("evidence/live-wt-verified")
    summary = json.loads((stage / live / "summary.json").read_text())
    if len(summary["rounds"]) != 2 or any(r["status"] != "MEASURED" for r in summary["rounds"]):
        raise ValueError("Expected two measured live rounds before publishing")
    add(live / "summary.json", stage / live / "summary.json")
    for row in summary["rounds"]:
        run = live / f"round1wt_{row['round']}"
        add(run / "feedback.json", stage / run / "feedback.json")
        for name, expected in row["evidence_sha256"].items():
            add(run / name, stage / run / name, expected)
    add("evidence/campaign-unit-tests.log", stage / "evidence/campaign-unit-tests.log")
    manifest = "".join(f"{files[name][1]}  {name.as_posix()}\n" for name in sorted(files))
    final = output / NAME
    partial = final.with_suffix(".zip.partial")
    with zipfile.ZipFile(partial, "w", compresslevel=1) as archive:
        for name in sorted(files):
            insert(archive, name.as_posix(), files[name][0])
        archive.writestr("SHA256SUMS", manifest)
    with zipfile.ZipFile(partial) as archive:
        if archive.testzip() is not None:
            raise ValueError("ZIP CRC check failed")
    partial.replace(final)
    final.with_suffix(".zip.sha256").write_text(f"{digest(final)}  {NAME}\n")
    print(final)


if __name__ == "__main__":
    main()

