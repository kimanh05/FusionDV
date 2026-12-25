
import fcntl, json, os, subprocess, sys, time
from pathlib import Path

R = Path.home() / "fusiondv-cva6-integration-v110"
ROOT = R / "experiments/benchmark_v121/e0_official_v125"
ROOT.mkdir(parents=True, exist_ok=True)
STATE = ROOT / "queue_state.json"
lock = (ROOT / "queue.lock").open("w")
fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)

def save(**kw):
    x = dict(updated_unix=time.time(), **kw)
    tmp = STATE.with_suffix(".tmp")
    tmp.write_text(json.dumps(x, indent=2))
    tmp.replace(STATE)

def running(pid, expected):
    try:
        cmd = Path(f"/proc/{pid}/cmdline").read_bytes()
        return expected.encode() in cmd.replace(b"\0", b" ")
    except (FileNotFoundError, ProcessLookupError):
        return False

def current_rows(out):
    f = out / "results.json"
    return json.loads(f.read_text())["rows"] if f.exists() else []

def gain_last_50(rows):
    before = set(b for r in rows[:-50] for b in r.get("hit_bins", []))
    recent = set(b for r in rows[-50:] for b in r.get("hit_bins", []))
    return len(recent - before)

names = ["general", "memory", "control", "csr"]
seeds = [2601260, 2602260, 2603260, 2604260]
reports = {}

try:
    while running(81134, "cva6_benchmark_v121.py") or \
          running(82294, "queue_fusion_e5_v122.py"):
        save(status="WAITING_E1_E5")
        time.sleep(30)

    # Allow prior campaign processes to finish cleanup.
    time.sleep(60)

    for name, seed in zip(names, seeds):
        out = ROOT / name
        out.mkdir(exist_ok=True)
        env = os.environ.copy()
        env["FUSION_E0_PROFILE"] = f"configs/e0_official_v125/{name}.json"
        env["FUSION_E0_SEED_START"] = str(seed)
        log = out / "run.log"

        try:
            for tests, seconds in [(2, 900), (100, 7200),
                                   (500, 14400), (1000, 14400)]:
                rows = current_rows(out)
                if tests > 100 and len(rows) >= 50:
                    if gain_last_50(rows) < 2:
                        reports[name] = "PLATEAU"
                        break

                if tests > 100 and len(rows) < 50:
                    break

                save(status="RUNNING", profile=name,
                     target_tests=tests, reports=reports)

                cmd = [
                    sys.executable, str(R / "tools/cva6_e0_v125.py"),
                    "--out", str(out),
                    "--tests", str(tests),
                    "--seconds", str(seconds)
                ]
                with log.open("a") as f:
                    result = subprocess.run(
                        cmd, cwd=R, env=env,
                        stdout=f, stderr=subprocess.STDOUT
                    )

                rows = current_rows(out)
                if result.returncode:
                    raise RuntimeError(f"Runner exit code {result.returncode}")
                if not rows or any(r.get("error") for r in rows):
                    raise RuntimeError("E0 testcase failure; see run.log")
                if tests == 2 and len(rows) != 2:
                    raise RuntimeError("Preflight did not complete two tests")

                reports[name] = dict(
                    completed=len(rows),
                    hit_bins=len(set(
                        b for r in rows for b in r.get("hit_bins", [])
                    )),
                    status="OK"
                )
                if len(rows) < tests:
                    reports[name]["status"] = "TIME_BUDGET_REACHED"
                    break

        except Exception as e:
            reports[name] = dict(status="FAILED", error=str(e))
        save(status="PROFILE_FINISHED", profile=name, reports=reports)

    # Union of all official E0 profiles; do not add hit counts.
    all_hits = set()
    for name in names:
        for row in current_rows(ROOT / name):
            if row.get("dut_completed"):
                all_hits.update(row.get("hit_bins", []))

    import importlib.util
    spec = importlib.util.spec_from_file_location(
        "e0v125", str(R / "tools/cva6_e0_v125.py")
    )
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    base_bins = module.bridge().read_covergroups(module.BASE)
    base_hits = {k for k, v in base_bins.items() if v > 0}

    summary = dict(
        profiles=reports,
        e0_only_hit=len(all_hits),
        common_baseline_hit=len(base_hits),
        common_baseline_union=len(base_hits | all_hits),
        new_over_common_baseline=len(all_hits - base_hits),
        total_bins=len(base_bins),
        architectural_equivalence="NOT_CHECKED"
    )
    (ROOT / "summary.json").write_text(json.dumps(summary, indent=2))
    save(status="FINISHED", summary=summary)

except BaseException as e:
    save(status="ERROR", error=repr(e), reports=reports)
    raise
