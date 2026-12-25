#!/usr/bin/env python3
"""Apply each single-point mutant to a copy of the tools and record which test kills it."""
import importlib.util, json, os, re, shutil, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
HERE = Path(__file__).resolve().parent
WORK = Path(sys.argv[2]) if len(sys.argv) > 2 else HERE / "work"
BASE = R / "fusiondv-cva6-integration-v110"
TESTS = ["test_cva6_oracle", "test_cva6_gate_gaps", "test_cva6_agent_stimulus", "test_cva6_r7_integration", "test_cva6_campaign_wt"]
FILES = ("cva6_oracle.py", "cva6_campaign_wt.py")
SRC = {name: (BASE / "tools" / name).read_text() for name in FILES}


def load(name):
    spec = importlib.util.spec_from_file_location(name, HERE / f"{name}.py")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module.M


def run(mutant):
    ident, name, old, new, description = mutant[:5]
    result = WORK / f"{ident}.json"
    if result.exists():
        return json.loads(result.read_text())
    root = WORK / ident
    shutil.rmtree(root, ignore_errors=True)
    root.mkdir(parents=True)
    shutil.copytree(BASE, root / BASE.name, ignore=shutil.ignore_patterns("__pycache__", "experiments"))
    for link in ("evidence", "riscv-tools", "wt_evidence.json", "r7", "run.sh"):
        (root / link).symlink_to(R / link)
    (root / "tmp").mkdir()
    tools = root / BASE.name / "tools"
    (tools / name).write_text(SRC[name].replace(old, new, 1))
    env = {**os.environ, "PYTHONDONTWRITEBYTECODE": "1", "TMPDIR": str(root / "tmp")}
    row = dict(id=ident, file=name, description=description, killed_by=None)
    for test in TESTS:
        try:
            done = subprocess.run(["python3", "-B", "-m", "unittest", test], cwd=tools, env=env, capture_output=True,
                                  text=True, timeout=300)
        except subprocess.TimeoutExpired:
            row["killed_by"] = [test, "TIMEOUT"]
            break
        if done.returncode:
            failed = re.findall(r"^(?:FAIL|ERROR): (\S+)", done.stderr, re.M)
            row["killed_by"] = [test, failed[0] if failed else "import failure"]
            break
    result.write_text(json.dumps(row))
    shutil.rmtree(root, ignore_errors=True)
    return row


def main():
    mutants = load("mutants_review") + load("mutants_r7") + load("mutants_r7b")
    usable, skipped = [], []
    for mutant in mutants:
        (usable if SRC[mutant[1]].count(mutant[2]) >= 1 else skipped).append(mutant)
    WORK.mkdir(parents=True, exist_ok=True)
    print(len(usable), "mutants apply,", len(skipped), "no longer match", [m[0] for m in skipped], flush=True)
    with ThreadPoolExecutor(int(sys.argv[1]) if len(sys.argv) > 1 else 8) as pool:
        rows = list(pool.map(run, usable))
    survivors = [r for r in rows if not r["killed_by"]]
    summary = dict(total=len(rows), killed=len(rows) - len(survivors), survived=[(r["id"], r["description"]) for r in survivors],
                   not_applicable=[m[0] for m in skipped])
    (HERE / "result.json").write_text(json.dumps(summary, indent=1))
    print(json.dumps(summary, indent=1))


if __name__ == "__main__":
    main()
