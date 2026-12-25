"""Build a FusionDV R3 archive from a verified R2 base and checked R3 evidence."""
import copy
import hashlib
import json
import shutil
import sys
import zipfile
from pathlib import Path

TOOLS = Path("fusiondv-cva6-integration-v110/tools")
CVA6 = Path("riscv-tools/cva6-pulp-v1.0.0")
DRV = Path("riscv-tools/DRVFuzz-cva6-rv64imafdc")
DRV_ROOT = DRV / "DRVFuzz"
NAME = "FusionDV_Mentor_20261106_Agent_BMC_WT_R3.zip"
TOOL_FILES = (
    "cva6_audit_wt_r3.py", "cva6_campaign_wt.py", "cva6_execution_runner_v114.py",
    "cva6_fp_cast_formal.py", "cva6_generators_v116.py", "cva6_pmp_formal.py",
    "cva6_state_proxy_v120.py", "cva6_wt_capabilities.py",
    "scenario_wt_r3.py", "test_cva6_wt_r2.py", "test_cva6_wt_r3.py",
)
RUNS = ("auto-r3", "auto-final", "fp-cast-final", "tor-lr-r3", "data-fp-smoke")


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def check_run(root):
    summary = json.loads((root / "summary.json").read_text())
    if summary["denominator"] != 2020 or not summary.get("final"):
        raise ValueError(f"Incomplete WT run: {root}")
    for row in summary["rounds"]:
        folder = root / f"round1wt_{row['round']}"
        if json.loads((folder / "feedback.json").read_text()) != row:
            raise ValueError(f"Feedback differs from campaign summary: {folder}")
        for item, expected in row["evidence_sha256"].items():
            path = folder / item
            if path.is_symlink() or not path.resolve().is_relative_to(folder) or digest(path) != expected:
                raise ValueError(f"Run evidence failed hash verification: {path}")
    return summary


def add_tree(overlay, root, dest):
    overlay.update({str(dest / path.relative_to(root)): path for path in root.rglob("*")
                    if path.is_file() and not path.is_symlink()
                    and not {".git", "__pycache__", "target"} & set(path.relative_to(root).parts)})


def main(base, stage, out):
    out.mkdir(parents=True, exist_ok=True)
    r2_hash = base.with_suffix(".zip.sha256").read_text().split()[0]
    if digest(base) != r2_hash:
        raise ValueError("R2 archive checksum differs")
    overlay = {str(TOOLS / name): stage / TOOLS / name for name in TOOL_FILES}
    paths = ("README.md", "BAO_CAO_BAN_GIAO_VI.md", "setup.sh", "package_r3.py", "verify_r3.sh",
             "fusiondv-cva6-integration-v110/configs/cva6_runner_profiles_wt_fp_r3.json")
    rtl = ("vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv",
           "vendor/openhwgroup/cvfpu/src/fpnew_classifier.sv",
           "vendor/openhwgroup/cvfpu/src/fpnew_pkg.sv",
           "vendor/openhwgroup/cvfpu/src/fpnew_rounding.sv",
           "vendor/pulp-platform/common_cells/include/common_cells/registers.svh")
    paths += tuple(str(CVA6 / name) for name in rtl)
    paths += tuple(str(DRV_ROOT / name) for name in
                   ("src/riscv_impls_vec.rs", "target/release/DRVFuzz-wt-fp", "configs/rv64_fusiondv_wt_fp.toml"))
    overlay.update({path: stage / path for path in paths})
    for root in (DRV / "riscv-instruction-crates", Path("evidence/r3_seed"), Path("evidence/r3_audit_inputs"), Path("evidence/r3_audit_reports")):
        add_tree(overlay, stage / root, root)
    for name in RUNS:
        run = stage / "runs" / name
        check_run(run)
        add_tree(overlay, run, Path("evidence/r3") / name)
    for name in ("audit-portable", "build-drv", "held-out", "fp-cast-selfcheck-negative"):
        archive_name = "audit-final" if name == "audit-portable" else name
        add_tree(overlay, stage / "runs" / name, Path("evidence/r3") / archive_name)
    for name in ("regression-final.log", "tor-lr-comparison.json", "auto-final-resume.log", "auto-final-tamper.log"):
        overlay[f"evidence/r3/{name}"] = stage / "runs" / name
    final = out / NAME
    if final.exists():
        raise FileExistsError(final)
    partial = final.with_suffix(".partial")
    manifest = {}
    with zipfile.ZipFile(base) as original, zipfile.ZipFile(partial, "x", zipfile.ZIP_DEFLATED,
                                                          compresslevel=1) as target:
        original_manifest = {name: expected for expected, name in
                             (line.split(maxsplit=1) for line in original.read("SHA256SUMS").decode().splitlines())}
        if original_manifest.keys() != set(original.namelist()) - {"SHA256SUMS"}:
            raise ValueError("R2 archive membership differs")
        for name, expected in original_manifest.items():
            with original.open(name) as stream:
                if hashlib.file_digest(stream, "sha256").hexdigest() != expected:
                    raise ValueError(f"R2 member SHA differs: {name}")
            if name in overlay:
                continue
            with original.open(name) as stream, target.open(copy.copy(original.getinfo(name)), "w",
                                                            force_zip64=True) as entry:
                shutil.copyfileobj(stream, entry)
            manifest[name] = expected
        for name, path in sorted(overlay.items()):
            target.write(path, name)
            manifest[name] = digest(path)
        target.writestr("SHA256SUMS", "".join(f"{sha}  {name}\n" for name, sha in sorted(manifest.items())))
    with zipfile.ZipFile(partial) as check:
        if check.testzip():
            raise ValueError("R3 archive CRC check failed")
    partial.rename(final)
    final.with_suffix(".zip.sha256").write_text(f"{digest(final)}  {NAME}\n")
    print(final)


if __name__ == "__main__":
    main(*(Path(arg).resolve() for arg in sys.argv[1:]))
