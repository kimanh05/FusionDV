#!/usr/bin/env python3
"""Run two DUT binaries over every recorded ELF and compare coverage and RVFI byte for byte."""
import argparse, hashlib, json, re, shutil, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def corpus():
    seen = {}
    for rec in sorted(R.glob("evidence/**/replay_inputs.json")):
        data = json.loads(rec.read_text())
        tohost = next((a.split("=", 1)[1] for a in data["dut"] if a.startswith("+tohost_addr=")), None)
        cycles = next((a.split("=", 1)[1] for a in data["dut"] if a.startswith("--max-cycles=")), "30000")
        round_dir = rec.parent
        elfs = list(round_dir.glob("generator/generated/program.elf")) + list(round_dir.glob("conventional.elf"))
        if not elfs:
            elfs = list(round_dir.glob("generator/**/*.elf"))
        if not elfs or not tohost:
            continue
        digest = sha(elfs[0])
        seen.setdefault(digest, dict(elf=elfs[0], tohost=tohost, cycles=cycles, origin=str(round_dir.relative_to(R))))
    return list(seen.items())


def run(binary, elf, tohost, cycles, out, extra=()):
    shutil.rmtree(out, ignore_errors=True)
    (out / "logs/round1b").mkdir(parents=True)
    local = out / "program.elf"
    shutil.copyfile(elf, local)
    cmd = [str(binary), "--seed=20261028", f"--max-cycles={cycles}", "+debug_disable=1", str(local),
           f"+tohost_addr={tohost}", f"+time_out={cycles}", *extra]
    p = subprocess.run(cmd, cwd=out, capture_output=True, text=True, errors="replace", timeout=300)
    log = (p.stdout + p.stderr).replace(str(out), "<OUT>")
    log = re.sub(r"Listening on port \d+|model_setup_ms=\d+", "", log)  # run-specific noise
    cov = out / "logs/round1b/coverage_smoke.dat"
    rvfi = out / "trace_rvfi_hart_00.dasm"
    return dict(rc=p.returncode, cov=sha(cov) if cov.exists() else None, rvfi=sha(rvfi) if rvfi.exists() else None,
                log=hashlib.sha256(log.encode()).hexdigest())


def job(item, a, b, work, extra=()):
    digest, row = item
    x = run(a, row["elf"], row["tohost"], row["cycles"], work / digest[:16] / "a")
    y = run(b, row["elf"], row["tohost"], row["cycles"], work / digest[:16] / "b", extra)
    same = {k: x[k] == y[k] for k in x}
    if all(same.values()):
        shutil.rmtree(work / digest[:16], ignore_errors=True)
    return dict(sha=digest, origin=row["origin"], same=same, a=x, b=y)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("a", type=Path); ap.add_argument("b", type=Path); ap.add_argument("--out", type=Path, required=True)
    ap.add_argument("--b-arg", action="append", default=[]); ap.add_argument("--jobs", type=int, default=6); ap.add_argument("--limit", type=int)
    args = ap.parse_args()
    items = corpus()
    if args.limit:
        items = items[:: max(1, len(items) // args.limit)][:args.limit]
    args.out.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(args.jobs) as pool:
        rows = list(pool.map(lambda it: job(it, args.a, args.b, args.out / "work", args.b_arg), items))
    keys = ("rc", "cov", "rvfi", "log")
    summary = dict(a=str(args.a), b=str(args.b), a_sha=sha(args.a), b_sha=sha(args.b), elfs=len(rows),
                   identical={k: sum(r["same"][k] for r in rows) for k in keys},
                   differing=[dict(origin=r["origin"], same=r["same"]) for r in rows if not all(r["same"].values())][:40])
    (args.out / "equivalence.json").write_text(json.dumps(dict(summary=summary, rows=rows), indent=1))
    print(json.dumps(summary, indent=1))
    return 0 if summary["identical"]["cov"] == len(rows) == summary["identical"]["rvfi"] else 3


if __name__ == "__main__":
    sys.exit(main())
