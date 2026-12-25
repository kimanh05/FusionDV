#!/usr/bin/env python3
"""FusionDV Mode B (NATIVE_END_TO_END) integration.

Mode B runs a backend's own end-to-end workflow instead of only its generator. Status per backend on this
environment (pinned CVA6 WT Verilator DUT + pinned Spike), audited in r7/bench/modeb/MODEB_AUDIT.json:

- DRVFUZZ: NATIVE_WITH_TRACE_ADAPTER. `DRVFuzz diff-spike --riscv-impl cva6` runs DRVFuzz's own loop (generation,
  CVA6 and Spike execution, differential check of exceptions / register writes / memory writes, history
  minimization, reports, optional transition-guided feedback) on the pinned WT DUT. Two FusionDV pieces are needed:
  1. A DUT shim (this file, `shim` command) used as RISCV_WRAPPER_CVA6_RV64_BIN: it creates the directory the WT
     model writes its coverage database to and adds the common runner's harness arguments (Verilator seed, cycle
     cap, +cov_log), so a native DUT run equals a common-runner DUT run of the same ELF.
  2. A trace adapter: DRVFuzz parses the RVFI log of its own patched CVA6 tracer (store records with wmask and byte
     lanes, exception records with the encoding). The pinned WT tracer (corev_apu/tb/rvfi_tracer.sv) prints
     `mem <addr> <wdata>` for stores (wdata = the unshifted rs2 value) and `<KIND> exception @ <pc>`, and on a trap
     its second commit port prints a spurious second exception line for the next pc. The adapter adds the byte
     lanes (width from the store opcode, bytes from the DUT's wdata at the DUT's address), adds the encoding (from
     the ELF disassembly) to exception lines and drops the second-port line. Byte-enable bugs are therefore not
     observable by the native checker; value, address and exception differences are.
  The original WT trace and the DUT outputs are archived per run, so the FusionDV common validator can credit the
  native runs on the same coverage universe without re-running the DUT, and DRVFuzz-reported divergences are
  replayed through the common validator before they count.
- CASCADE: NATIVE_MODE_UNSUPPORTED (Cascade's execution and bug check need its own instrumented Verilator build of
  its CVA6 fork, which is absent and would be a different DUT).
- BMC_PROXY: NATIVE_MODE_UNSUPPORTED (BMCFuzz upstream supports NutShell/Rocket/BOOM only; the proxy is not BMCFuzz).

There is no fallback: if the native run cannot start, the campaign stops with NATIVE_RUN_FAILED.
"""
import argparse
import collections
import gzip
import hashlib
import json
import os
import re
import shutil
import signal
import subprocess
import sys
import time
from pathlib import Path

HOME = Path.home()
R = HOME / "fusiondv-r7-wip"
TOOLS = Path(__file__).resolve().parent
DRVFUZZ_ROOT = R / "riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz"
DRVFUZZ_BIN = DRVFUZZ_ROOT / "target/release/DRVFuzz"
DRVFUZZ_CONFIG = DRVFUZZ_ROOT / "configs/rv64_fusiondv.toml"
DUT = R / "riscv-tools/cva6-pulp-v1.0.0/work-ver-wt-r7/Variane_native_signature"
SPIKE = R / "riscv-tools/cva6-pulp-v1.0.0/work-ver-wt/spike"
SHIM = TOOLS / "fusiondv_modeb_cva6_shim"
PINS = {DRVFUZZ_BIN: "7da754602925e1ef70f3ea7cf440ff252e006c9b8743685611f761d90c0a5cdd",
        DRVFUZZ_CONFIG: "2d8d653869f2f97091c8c30f171103e36761abdcd38f1a8447c36e0d831dfc0c",
        DUT: "62842db58aaa956a2fb5a0c2033cc5a436cac9863471c765002021db83b46b8a",
        SPIKE: "0b7024c800c9b5fb14ffa0f2d40d622979c77ae548926033af8e4d49fe6a0cda"}
# Harness arguments of the common runner (cva6_campaign_wt.replay); the shim adds them around DRVFuzz's own.
HARNESS_PRE = ["--seed=20261028", "--max-cycles=200000"]
HARNESS_POST = ["+time_out=200000", "+cov_log"]
DUT_FILES = ("dut.log", "logs/round1b/coverage_smoke.dat", "trace_rvfi_hart_00.dasm", "trace_hart_0.dasm",
             "cov_commit_hart_0.log")
STATUS = {
    "DRVFUZZ": "NATIVE_WITH_TRACE_ADAPTER",
    "CASCADE": "NATIVE_MODE_UNSUPPORTED",
    "BMC_PROXY": "NATIVE_MODE_UNSUPPORTED",
}


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def save(path, value):
    tmp = Path(str(path) + ".partial")
    tmp.write_text(json.dumps(value, indent=1, default=str) + "\n")
    tmp.replace(path)


# ---------------------------------------------------------------- trace adapter (WT tracer -> DRVFuzz CVA6 format)

STORE_LINE = re.compile(r"^(?P<head>\s*3\s+0x(?P<pc>[0-9a-fA-F]+)\s+\(0x(?P<insn>[0-9a-fA-F]+)\)\s+mem\s+"
                        r"0x(?P<addr>[0-9a-fA-F]+)\s+0x(?P<wdata>[0-9a-fA-F]+))\s*$")
EXC_LINE = re.compile(r"^(?P<kind>\w+)\s+exception\s+@\s+0x(?P<pc>[0-9a-fA-F]+)\s*$")
COMMIT_LINE = re.compile(r"^core\s+0:\s+0x")
DUMP_LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+([0-9a-fA-F]{4}|[0-9a-fA-F]{8})\s")


class AdapterError(ValueError):
    """The WT trace has a record the adapter cannot translate exactly."""


def store_width(insn):
    """Bytes written by a store encoding (RV64GC: sb/sh/sw/sd, fsw/fsd and their compressed forms)."""
    if insn & 3 != 3:
        op, f3 = insn & 3, (insn >> 13) & 7
        width = {(0, 6): 4, (0, 7): 8, (0, 5): 8, (2, 6): 4, (2, 7): 8, (2, 5): 8}.get((op, f3))
    else:
        opcode, f3 = insn & 0x7F, (insn >> 12) & 7
        width = {(0x23, 0): 1, (0x23, 1): 2, (0x23, 2): 4, (0x23, 3): 8, (0x27, 2): 4, (0x27, 3): 8}.get((opcode, f3))
    if width is None:
        raise AdapterError(f"not a store encoding: {insn:#x}")
    return width


def store_record(line):
    """Return the DRVFuzz-format store line, or None if the line is not a WT store record."""
    m = STORE_LINE.match(line)
    if not m:
        return None
    insn, addr, wdata = int(m["insn"], 16), int(m["addr"], 16), int(m["wdata"], 16)
    width = store_width(insn)
    lanes = [((addr + i) & 7, (wdata >> (8 * i)) & 0xFF, addr + i) for i in range(width)]
    wmask = 0
    for lane, _, _ in lanes:
        wmask |= 1 << lane
    segments = " ".join(f"[{lane}]0x{value:02x}@0x{byte_addr:016x}" for lane, value, byte_addr in lanes)
    return f"{m['head']} 0x{wmask:02x} {segments}"


def encodings_from_dump(dump_text):
    table = {}
    for line in dump_text.splitlines():
        m = DUMP_LINE.match(line)
        if m:
            table[int(m.group(1), 16)] = m.group(2)
    return table


def adapt_trace(text, encodings):
    """Translate a WT RVFI trace into the record format DRVFuzz's CVA6 parser expects. Returns (text, stats)."""
    out, stats = [], collections.Counter()
    last_was_exception = False
    for line in text.splitlines():
        exc = EXC_LINE.match(line.strip())
        if exc:
            if last_was_exception:
                # Second commit port on the trap cycle: the next pc is reported as trapping although it commits
                # normally after the handler (Spike shows one trap). Drop it.
                stats["dropped_second_port_exception"] += 1
                continue
            pc = int(exc["pc"], 16)
            if pc not in encodings:
                raise AdapterError(f"no encoding for exception pc {pc:#x}")
            out.append(f"{exc['kind']} exception @ 0x{pc:016x} (0x{encodings[pc]})")
            stats["exceptions_annotated"] += 1
            last_was_exception = True
            continue
        if COMMIT_LINE.match(line):
            last_was_exception = False
        store = store_record(line)
        if store is not None:
            out.append(store)
            stats["stores_with_lanes"] += 1
            continue
        out.append(line)
    return "\n".join(out) + "\n", dict(stats)


# ---------------------------------------------------------------- DUT shim (RISCV_WRAPPER_CVA6_RV64_BIN)

def shim_main(argv):
    """Run the pinned DUT for DRVFuzz, archive its outputs, adapt the trace in place, return the DUT's exit code."""
    cwd = Path.cwd()
    (cwd / "logs/round1b").mkdir(parents=True, exist_ok=True)
    cmd = [str(DUT), *HARNESS_PRE, *argv, *HARNESS_POST]
    tick = time.time()
    with open(cwd / "dut.log", "wb") as log:
        proc = subprocess.run(cmd, cwd=cwd, stdout=log, stderr=subprocess.STDOUT)
    wall = time.time() - tick
    data = (cwd / "dut.log").read_bytes()
    sys.stdout.buffer.write(data)  # DRVFuzz keeps the wrapper's stdout as cva6_stdout.log
    sys.stdout.flush()
    archive_root = os.environ.get("FUSIONDV_MODEB_ARCHIVE")
    meta = dict(cmd=cmd, cwd=str(cwd), returncode=proc.returncode, start=tick, end=time.time(), dut_seconds=round(wall, 3))
    elf = Path(argv[0]) if argv else None
    trace = cwd / "trace_rvfi_hart_00.dasm"
    if archive_root:
        dest = Path(archive_root) / f"{time.time_ns()}_{os.getpid()}"
        dest.mkdir(parents=True)
        if elf and elf.is_file():
            shutil.copy2(elf, dest / "program.elf")
            meta["elf_sha256"] = sha(elf)
        tohost = next((a.split("=", 1)[1] for a in argv if a.startswith("+tohost_addr=")), None)
        meta["tohost"] = tohost
        for name in DUT_FILES:
            src = cwd / name
            if src.is_file():
                target = dest / (name + ".gz")
                target.parent.mkdir(parents=True, exist_ok=True)
                with src.open("rb") as fin, gzip.open(target, "wb", compresslevel=6) as fout:
                    shutil.copyfileobj(fin, fout)
        meta["drvfuzz_run_dir"] = str(cwd)
    if trace.is_file():
        try:
            dump = cwd / "program.dump"
            if dump.is_file():
                encodings = encodings_from_dump(dump.read_text(errors="replace"))
            else:
                encodings = encodings_from_dump(subprocess.run(["riscv64-unknown-elf-objdump", "-d", str(elf)],
                                                               capture_output=True, text=True, check=True).stdout)
            text, stats = adapt_trace(trace.read_text(errors="replace"), encodings)
            shutil.copy2(trace, cwd / "trace_rvfi_hart_00.wt.dasm")
            trace.write_text(text)
            meta["adapter"] = dict(status="OK", **stats)
        except (AdapterError, OSError, subprocess.SubprocessError) as exc:
            meta["adapter"] = dict(status="ERROR", error=str(exc)[:300])
            print(f"[fusiondv-shim] trace adapter error: {exc}", file=sys.stderr)
            proc = subprocess.CompletedProcess(cmd, 97)  # DRVFuzz must not compare an unadapted trace
    if archive_root:
        save(dest / "meta.json", meta)
    return proc.returncode


# ---------------------------------------------------------------- native campaign

def check_pins():
    bad = {str(p): sha(p) for p, digest in PINS.items() if sha(p) != digest}
    if bad:
        raise ValueError(f"Mode B pin mismatch: {bad}")
    return {str(p): d for p, d in PINS.items()}


def run_drvfuzz_native(args):
    """One Mode B campaign: DRVFuzz's own diff-spike loop against the pinned WT DUT for args.seconds."""
    out = args.out.resolve()
    out.mkdir(parents=True)
    pins = check_pins()
    archive = out / "dut_archive"
    archive.mkdir()
    impl_timeout = out / "impl_timeout.toml"
    impl_timeout.write_text(f"[impl_timeout_secs]\nSpike = {args.timeout}\nCVA6 = {args.timeout}\n")
    argv = [str(DRVFUZZ_BIN), "diff-spike", "--testcase-config", str(DRVFUZZ_CONFIG), "--run-dir", str(out / "native"),
            "--riscv-impl", "cva6", "--impl-timeout", str(impl_timeout), "--run-options", str(DRVFUZZ_CONFIG),
            "--sdmodel", "--sdmodel-probability", repr(args.sdmodel_probability)]
    if args.guided:
        argv.append("--transition-guided")
    env = os.environ.copy()
    env.update(RISCV="/usr", RISCV_WRAPPER_CVA6_RV64_BIN=str(SHIM), RISCV_WRAPPER_SPIKE_BIN=str(SPIKE),
               FUSIONDV_MODEB_ARCHIVE=str(archive), RUST_LOG=env.get("RUST_LOG", "info"))
    config = dict(mode="NATIVE_END_TO_END", backend="DRVFUZZ", status=STATUS["DRVFUZZ"], checkpoint=args.checkpoint,
                  seed=args.seed, seed_use="UNSUPPORTED: DRVFuzz uses rand::rng(); the seed only labels the campaign",
                  budget_seconds=args.seconds, argv=argv, cwd=str(DRVFUZZ_ROOT), guided=args.guided,
                  env={k: env[k] for k in ("RISCV", "RISCV_WRAPPER_CVA6_RV64_BIN", "RISCV_WRAPPER_SPIKE_BIN",
                                           "FUSIONDV_MODEB_ARCHIVE")},
                  harness_args=dict(pre=HARNESS_PRE, post=HARNESS_POST), pins=pins, shim_sha256=sha(SHIM),
                  modeb_sha256=sha(__file__), cpu_affinity=sorted(os.sched_getaffinity(0)), started=time.time())
    save(out / "campaign_config.json", config)
    tick = time.monotonic()
    stop = "WALL_BUDGET"

    def die_with_parent():  # DRVFuzz has no run cap: it must never outlive this campaign process
        import ctypes
        ctypes.CDLL("libc.so.6", use_errno=True).prctl(1, signal.SIGKILL)  # PR_SET_PDEATHSIG

    def end(proc):
        try:
            os.killpg(proc.pid, signal.SIGTERM)
            proc.wait(timeout=10)
        except subprocess.TimeoutExpired:
            os.killpg(proc.pid, signal.SIGKILL)
            proc.wait()
        except ProcessLookupError:
            pass

    with open(out / "drvfuzz.log", "wb") as log:
        proc = subprocess.Popen(argv, cwd=DRVFUZZ_ROOT, env=env, stdout=log, stderr=subprocess.STDOUT,
                                start_new_session=True, preexec_fn=die_with_parent)

        def on_term(signum, _frame):
            end(proc)
            summary = dict(arm="drvfuzz_native", stop=f"SIGNAL_{signum}", seconds=round(time.monotonic() - tick, 3))
            save(out / "native_summary.json", summary)
            sys.exit(128 + signum)
        previous = signal.signal(signal.SIGTERM, on_term)
        try:
            rc = proc.wait(timeout=args.seconds)
            stop = "NATIVE_EXITED" if rc == 0 else "NATIVE_RUN_FAILED"
        except subprocess.TimeoutExpired:
            end(proc)
            rc = proc.returncode
        finally:
            signal.signal(signal.SIGTERM, previous)
    seconds = round(time.monotonic() - tick, 3)
    import resource
    child = resource.getrusage(resource.RUSAGE_CHILDREN)  # DRVFuzz and every DUT/Spike/toolchain process it waited for
    summary = dict(arm="drvfuzz_native" + ("_guided" if args.guided else ""), mode="NATIVE_END_TO_END",
                   checkpoint=args.checkpoint, seed=args.seed, stop=stop, returncode=rc, seconds=seconds,
                   budget_seconds=args.seconds, child_cpu_seconds=round(child.ru_utime + child.ru_stime, 3),
                   dut_runs=len(list(archive.iterdir())))
    save(out / "native_summary.json", summary)
    return summary


# ---------------------------------------------------------------- conversion to the coverage universe + validation

def native_runs(out):
    rows = []
    for d in sorted((out / "dut_archive").iterdir()):
        meta_path = d / "meta.json"
        if not meta_path.is_file():
            continue
        meta = json.loads(meta_path.read_text())
        meta["dir"] = d
        rows.append(meta)
    rows.sort(key=lambda m: m["end"])
    return rows


def unpack(src_dir, dest):
    for name in DUT_FILES:
        gz = src_dir / (name + ".gz")
        if gz.is_file():
            target = dest / name
            target.parent.mkdir(parents=True, exist_ok=True)
            with gzip.open(gz, "rb") as fin, target.open("wb") as fout:
                shutil.copyfileobj(fin, fout)


def replay_from_archive(adir, run, keys, max_cycles=200000, timeout=150):
    """Common validator on a native run: the archived DUT outputs replace the DUT call, Spike and the oracle run as in
    cva6_campaign_wt.replay (same function, the DUT subprocess call is answered from the archive)."""
    import cva6_campaign_wt as wt
    import cva6_execution_runner_v114 as runner
    from types import SimpleNamespace
    elf = adir / "program.elf"
    shutil.copy2(run["dir"] / "program.elf", elf)
    tohost = int(run["tohost"], 16)
    original = runner.run_bounded
    answered = {}

    def answer(cmd, cwd, log, timeout_):
        if Path(cmd[0]).resolve() == DUT.resolve():
            expected = ["--seed=20261028", f"--max-cycles={max_cycles}", "+debug_disable=1", str(elf),
                        f"+tohost_addr={tohost:x}", f"+time_out={max_cycles}", "+cov_log"]
            if cmd[1:] != expected:
                raise ValueError(f"unexpected DUT command {cmd}")
            native_cmd = run["cmd"]  # what the shim ran: same binary, seed, cycle cap, ELF bytes and tohost
            if (Path(native_cmd[0]).resolve() != DUT.resolve() or native_cmd[1:3] != expected[:2]
                    or native_cmd[-2:] != expected[-2:] or run.get("elf_sha256") != sha(elf)
                    or int(run["tohost"], 16) != tohost):
                raise ValueError(f"archived native DUT run is not the common-runner DUT run: {native_cmd}")
            unpack(run["dir"], Path(cwd))
            if not (Path(cwd) / "dut.log").is_file():
                raise ValueError("archived DUT run has no dut.log")
            answered["dut"] = True
            return run["returncode"], "EXITED"
        return original(cmd, cwd, log, timeout_)
    # dut.log is created by unpack(); replay() opens it with open('x') only through run_bounded, which we answer.
    runner.run_bounded = answer
    try:
        result, hits, counts = wt.replay(adir, elf, tohost, SimpleNamespace(max_cycles=max_cycles, timeout=timeout),
                                         keys, "DATA")
    finally:
        runner.run_bounded = original
    if not answered:
        raise ValueError("DUT call was not answered from the archive")
    return result, hits, counts


def run_role(run):
    """Where in DRVFuzz's workflow the DUT run happened (from the iteration directory DRVFuzz ran it in)."""
    path = run.get("drvfuzz_run_dir") or ""
    if path.endswith("iter_000/CVA6"):
        return "PRIMARY"          # a newly generated program
    if "write_history_min" in path:
        return "REDUCTION"        # history minimization candidate
    if "write_replay" in path:
        return "REPLAY"           # write-difference replay
    return "ITERATION"            # the program after exception/write-difference removal rounds


def finding_dirs(out):
    """CVA6 run directories of iterations for which DRVFuzz wrote a difference report."""
    dirs = set()
    for report in (out / "native").glob("spike_cva6_rv64/*/**/report_0*_*removal.md"):
        dirs.add(str((report.parent / "CVA6").resolve()))
    for report in (out / "native").glob("spike_cva6_rv64/*/**/report_01_initial_failure.md"):
        dirs.add(str((report.parent / "CVA6").resolve()))
    return dirs


def validate(out, checkpoint, budget=None):
    """Credit native DUT runs on the coverage universe of `checkpoint` in time order, with the common validator.

    Replayed through the validator: every PRIMARY program, every run DRVFuzz reported a difference on (bug
    confirmation), and any other run that observes a bin still open at that point. A run that observes no open bin
    cannot add validated credit, so skipping it does not change coverage."""
    import fusiondv_orchestrate as orch
    import cva6_campaign_wt as wt
    keys, scope, obs, val, meta = orch.load_checkpoint(checkpoint)
    base_obs, base_val = set(obs), set(val)
    config = json.loads((out / "campaign_config.json").read_text())
    start = config["started"]
    budget = budget or config["budget_seconds"]
    reported = finding_dirs(out)
    vdir = out / "validation"
    vdir.mkdir(exist_ok=True)
    rows, events = [], [dict(type="start", t=0.0, observed=len(obs), validated=len(val), denominator=len(scope))]
    tick_all = time.monotonic()
    for i, run in enumerate(native_runs(out)):
        t = round(run["end"] - start, 3)
        role = run_role(run)
        reported_here = str(Path(run.get("drvfuzz_run_dir") or "/nonexistent").resolve()) in reported
        row = dict(index=i + 1, t=t, in_budget=t <= budget, role=role, reported_by_drvfuzz=reported_here,
                   dut_returncode=run["returncode"], dut_seconds=run.get("dut_seconds"), dir=str(run["dir"]),
                   drvfuzz_run_dir=run.get("drvfuzz_run_dir"), adapter=run.get("adapter"), new_validated=[],
                   new_observed=[], tohost=int(run["tohost"], 16) if run.get("tohost") else None)
        cov = run["dir"] / "logs/round1b/coverage_smoke.dat.gz"
        if not row["in_budget"]:
            row["status"] = "AFTER_BUDGET"
            rows.append(row)
            continue
        hits = set()
        if cov.is_file():
            isolated = wt.native(gzip.open(cov, "rb").read())
            if keys != {b: r[0] for b, r in isolated.items()}:
                raise ValueError("native coverage metadata differs from the checkpoint")
            hits = {b for b, r in isolated.items() if r[1] > 0} & scope
        row["native_observed_open"] = len(hits - val)
        if not (role == "PRIMARY" or reported_here or hits - val):
            row["status"] = "NO_OPEN_BIN_OBSERVED"
        else:
            adir = vdir / f"run_{i + 1:05d}"
            if adir.exists():
                shutil.rmtree(adir)  # re-validation of the same campaign: derived data only
            adir.mkdir()
            tick = time.monotonic()
            try:
                result, vhits, counts = replay_from_archive(adir, run, keys)
                new_obs, new_val, withheld = wt.credit_bins(scope, obs, val, counts, result["gate"] == "PASS_SCOPED",
                                                            result.get("oracle") or {})
                sigs = orch.signatures(adir, "DRVFUZZ", result, None)
                row.update(status="MEASURED" if result["dut_completed"] else "DUT_FAILED", gate=result["gate"],
                           blockers=result.get("gate_blockers"), new_observed=new_obs, new_validated=new_val,
                           deviation_ids=(result.get("deviation") or {}).get("deviation_ids"),
                           withheld_reasons=dict(collections.Counter(r for rs in withheld.values() for r in rs)),
                           signatures=[s["sig"] for s in sigs], validate_seconds=round(time.monotonic() - tick, 3),
                           oracle={k: dict(status=v.get("status"), first_mismatch=v.get("first_mismatch"))
                                   for k, v in (result.get("oracle") or {}).items()})
            except Exception as exc:  # noqa: BLE001 - recorded per run
                row.update(status="VALIDATION_ERROR", error=f"{type(exc).__name__}: {exc}"[:400])
            # triage_bench reads the testcase ELF here, as for Mode A attempts
            if (adir / "program.elf").is_file():
                (adir / "generator/generated").mkdir(parents=True, exist_ok=True)
                shutil.copy2(adir / "program.elf", adir / "generator/generated/program.elf")
            row["validation_dir"] = str(adir.relative_to(out))
            save(adir / "attempt.json", dict(row, backend="DRVFUZZ"))
            orch.compress_traces(adir)
        rows.append(row)
        events.append(dict(type="attempt", index=i + 1, round=i + 1, backend="DRVFUZZ", t=t, role=role,
                           seconds=run.get("dut_seconds"), status=row["status"], gate=row.get("gate"),
                           new_validated=row["new_validated"], new_observed=row["new_observed"],
                           cumulative=[len(obs), len(val)], reported_by_drvfuzz=reported_here))
    events.append(dict(type="stop", t=min(budget, events[-1]["t"]) if len(events) > 1 else 0.0,
                       stop=json.loads((out / "native_summary.json").read_text()).get("stop")
                       if (out / "native_summary.json").is_file() else None, final=[len(obs), len(val)]))
    in_budget = [r for r in rows if r["in_budget"]]
    summary = dict(checkpoint=checkpoint, start=[len(base_obs), len(base_val)], final=[len(obs), len(val)],
                   new_validated=sorted(val - base_val), new_observed=sorted(obs - base_obs),
                   native_runs=len(rows), runs_in_budget=len(in_budget),
                   roles=dict(collections.Counter(r["role"] for r in in_budget)),
                   replayed_through_validator=sum("validation_dir" in r for r in rows),
                   validation_errors=sum(r.get("status") == "VALIDATION_ERROR" for r in rows),
                   validation_seconds=round(time.monotonic() - tick_all, 3),
                   dut_seconds_in_budget=round(sum(r.get("dut_seconds") or 0 for r in in_budget), 3),
                   adapter=collections.Counter(), checkpoint_meta=meta)
    for r in rows:
        for k, v in (r.get("adapter") or {}).items():
            if isinstance(v, int):
                summary["adapter"][k] += v
        if (r.get("adapter") or {}).get("status") == "ERROR":
            summary["adapter"]["errors"] += 1
    summary["adapter"] = dict(summary["adapter"])
    save(out / "validation_rows.json", rows)
    save(out / "validation_summary.json", summary)
    write_view(out, config, summary, events, in_budget)
    return summary


def write_view(out, config, vsummary, events, in_budget):
    """summary.json / events.jsonl in the layout analyze_bench.py reads for Mode A campaigns."""
    native = json.loads((out / "native_summary.json").read_text()) if (out / "native_summary.json").is_file() else {}
    arm = "drvfuzz_native" + ("_guided" if config.get("guided") else "")
    with (out / "events.jsonl").open("w") as handle:
        for e in events:
            handle.write(json.dumps(e) + "\n")
    save(out / "summary.json", dict(
        arm=arm, mode="NATIVE_END_TO_END", checkpoint=config["checkpoint"], seed=config["seed"],
        stop=native.get("stop"), seconds=min(native.get("seconds", config["budget_seconds"]), config["budget_seconds"]),
        budget_seconds=config["budget_seconds"], start=vsummary["start"], final=vsummary["final"],
        final_at_budget=vsummary["final"], new_validated=vsummary["new_validated"],
        new_observed=vsummary["new_observed"], attempts=len(in_budget), attempts_in_budget=len(in_budget),
        primary_programs=vsummary["roles"].get("PRIMARY", 0), roles=vsummary["roles"], rounds=len(in_budget),
        agent_seconds=0, agent_cost_usd_list_price=0, validator_rejections=0, agent_calls=0,
        backend_counts=dict(DRVFUZZ=len(in_budget)),
        failed_attempts=sum(r.get("status") in ("DUT_FAILED", "VALIDATION_ERROR") for r in in_budget),
        voided_attempts=sum(r.get("gate") not in (None, "PASS_SCOPED") for r in in_budget),
        native_child_cpu_seconds=native.get("child_cpu_seconds"), dut_seconds_in_budget=vsummary["dut_seconds_in_budget"],
        validation_seconds=vsummary["validation_seconds"], replayed_through_validator=vsummary["replayed_through_validator"],
        adapter=vsummary["adapter"]))


# ---------------------------------------------------------------- native bug reports

def native_reports(out):
    """DRVFuzz's own findings: one entry per diff run that reported a divergence (report files written by DRVFuzz)."""
    found = []
    for run_dir in sorted((out / "native").glob("spike_cva6_rv64/*")):
        if not run_dir.is_dir():
            continue
        reports = sorted(p.relative_to(run_dir).as_posix() for p in run_dir.rglob("*.md")
                         if p.name not in ("execution_timings.md",))
        if not reports:
            continue
        stamp = run_dir.name.split("_")
        t = float(stamp[0]) + float(stamp[1]) / 1e9 if len(stamp) > 1 and stamp[0].isdigit() else None
        minimized = sorted(p.relative_to(run_dir).as_posix() for p in run_dir.rglob("final/testcase.json"))
        found.append(dict(run=run_dir.name, t_unix=t, reports=reports, minimized=minimized))
    return found


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    run = sub.add_parser("drvfuzz", help="run one DRVFuzz native (Mode B) campaign")
    run.add_argument("--checkpoint", choices=["E0", "R7"], required=True)
    run.add_argument("--seed", type=int, required=True)
    run.add_argument("--seconds", type=int, required=True)
    run.add_argument("--timeout", type=int, default=150, help="per-implementation timeout (s)")
    run.add_argument("--sdmodel-probability", type=float, default=0.5)
    run.add_argument("--guided", action="store_true", help="DRVFuzz --transition-guided (native feedback)")
    run.add_argument("--no-validate", action="store_true")
    run.add_argument("--out", type=Path, required=True)
    val = sub.add_parser("validate", help="credit a finished native campaign through the common validator")
    val.add_argument("out", type=Path)
    sub.add_parser("status", help="print the Mode B support status")
    args = ap.parse_args(argv)
    if args.cmd == "status":
        print(json.dumps(STATUS, indent=1))
        return 0
    if args.cmd == "drvfuzz":
        summary = run_drvfuzz_native(args)
        if not args.no_validate:
            v = validate(args.out.resolve(), args.checkpoint)
            summary.update(final=v["final"], start=v["start"], new_validated=len(v["new_validated"]),
                           validation_seconds=v["validation_seconds"])
            summary["native_findings"] = len(native_reports(args.out.resolve()))
            save(args.out.resolve() / "native_summary.json", summary)
        print(json.dumps(summary))
        return 0
    v = validate(args.out.resolve(), json.loads((args.out / "campaign_config.json").read_text())["checkpoint"])
    print(json.dumps({k: v[k] for k in ("start", "final", "native_runs", "replayed_through_validator",
                                        "validation_errors", "validation_seconds", "adapter")}))
    return 0


if __name__ == "__main__":
    sys.exit(main())
