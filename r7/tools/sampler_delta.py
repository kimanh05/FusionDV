#!/usr/bin/env python3
"""Run the probe and fixed DUTs on the corpus and report exact native-bin differences."""
import argparse, json, re, shutil, subprocess, sys
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"


def native(path):
    bins = {}
    for line in path.read_text(errors="replace").splitlines():
        if not line.startswith("C '"):
            continue
        key, count = line[3:].rsplit("' ", 1)
        fields = dict(part.split("\x02", 1) for part in key.split("\x01") if part)
        if fields.get("t") == "covergroup":
            bins[fields["h"]] = (key, int(count))
    return bins


def run(binary, row, out):
    shutil.rmtree(out, ignore_errors=True)
    (out / "logs/round1b").mkdir(parents=True)
    elf = out / "program.elf"
    shutil.copyfile(R / "r7/corpus/elf" / f"{row['sha']}.elf", elf)
    cycles = re.sub(r"\D", "", row.get("cycles") or "") or "200000"
    tohost = row["tohost"].removeprefix("0x")
    cmd = [str(binary), "--seed=20261028", f"--max-cycles={cycles}", "+debug_disable=1", str(elf),
           f"+tohost_addr={tohost}", f"+time_out={cycles}"]
    try:
        p = subprocess.run(cmd, cwd=out, capture_output=True, text=True, errors="replace", timeout=240)
        rc = p.returncode
    except subprocess.TimeoutExpired:
        rc = -9
    cov = out / "logs/round1b/coverage_smoke.dat"
    return rc, native(cov) if cov.exists() else None


def job(row, a, b, work):
    x_rc, x = run(a, row, work / row["sha"][:16] / "a")
    y_rc, y = run(b, row, work / row["sha"][:16] / "b")
    shutil.rmtree(work / row["sha"][:16], ignore_errors=True)
    if x is None or y is None:
        return dict(sha=row["sha"], rc=[x_rc, y_rc], status="NO_COVERAGE")
    same_keys = {k: v[0] for k, v in x.items()} == {k: v[0] for k, v in y.items()}
    delta = {k: [x[k][1], y[k][1]] for k in x if k in y and x[k][1] != y[k][1]}
    return dict(sha=row["sha"], ids=row["ids"], rc=[x_rc, y_rc], same_keys=same_keys, delta=delta, status="OK")


def main():
    ap = argparse.ArgumentParser(); ap.add_argument("--jobs", type=int, default=10); ap.add_argument("--limit", type=int)
    args = ap.parse_args()
    a = R / "r7/build/out-probe/Variane_native_signature"; b = R / "r7/build/out-fix/Variane_native_signature"
    rows = json.loads((R / "r7/corpus/manifest.json").read_text())["elfs"]
    if args.limit:
        rows = rows[:args.limit]
    work = R / "r7/sampler_delta/work"
    with ThreadPoolExecutor(args.jobs) as pool:
        res = list(pool.map(lambda r: job(r, a, b, work), rows))
    shutil.rmtree(work, ignore_errors=True)
    changed = Counter()
    for r in res:
        for k, (u, v) in r.get("delta", {}).items():
            changed[k] += 1
    lost = {}
    for r in res:
        for k, (u, v) in r.get("delta", {}).items():
            lost.setdefault(k, dict(down=0, up=0))["down" if v < u else "up"] += 1
    out = dict(elfs=len(res), ok=sum(r["status"] == "OK" for r in res), keys_identical=sum(r.get("same_keys", False) for r in res),
               rc=Counter(str(r["rc"]) for r in res).most_common(), elfs_changed=sum(bool(r.get("delta")) for r in res),
               bins_changed=lost)
    (R / "r7/sampler_delta/result.json").write_text(json.dumps(dict(summary=out, rows=res), indent=0))
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    sys.exit(main())
