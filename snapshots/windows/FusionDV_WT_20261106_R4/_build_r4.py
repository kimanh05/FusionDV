import hashlib
import shutil
import sys
import zipfile
from pathlib import Path


workspace, runtime = map(Path, sys.argv[1:])
original = next((workspace.parent / "FusionDV_WT_20261106_R3").glob("*.zip"))
archive = workspace / "FusionDV_Mentor_20261106_Agent_BMC_WT_R4.zip"
temporary = archive.with_suffix(".partial")
tools = "fusiondv-cva6-integration-v110/tools"
overlays = {"README.md": workspace / "README.md"}
for name in ("cva6_campaign_wt.py", "cva6_hole_analysis.py", "test_cva6_hole_analysis.py"):
    overlays[f"{tools}/{name}"] = workspace / tools / name
for name in ("hole_inventory.json", "audit_capabilities.json", "unit_tests.log"):
    overlays[f"evidence/r4/{name}"] = workspace / "evidence/r4" / name
run = runtime / "runs/r4-verified"
for path in run.rglob("*"):
    if path.is_file() and not path.is_symlink() and path.name != "campaign.lock":
        overlays[f"evidence/r4/wt_run/{path.relative_to(run)}"] = path

with zipfile.ZipFile(original) as source, zipfile.ZipFile(
    temporary, "w", zipfile.ZIP_DEFLATED, compresslevel=3
) as dest:
    manifest = {line.split("  ", 1)[1]: line.split("  ", 1)[0]
                for line in source.read("SHA256SUMS").decode().splitlines()}
    for info in source.infolist():
        if info.filename in overlays or info.filename == "SHA256SUMS":
            continue
        with source.open(info) as data, dest.open(info, "w") as result:
            shutil.copyfileobj(data, result)
    for name, path in overlays.items():
        manifest[name] = hashlib.sha256(path.read_bytes()).hexdigest()
        dest.write(path, name)
    dest.writestr("SHA256SUMS", "".join(f"{digest}  {name}\n" for name, digest in sorted(manifest.items())))
temporary.replace(archive)
with archive.open("rb") as stream:
    digest = hashlib.file_digest(stream, "sha256").hexdigest()
archive.with_suffix(".zip.sha256").write_text(f"{digest}  {archive.name}\n")
