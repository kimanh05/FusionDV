#!/usr/bin/env python3
"""Run the FusionDV benchmark matrix: checkpoints x seeds x arms.

All arms of one (checkpoint, seed) group run concurrently, so they share the same machine load;
groups run one after another. Each campaign is an isolated process with its own output and sees
only its own history.
"""
import argparse
import json
import subprocess
import sys
import time
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
TOOLS = R / "fusiondv-cva6-integration-v110/tools"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--phase", required=True)
    ap.add_argument("--checkpoints", nargs="+", default=["E0", "R7"])
    ap.add_argument("--arms", nargs="+", default=["claude", "drvfuzz", "cascade", "bmc", "round_robin", "ucb", "riscv_dv"])
    ap.add_argument("--seeds", nargs="+", type=int, required=True)
    ap.add_argument("--seconds", type=int, required=True)
    ap.add_argument("--cores-per-arm", type=int, default=2, help="pin each arm to its own cores (taskset)")
    ap.add_argument("--core-offset", type=int, default=0)
    ap.add_argument("--extra", nargs=argparse.REMAINDER, default=[])
    args = ap.parse_args()
    for name in ("checkpoints", "arms", "seeds"):
        values = getattr(args, name)
        if len(set(values)) != len(values):
            ap.error(f"duplicate --{name}")
    root = R / "r7/bench/runs" / args.phase
    root.mkdir(parents=True, exist_ok=False)
    manifest = dict(phase=args.phase, checkpoints=args.checkpoints, arms=args.arms, seeds=args.seeds, seconds=args.seconds,
                    extra=args.extra, started=time.time(), groups=[])
    (root / "manifest.json").write_text(json.dumps(manifest, indent=1))
    for checkpoint in args.checkpoints:
        for seed in args.seeds:
            group = dict(checkpoint=checkpoint, seed=seed, started=time.time(), campaigns={})
            procs = {}
            for slot, arm in enumerate(args.arms):
                out = root / checkpoint / arm / f"seed{seed}"
                out.parent.mkdir(parents=True, exist_ok=True)
                log = open(root / checkpoint / arm / f"seed{seed}.log", "x")
                first = args.core_offset + slot * args.cores_per_arm
                cores = ",".join(str(c) for c in range(first, first + args.cores_per_arm))
                cmd = ["taskset", "-c", cores, sys.executable, str(TOOLS / "fusiondv_orchestrate.py"), "--arm", arm,
                       "--checkpoint", checkpoint, "--seed", str(seed), "--seconds", str(args.seconds), "--out", str(out),
                       *args.extra]
                group.setdefault("cores", {})[arm] = cores
                procs[arm] = (subprocess.Popen(cmd, cwd=TOOLS, stdout=log, stderr=subprocess.STDOUT), log)
            for arm, (proc, log) in procs.items():
                rc = proc.wait()
                log.close()
                group["campaigns"][arm] = rc
            group["finished"] = time.time()
            manifest["groups"].append(group)
            (root / "manifest.json").write_text(json.dumps(manifest, indent=1))
            print(json.dumps(group), flush=True)
    manifest["finished"] = time.time()
    (root / "manifest.json").write_text(json.dumps(manifest, indent=1))


if __name__ == "__main__":
    main()
