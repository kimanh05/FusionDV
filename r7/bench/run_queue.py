#!/usr/bin/env python3
"""Resource-safe, resumable benchmark queue for FusionDV (replaces the all-arms-at-once run_bench.py driver).

- Jobs run one at a time, or at most two (--max-parallel 2), each pinned to its own 2 cores (taskset).
- Progress is saved after every state change in runs/<phase>/progress.json; rerunning the same command resumes:
  DONE jobs are skipped, a job that was RUNNING when the machine stopped is moved aside to
  `seed<k>.incomplete-<timestamp>` (kept, never deleted) and run again.
- A memory watchdog samples MemAvailable and the RSS of every job's process tree. No job starts below
  --start-mem-mb; when MemAvailable falls below --low-mem-mb the newest job is stopped (INTERRUPTED, rerun later).
- Every job records command, cores, wall time, CPU time of its process tree, largest single-process RSS, peak tree
  RSS, the lowest MemAvailable seen and its exit code (job.json next to the run and progress.json).

Arms: fusiondv_orchestrate arms (claude, hybrid, ucb, round_robin, drvfuzz, cascade, bmc, riscv_dv) and Mode B arms
drvfuzz_native / drvfuzz_native_guided (fusiondv_modeb.py; native run, then common-validator conversion).
"""
import argparse
import json
import os
import re
import signal
import subprocess
import sys
import threading
import time
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
TOOLS = R / "fusiondv-cva6-integration-v110/tools"
RUNS = R / "r7/bench/runs"
MODEB_ARMS = ("drvfuzz_native", "drvfuzz_native_guided")
ORCH_ARMS = ("claude", "hybrid", "ucb", "round_robin", "drvfuzz", "cascade", "bmc", "riscv_dv")
HEAVY = re.compile(r"Variane|/spike\b|DRVFuzz|fusiondv_orchestrate|fusiondv_modeb|yosys|cascade_cva6_handoff|"
                   r"run_bench\.py|claude -p")


def now():
    return time.strftime("%Y-%m-%d %H:%M:%S")


def meminfo():
    values = {}
    for line in Path("/proc/meminfo").read_text().splitlines():
        key, rest = line.split(":", 1)
        values[key] = int(rest.split()[0])
    return values


def process_table():
    children, rss, start = {}, {}, {}
    for d in Path("/proc").iterdir():
        if not d.name.isdigit():
            continue
        try:
            fields = (d / "stat").read_text().rsplit(")", 1)[1].split()
            children.setdefault(int(fields[1]), []).append(int(d.name))
            rss[int(d.name)] = int(fields[21]) * 4  # pages -> kB (4 kB pages)
            start[int(d.name)] = int(fields[19])  # start time in clock ticks: tells a reused pid apart
        except (OSError, IndexError, ValueError):
            continue
    return children, rss, start


def start_time(pid):
    try:
        return int(Path(f"/proc/{pid}/stat").read_text().rsplit(")", 1)[1].split()[19])
    except (OSError, IndexError, ValueError):
        return None


def descendants(root):
    """The process and all its descendants, whatever session or process group they moved to."""
    children, rss, start = process_table()
    found, stack = [], [root]
    while stack:
        pid = stack.pop()
        found.append(pid)
        stack.extend(children.get(pid, []))
    return found, rss, start


def tree_rss_kb(root):
    pids, rss, _ = descendants(root)
    return sum(rss.get(pid, 0) for pid in pids)


def kill_tree(root, sig):
    """Signal every process of the job's tree (snapshot first, so re-parented orphans are not missed)."""
    pids, _, _ = descendants(root)
    for pid in pids:
        try:
            os.kill(pid, sig)
        except (ProcessLookupError, PermissionError):
            pass
    return pids


def stray_processes():
    me = os.getpid()
    out = subprocess.run(["ps", "-eo", "pid,args"], capture_output=True, text=True).stdout.splitlines()[1:]
    rows = []
    for line in out:
        pid, _, cmd = line.strip().partition(" ")
        if int(pid) != me and HEAVY.search(cmd) and "run_queue.py" not in cmd and "ps -eo" not in cmd:
            rows.append(line.strip()[:200])
    return rows


class Queue:
    def __init__(self, args):
        self.args = args
        self.root = (args.runs_root or RUNS) / args.phase
        self.root.mkdir(parents=True, exist_ok=True)
        self.progress_path = self.root / "progress.json"
        self.log = open(self.root / "queue.log", "a")
        self.lock = threading.Lock()
        self.running = {}  # job id -> dict(proc, slot, job)
        self.stop_requested = False
        if self.progress_path.is_file():
            self.progress = json.loads(self.progress_path.read_text())
            self.say(f"resume: {sum(j['status'] == 'DONE' for j in self.progress['jobs'])}/{len(self.progress['jobs'])} done")
            self.merge_plan()
        else:
            self.progress = dict(phase=args.phase, created=now(), seconds=args.seconds, jobs=[], extra=args.extra)
            self.merge_plan()

    def say(self, text):
        line = f"[{now()}] {text}"
        print(line, flush=True)
        self.log.write(line + "\n")
        self.log.flush()

    def merge_plan(self):
        known = {j["id"] for j in self.progress["jobs"]}
        for seed in self.args.seeds:
            for checkpoint in self.args.checkpoints:
                for arm in self.args.arms:
                    jid = f"{checkpoint}/{arm}/seed{seed}"
                    if jid not in known:
                        self.progress["jobs"].append(dict(id=jid, checkpoint=checkpoint, arm=arm, seed=seed,
                                                          seconds=self.args.seconds, status="PENDING", tries=0))
        self.save()

    def save(self):
        with self.lock:
            tmp = self.progress_path.with_suffix(".json.partial")
            tmp.write_text(json.dumps(self.progress, indent=1) + "\n")
            tmp.replace(self.progress_path)

    def command(self, job, out):
        common = ["--checkpoint", job["checkpoint"], "--seed", str(job["seed"]), "--seconds", str(job["seconds"]),
                  "--out", str(out)]
        if job["arm"] in MODEB_ARMS:
            cmd = [sys.executable, str(TOOLS / "fusiondv_modeb.py"), "drvfuzz", *common]
            if job["arm"].endswith("_guided"):
                cmd.append("--guided")
            return cmd
        return [sys.executable, str(TOOLS / "fusiondv_orchestrate.py"), "--arm", job["arm"], *common, *self.args.extra]

    def start(self, job, slot):
        out = self.root / job["checkpoint"] / job["arm"] / f"seed{job['seed']}"
        out.parent.mkdir(parents=True, exist_ok=True)
        if out.exists():  # left over from an interrupted try: keep it, never delete
            aside = out.with_name(out.name + f".incomplete-{time.strftime('%Y%m%dT%H%M%S')}")
            out.rename(aside)
            log_old = out.with_name(out.name + ".log")
            if log_old.exists():
                log_old.rename(aside.with_name(aside.name + ".log"))
            job.setdefault("moved_aside", []).append(str(aside.relative_to(self.root)))
        first = self.args.core_offset + slot * self.args.cores_per_job
        cores = ",".join(str(c) for c in range(first, first + self.args.cores_per_job))
        cmd = ["taskset", "-c", cores, *self.command(job, out)]
        log = open(out.with_name(out.name + ".log"), "w")
        proc = subprocess.Popen(cmd, cwd=TOOLS, stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
        mem = meminfo()["MemAvailable"]
        job.update(status="RUNNING", tries=job["tries"] + 1, started=now(), started_unix=time.time(), cores=cores,
                   cmd=cmd, out=str(out), pid=proc.pid, mem_available_at_start_kb=mem,
                   peak_tree_rss_kb=0, min_mem_available_kb=mem)
        self.running[job["id"]] = dict(proc=proc, slot=slot, job=job, log=log)
        self.save()
        self.say(f"start {job['id']} cores {cores} (try {job['tries']}, MemAvailable {mem // 1024} MB)")

    def reap(self):
        for jid, entry in list(self.running.items()):
            proc, job = entry["proc"], entry["job"]
            try:
                pid, status, usage = os.wait4(proc.pid, os.WNOHANG)
            except ChildProcessError:
                continue
            if pid == 0:
                continue
            proc.returncode = os.waitstatus_to_exitcode(status)
            entry["log"].close()
            job.pop("kill_sent", None)
            leftovers = [pid for pid, born in entry.get("tree", []) if pid != proc.pid and start_time(pid) == born]
            if leftovers:
                for pid in leftovers:
                    try:
                        os.kill(pid, signal.SIGKILL)
                    except (ProcessLookupError, PermissionError):
                        pass
                job["killed_leftover_pids"] = leftovers
            wall = time.time() - job["started_unix"]
            job.update(finished=now(), wall_seconds=round(wall, 1), returncode=proc.returncode,
                       cpu_user_seconds=round(usage.ru_utime, 1), cpu_sys_seconds=round(usage.ru_stime, 1),
                       max_single_process_rss_kb=usage.ru_maxrss)
            if job.get("status") == "INTERRUPTING":
                job["status"] = "INTERRUPTED"
            else:
                job["status"] = "DONE" if proc.returncode == 0 else "FAILED"
            out = Path(job["out"])
            if out.is_dir():
                (out / "job.json").write_text(json.dumps(job, indent=1) + "\n")
            del self.running[jid]
            self.save()
            self.say(f"{job['status'].lower()} {jid} rc={proc.returncode} wall={wall:.0f}s "
                     f"cpu={usage.ru_utime + usage.ru_stime:.0f}s peak_tree_rss={job['peak_tree_rss_kb'] // 1024} MB")

    def watchdog(self):
        mem = meminfo()["MemAvailable"]
        for entry in self.running.values():
            job = entry["job"]
            if job.get("kill_sent") and time.monotonic() - job["kill_sent"] > 15:
                kill_tree(entry["proc"].pid, signal.SIGKILL)
            pids, rss, start = descendants(entry["proc"].pid)
            entry["tree"] = [(p, start.get(p)) for p in pids]
            job["peak_tree_rss_kb"] = max(job["peak_tree_rss_kb"], sum(rss.get(p, 0) for p in pids))
            job["min_mem_available_kb"] = min(job["min_mem_available_kb"], mem)
        if mem < self.args.low_mem_mb * 1024 and self.running:
            newest = max(self.running.values(), key=lambda e: e["job"]["started_unix"])
            if len(self.running) > 1 or mem < self.args.critical_mem_mb * 1024:
                job = newest["job"]
                if job["status"] != "INTERRUPTING":
                    self.say(f"LOW MEMORY {mem // 1024} MB: stopping {job['id']} (rerun later)")
                    job["status"] = "INTERRUPTING"
                    job.setdefault("interruptions", []).append(dict(at=now(), mem_available_kb=mem))
                    job["kill_sent"] = time.monotonic()
                    kill_tree(newest["proc"].pid, signal.SIGTERM)
        return mem

    def pending(self):
        for job in self.progress["jobs"]:
            if job["status"] in ("PENDING", "INTERRUPTED") or (job["status"] == "RUNNING" and job["id"] not in self.running):
                return job
            if job["status"] == "FAILED" and self.args.retry_failed and job["tries"] < 2:
                return job
        return None

    def run(self):
        last_sample = 0
        while True:
            self.reap()
            if time.monotonic() - last_sample >= 2:
                mem = self.watchdog()
                last_sample = time.monotonic()
                self.save()
            else:
                mem = meminfo()["MemAvailable"]
            job = None if self.stop_requested else self.pending()
            if job is None and not self.running:
                break
            free_slots = [s for s in range(self.args.max_parallel) if s not in {e["slot"] for e in self.running.values()}]
            if job is not None and free_slots and mem >= self.args.start_mem_mb * 1024:
                self.start(job, free_slots[0])
                time.sleep(5)  # let the new job allocate before judging memory again
                continue
            time.sleep(1)
        self.progress["finished"] = now()
        self.save()
        done = sum(j["status"] == "DONE" for j in self.progress["jobs"])
        self.say(f"queue finished: {done}/{len(self.progress['jobs'])} done")

    def terminate(self, *_):
        self.stop_requested = True
        self.say("stop requested: interrupting running jobs")
        for entry in self.running.values():
            entry["job"]["status"] = "INTERRUPTING"
            entry["job"]["kill_sent"] = time.monotonic()
            kill_tree(entry["proc"].pid, signal.SIGTERM)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--phase", required=True)
    ap.add_argument("--checkpoints", nargs="+", default=["E0", "R7"])
    ap.add_argument("--arms", nargs="+", required=True, choices=ORCH_ARMS + MODEB_ARMS)
    ap.add_argument("--seeds", nargs="+", type=int, required=True)
    ap.add_argument("--seconds", type=int, required=True)
    ap.add_argument("--max-parallel", type=int, default=1, choices=[1, 2])
    ap.add_argument("--cores-per-job", type=int, default=2)
    ap.add_argument("--core-offset", type=int, default=0)
    ap.add_argument("--start-mem-mb", type=int, default=1800, help="start a job only above this MemAvailable")
    ap.add_argument("--low-mem-mb", type=int, default=900, help="stop the newest job below this MemAvailable")
    ap.add_argument("--critical-mem-mb", type=int, default=450, help="stop even a single job below this")
    ap.add_argument("--retry-failed", action="store_true")
    ap.add_argument("--runs-root", type=Path, default=None, help="default r7/bench/runs (tests use a scratch dir)")
    ap.add_argument("--force", action="store_true", help="start although benchmark-like processes are running")
    ap.add_argument("--extra", nargs=argparse.REMAINDER, default=[], help="extra fusiondv_orchestrate.py arguments")
    args = ap.parse_args()
    for name in ("checkpoints", "arms", "seeds"):
        values = getattr(args, name)
        if len(set(values)) != len(values):
            ap.error(f"duplicate --{name}")
    strays = stray_processes()
    if strays and not args.force:
        print("refusing to start: benchmark-like processes are running:\n  " + "\n  ".join(strays), file=sys.stderr)
        return 2
    queue = Queue(args)
    signal.signal(signal.SIGTERM, queue.terminate)
    signal.signal(signal.SIGINT, queue.terminate)
    queue.say(f"plan {args.phase}: {len(queue.progress['jobs'])} jobs, max_parallel={args.max_parallel}, "
              f"MemAvailable {meminfo()['MemAvailable'] // 1024} MB")
    queue.run()
    return 0


if __name__ == "__main__":
    sys.exit(main())
