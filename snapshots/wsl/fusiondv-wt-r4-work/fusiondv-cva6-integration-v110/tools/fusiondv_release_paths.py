import os
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TOOLS = Path(os.environ.get("FUSIONDV_TOOLS_ROOT", ROOT.parent / "riscv-tools")).resolve()
CVA6 = TOOLS / "cva6-pulp-v1.0.0"

def runtime_path(name):
    path = Path(name)
    for source, dest in (
        (Path("/home/kiman/fusiondv-cva6-integration-v110"), ROOT),
        (Path("/home/kiman/riscv-tools"), TOOLS),
    ):
        if path.is_relative_to(source):
            return dest / path.relative_to(source)
    return path

def runtime_profile(profile):
    for key in ("binary", "config", "evidence_log", "root", "python", "spike"):
        if key in profile:
            profile[key] = str(runtime_path(profile[key]))
    if "pins" in profile:
        profile["pins"] = {str(runtime_path(path)): sha for path, sha in profile["pins"].items()}
    return profile
