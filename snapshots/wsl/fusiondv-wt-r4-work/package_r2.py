#!/usr/bin/env python3
"""Assemble R2 from the immutable release and verified new run evidence."""
import copy
import hashlib
import json
import shutil
import sys
import zipfile
from pathlib import Path

NAME = "FusionDV_Mentor_20261106_Agent_BMC_WT_R2.zip"
TOOLS = Path("fusiondv-cva6-integration-v110/tools")
CVA6 = Path("riscv-tools/cva6-pulp-v1.0.0")
SOURCES = (
    "cva6_campaign_wt.py", "cva6_agent.py", "cva6_state_proxy_v120.py",
    "cva6_pmp_formal.py", "test_cva6_wt_r2.py", "scenario_wt_r2.py",
)
PMP_RTL = (
    "core/pmp/src/pmp.sv", "core/pmp/src/pmp_entry.sv",
    "vendor/pulp-platform/common_cells/src/lzc.sv",
    "vendor/pulp-platform/common_cells/src/cf_math_pkg.sv",
)
RUNS = (
    "auto-baseline", "auto-r2", "pmp-R_allow_load-r2", "pmp-W_allow_store-r2",
    "beq-r2", "jalr-r2", "data-r2", "sequence-r2", "wall-r2", "plateau-r2",
)


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def run_evidence(root, name):
    directory = root / "runs" / name
    summary = json.loads((directory / "summary.json").read_text())
    if summary["baseline"] != [1664, 1612] or summary["denominator"] != 2020:
        raise ValueError(f"Unexpected WT checkpoint in {name}")
    if not summary["rounds"]:
        raise ValueError(f"No rounds in {name}")
    yield from ((directory / item, item) for item in ("campaign_config.json", "summary.json"))
    for row in summary["rounds"]:
        run = directory / f"round1wt_{row['round']}"
        if json.loads((run / "feedback.json").read_text()) != row:
            raise ValueError(f"Summary and feedback differ in {run}")
        yield run / "feedback.json", f"{run.name}/feedback.json"
        for item, expected in row["evidence_sha256"].items():
            path = run / item
            if path.is_symlink() or not path.resolve().is_relative_to(run) or digest(path) != expected:
                raise ValueError(f"Invalid evidence in {path}")
            yield path, f"{run.name}/{item}"
    for item in ("campaign.exit", "resume.exit"):
        if (directory / item).is_file():
            yield directory / item, item


def main(base, base_sha, stage, output):
    if digest(base) != base_sha.read_text().split()[0]:
        raise ValueError("Original release SHA mismatch")
    source = Path(__file__).resolve().parent
    overlay = {str(TOOLS / name): stage / TOOLS / name for name in SOURCES}
    overlay.update({str(CVA6 / name): stage / CVA6 / name for name in PMP_RTL})
    overlay.update({name: source / name for name in ("README.md", "setup.sh", "package_r2.py")})
    overlay["BAO_CAO_BAN_GIAO_VI.md"] = stage / "runs/BAO_CAO_BAN_GIAO_VI.md"
    for name in ("r2-tests.log", "resume-tamper.log", "gate-triage.log"):
        overlay[f"evidence/r2/{name}"] = stage / "runs" / name
    for name in RUNS:
        overlay.update({f"evidence/r2/{name}/{item}": path for path, item in run_evidence(stage, name)})

    scenario = stage / "runs/escalation-scenario"
    if not json.loads((scenario / "scenario.json").read_text())["changed"]:
        raise ValueError("Missing demonstrated scenario choice change")
    overlay.update({f"evidence/r2/escalation-scenario/{path.relative_to(scenario)}": path
                    for path in scenario.rglob("*") if path.is_file() and not path.is_symlink()})

    final = output / NAME
    if final.exists():
        raise FileExistsError(final)
    partial = final.with_suffix(".partial")
    manifest = {}
    with zipfile.ZipFile(base) as original, zipfile.ZipFile(partial, "w", zipfile.ZIP_DEFLATED,
                                                          compresslevel=1) as target:
        original_manifest = {name: expected for expected, name in
                             (line.split(maxsplit=1) for line in original.read("SHA256SUMS").decode().splitlines())}
        if original_manifest.keys() != set(original.namelist()) - {"SHA256SUMS"}:
            raise ValueError("Original ZIP membership differs from SHA256SUMS")
        for name, expected in original_manifest.items():
            with original.open(name) as stream:
                actual = hashlib.file_digest(stream, "sha256").hexdigest()
            if actual != expected:
                raise ValueError(f"Original member SHA mismatch: {name}")
            if name in overlay:
                continue
            info = copy.copy(original.getinfo(name))
            with original.open(name) as stream, target.open(info, "w", force_zip64=True) as entry:
                shutil.copyfileobj(stream, entry)
            manifest[name] = actual
        for name, path in overlay.items():
            target.write(path, name)
            manifest[name] = digest(path)
        target.writestr("SHA256SUMS", "".join(f"{sha}  {name}\n" for name, sha in sorted(manifest.items())))

    with zipfile.ZipFile(partial) as check:
        if check.testzip() is not None:
            raise ValueError("R2 ZIP failed CRC verification")
    partial.rename(final)
    final.with_suffix(".zip.sha256").write_text(f"{digest(final)}  {NAME}\n")
    print(final)


if __name__ == "__main__":
    main(*(Path(arg).resolve() for arg in sys.argv[1:]))
