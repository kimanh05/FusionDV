"""Build a candidate R5 archive from the immutable R4 ZIP and verified WT work."""
import hashlib
import json
import shutil
import sys
import zipfile
from pathlib import Path

r4, work, staging, output = map(Path, sys.argv[1:])
tools = Path("fusiondv-cva6-integration-v110/tools")
overlay = {str(tools / name): work / tools / name for name in (
    "cva6_hole_analysis.py", "cva6_wt_capabilities.py", "test_cva6_hole_analysis.py",
)}
for name in ("README_R5_VI.md", "verify_r5.sh"):
    overlay[name] = staging / name

for provider in ("windows-ollama", "deterministic"):
    summary = json.loads((work / "evidence/r5" / provider / "summary.json").read_text())
    assert summary["baseline"] == [1664, 1621] and summary["denominator"] == 2020
    assert len(summary["rounds"]) == 4
    for row in summary["rounds"]:
        assert row["selected_by"] == provider and row["gate"] == "PASS_SCOPED"
assert "OK" in (work / "evidence/r5/unit_tests.log").read_text()
for path in (work / "evidence/r5").rglob("*"):
    if path.is_file() and not path.is_symlink() and path.name != "campaign.lock":
        overlay[path.relative_to(work).as_posix()] = path

with zipfile.ZipFile(r4) as source, zipfile.ZipFile(
    output, "x", zipfile.ZIP_DEFLATED, compresslevel=3
) as dest:
    manifest = {line.split("  ", 1)[1]: line.split("  ", 1)[0]
                for line in source.read("SHA256SUMS").decode().splitlines()}
    changed = set(overlay) & manifest.keys()
    assert changed == {str(tools / n) for n in (
        "cva6_hole_analysis.py", "cva6_wt_capabilities.py", "test_cva6_hole_analysis.py",
    )}
    for info in source.infolist():
        if info.filename in overlay or info.filename == "SHA256SUMS":
            continue
        with source.open(info) as data, dest.open(info, "w") as result:
            shutil.copyfileobj(data, result)
    for name, path in overlay.items():
        data = path.read_bytes()
        if name.endswith(".sh"):
            data = data.replace(b"\r\n", b"\n")
        manifest[name] = hashlib.sha256(data).hexdigest()
        dest.writestr(name, data)
    dest.writestr("SHA256SUMS", "".join(f"{digest}  {name}\n" for name, digest in sorted(manifest.items())))
