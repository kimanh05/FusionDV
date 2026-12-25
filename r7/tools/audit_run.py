#!/usr/bin/env python3
"""Replay corpus ELFs on the R7 DUT and Spike, and record per-class oracle results and native hits."""
import argparse, gzip, json, re, shutil, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
sys.path.insert(0, str(R / "fusiondv-cva6-integration-v110/tools"))
import cva6_oracle as oracle
import cva6_deviation as deviation
SIM = R / "r7/build/out-r7/Variane_native_signature"
SPIKE = R / "riscv-tools/cva6-pulp-v1.0.0/work-ver-wt/spike"
ISA = "--isa=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei"


def native(path):
    bins = {}
    for line in path.read_text(errors="replace").splitlines():
        if line.startswith("C '"):
            key, count = line[3:].rsplit("' ", 1)
            fields = dict(part.split("\x02", 1) for part in key.split("\x01") if part)
            if fields.get("t") == "covergroup":
                bins[fields["h"]] = int(count)
    return bins


def execute(cmd, cwd, log, timeout):
    try:
        with open(log, "w") as out:
            return subprocess.run(cmd, cwd=cwd, stdout=out, stderr=subprocess.STDOUT, timeout=timeout).returncode
    except subprocess.TimeoutExpired:
        return "TIMEOUT"


def job(row, root, sim):
    out = root / row["sha"][:16]
    shutil.rmtree(out, ignore_errors=True)
    (out / "logs/round1b").mkdir(parents=True)
    elf = out / "program.elf"
    shutil.copyfile(R / "r7/corpus/elf" / f"{row['sha']}.elf", elf)
    tohost = int(row["tohost"], 16)
    cycles = re.sub(r"\D", "", row.get("cycles") or "") or "200000"
    dut_rc = execute([str(sim), "--seed=20261028", f"--max-cycles={cycles}", "+debug_disable=1", str(elf),
                      f"+tohost_addr={tohost:x}", f"+time_out={cycles}", "+cov_log"], out, out / "dut.log", 240)
    recorded = [a for a in row.get("spike_args") or [] if a not in ("-l", "--log-commits") and not a.startswith("+signature")]
    spike_cmd = [str(SPIKE), "-l", "--log-commits", *(recorded or [ISA, "--pmpregions=8"]), str(elf)]
    spike_rc = execute(spike_cmd, out, out / "spike.log", 120)
    summary = dict(sha=row["sha"], ids=row["ids"], dut_rc=dut_rc, spike_rc=spike_rc, spike_args=spike_cmd[3:-1])
    log = (out / "dut.log").read_text(errors="replace")
    summary["dut_success"] = dut_rc == 0 and "*** SUCCESS ***" in log
    summary["deviation"] = deviation.parse(log.replace(str(out), "<OUT>"))
    trace, slog, clog, cov = (out / n for n in ("trace_rvfi_hart_00.dasm", "spike.log", "cov_commit_hart_0.log", "logs/round1b/coverage_smoke.dat"))
    summary["classes"] = None
    if trace.exists() and slog.exists() and clog.exists():
        summary.update(oracle.evaluate(trace.read_text(errors="replace"), slog.read_text(errors="replace"),
                                       clog.read_text(errors="replace"), tohost))
    summary["hits"] = {k: v for k, v in native(cov).items() if v} if cov.exists() else None
    (out / "summary.json").write_text(json.dumps(summary))
    for name in (trace, slog, clog):
        if name.exists():
            with open(name, "rb") as src, gzip.open(str(name) + ".gz", "wb", compresslevel=6) as dst:
                shutil.copyfileobj(src, dst)
            name.unlink()
    shutil.rmtree(out / "logs", ignore_errors=True); elf.unlink()
    return summary


def main():
    ap = argparse.ArgumentParser(); ap.add_argument("--out", type=Path, required=True); ap.add_argument("--jobs", type=int, default=10)
    ap.add_argument("--limit", type=int); ap.add_argument("--sim", type=Path, default=SIM)
    ap.add_argument("--skip-existing", action="store_true")
    args = ap.parse_args()
    rows = json.loads((R / "r7/corpus/manifest.json").read_text())["elfs"]
    if args.limit:
        rows = rows[:: max(1, len(rows) // args.limit)][:args.limit]
    args.out = args.out.resolve(); args.out.mkdir(parents=True, exist_ok=True)
    if args.skip_existing:
        rows = [r for r in rows if not (args.out / r["sha"][:16] / "summary.json").exists()]
    with ThreadPoolExecutor(args.jobs) as pool:
        res = list(pool.map(lambda r: job(r, args.out, args.sim), rows))
    print(len(res), "runs")


if __name__ == "__main__":
    sys.exit(main())
