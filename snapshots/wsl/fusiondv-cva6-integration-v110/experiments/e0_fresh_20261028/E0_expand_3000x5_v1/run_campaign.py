#!/usr/bin/env python3
import csv
import hashlib
import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

import yaml

HOME = Path.home()
CVA6 = HOME / "riscv-tools/cva6-pulp-v1.0.0"
DV = CVA6 / "verif/sim/dv"
HARNESS = CVA6 / "work-ver-cov/Variane_testharness"

BASE = HOME / "fusiondv-cva6-integration-v110/experiments/e0_fresh_20261028"
OLD = BASE / "E0_expand_1000x3_v1"
ROOT = BASE / "E0_expand_3000x5_v1"

TESTS = [
    "riscv_floating_point_arithmetic_test",
    "riscv_non_compressed_instr_test",
    "riscv_arithmetic_basic_test",
    "riscv_no_fence_test",
]

INSTR_CNT = 3000
SEEDS_PER_TEST = 5

sys.path.insert(0, str(CVA6 / "tests/round1e"))
from cva6_verilator_bridge import read_covergroups


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def seed_for(index, number):
    return 2026106000 + (index + 1) * 10 + number


def save_text(path, content):
    Path(path).write_text(str(content) + "\n")


def execute(command, cwd, logfile, seconds):
    start = time.monotonic()
    with open(logfile, "w") as log:
        result = subprocess.run(
            [
                "timeout", "-s", "INT", "-k", "5s",
                f"{seconds}s", *map(str, command)
            ],
            cwd=cwd,
            stdout=log,
            stderr=subprocess.STDOUT,
            check=False,
        )
    elapsed = round(time.monotonic() - start, 2)
    return result.returncode, elapsed


def prepare():
    if not HARNESS.is_file():
        raise RuntimeError("Missing Verilator harness")

    old_manifest = json.loads(
        (BASE / "E0_local_supported_v1/manifest.json").read_text()
    )

    for file, expected in old_manifest["generator_hashes"].items():
        if sha(file) != expected:
            raise RuntimeError("Generator source changed: " + file)

    original = yaml.safe_load(
        (OLD / "testlist.yaml").read_text()
    )

    selected = []
    for name in TESTS:
        matches = [x for x in original if x.get("test") == name]
        if len(matches) != 1:
            raise RuntimeError("Missing test: " + name)

        item = dict(matches[0])
        tokens = str(item["gen_opts"]).split()

        if tokens.count("+instr_cnt=1000") != 1:
            raise RuntimeError("Unexpected instruction config: " + name)

        if "+num_of_sub_program=0" not in tokens:
            raise RuntimeError("Unexpected subprogram config: " + name)

        tokens = [
            "+instr_cnt=3000" if t == "+instr_cnt=1000" else t
            for t in tokens
        ]

        item["gen_opts"] = " ".join(tokens)
        item["iterations"] = 1
        selected.append(item)

    testlist = ROOT / "testlist.yaml"
    if testlist.exists():
        if yaml.safe_load(testlist.read_text()) != selected:
            raise RuntimeError("Existing testlist differs")
    else:
        testlist.write_text(
            yaml.safe_dump(selected, sort_keys=False)
        )

    manifest = {
        "name": "E0_expand_3000x5_v1",
        "parent": str(OLD),
        "instr_cnt": INSTR_CNT,
        "subprograms": 0,
        "seeds_per_test": SEEDS_PER_TEST,
        "tests": TESTS,
        "generator_hashes": old_manifest["generator_hashes"],
        "old_e0_union_sha256": sha(OLD / "e0_union_bins.txt"),
    }

    manifest_path = ROOT / "manifest.json"
    if manifest_path.exists():
        if json.loads(manifest_path.read_text()) != manifest:
            raise RuntimeError("Existing manifest differs")
    else:
        manifest_path.write_text(json.dumps(manifest, indent=2))

    previous = {
        x.strip()
        for x in (OLD / "e0_union_bins.txt").read_text().splitlines()
        if x.strip()
    }

    if len(previous) != 595:
        raise RuntimeError(
            f"Expected 595 initial bins; found {len(previous)}"
        )

    reference = read_covergroups(
        BASE / "E0_local_supported_v1"
        / "riscv_arithmetic_basic_test/rtl/logs/round1b/coverage_smoke.dat"
    )

    if len(reference) != 2275 or not previous <= set(reference):
        raise RuntimeError("Coverage universe mismatch")

    return previous, set(reference)


def update_report(initial, universe):
    union = set(initial)
    rows = []

    for i, name in enumerate(TESTS):
        for number in range(1, SEEDS_PER_TEST + 1):
            seed = seed_for(i, number)
            out = ROOT / name / f"seed_{seed}"

            status_file = out / "status.txt"
            status = (
                status_file.read_text().strip()
                if status_file.is_file() else "NOT_STARTED"
            )

            standalone = 0
            added = 0
            deviations = ""

            if status == "RTL_TOHOST_OK_NEEDS_SPIKE":
                coverage = (
                    out / "rtl/logs/round1b/coverage_smoke.dat"
                )

                data = read_covergroups(coverage)

                if set(data) != universe:
                    raise RuntimeError(
                        f"Coverage universe changed: {name}/{seed}"
                    )

                hits = {k for k, v in data.items() if v > 0}
                new = hits - union

                standalone = len(hits)
                added = len(new)
                union.update(new)

                (out / "new_bins.txt").write_text(
                    "\n".join(sorted(new)) + "\n"
                )

                log = (out / "rtl/rtl.log").read_text(
                    errors="replace"
                )
                deviations = ",".join(sorted(set(
                    re.findall(r"DEV_\d+_[A-Z0-9_]+", log)
                )))

            rows.append({
                "test": name,
                "seed": seed,
                "status": status,
                "standalone_hit": standalone,
                "new_bins": added,
                "cumulative_e0": len(union),
                "deviations": deviations,
            })

    tmp_csv = ROOT / "summary.csv.tmp"
    with tmp_csv.open("w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=rows[0].keys())
        writer.writeheader()
        writer.writerows(rows)

    tmp_csv.replace(ROOT / "summary.csv")

    tmp_union = ROOT / "e0_union_bins.txt.tmp"
    tmp_union.write_text("\n".join(sorted(union)) + "\n")
    tmp_union.replace(ROOT / "e0_union_bins.txt")

    print(
        f"[COVERAGE] {len(union)}/2275 "
        f"({len(union)/2275*100:.2f}%) "
        f"| NEW={len(union)-len(initial)}",
        flush=True,
    )

    return len(union)


def run_one(i, name, number, initial, universe):
    seed = seed_for(i, number)
    out = ROOT / name / f"seed_{seed}"
    gen = out / "generated"
    rtl = out / "rtl"

    status_file = out / "status.txt"

    if status_file.exists():
        print(
            f"[SKIP] {name} seed={seed}: "
            f"{status_file.read_text().strip()}",
            flush=True,
        )
        return

    out.mkdir(parents=True, exist_ok=True)
    save_text(out / "seed.txt", seed)
    save_text(status_file, "RUNNING")

    print(f"\n{'='*60}", flush=True)
    print(f"[RUN] {name} | SEED={seed} | INSTR=3000", flush=True)

    status = "SCRIPT_ERROR"

    try:
        common = [
            sys.executable, "-u", "run.py",
            "--target", "rv64imafdc",
            "--simulator", "pyflow",
            "--testlist", str(ROOT / "testlist.yaml"),
            "--test", name,
            "--iterations", "1",
        ]

        print("  GENERATE...", flush=True)
        rc, sec = execute(
            common + [
                "--start_seed", str(seed),
                "--steps", "gen",
                "--gen_timeout", "240",
                "--output", str(gen),
            ],
            DV, out / "generate.log", 320,
        )

        asm = gen / "asm_test" / f"{name}_0.S"

        if rc != 0 or not asm.is_file():
            status = f"GEN_FAILED_RC_{rc}"
        else:
            print(f"  GEN OK ({sec}s)", flush=True)
            print("  COMPILE...", flush=True)

            rc, sec = execute(
                common + [
                    "--steps", "gcc_compile",
                    "--output", str(gen),
                ],
                DV, out / "compile.log", 180,
            )

            elf = gen / "asm_test" / f"{name}_0.o"

            if rc != 0 or not elf.is_file():
                status = f"COMPILE_FAILED_RC_{rc}"
            else:
                print(f"  COMPILE OK ({sec}s)", flush=True)

                nm = subprocess.check_output(
                    ["riscv64-unknown-elf-nm", str(elf)],
                    text=True,
                )

                tohost = None
                for line in nm.splitlines():
                    parts = line.split()
                    if len(parts) == 3 and parts[2] == "tohost":
                        tohost = "0x" + parts[0]
                        break

                if not tohost:
                    status = "TOHOST_MISSING"
                else:
                    save_text(out / "asm.sha256", sha(asm))
                    save_text(out / "elf.sha256", sha(elf))

                    print("  RTL...", flush=True)

                    (rtl / "logs/round1b").mkdir(
                        parents=True, exist_ok=True
                    )

                    rc, sec = execute(
                        [
                            str(HARNESS),
                            "--max-cycles=350000",
                            str(elf),
                            f"+tohost_addr={tohost}",
                        ],
                        rtl, rtl / "rtl.log", 300,
                    )

                    rtl_log = (rtl / "rtl.log").read_text(
                        errors="replace"
                    )

                    cov = rtl / "logs/round1b/coverage_smoke.dat"
                    trace = rtl / "trace_rvfi_hart_00.dasm"

                    if (
                        rc == 0
                        and "*** SUCCESS *** (tohost = 0)" in rtl_log
                        and cov.is_file()
                        and cov.stat().st_size > 0
                        and trace.is_file()
                        and trace.stat().st_size > 0
                    ):
                        status = "RTL_TOHOST_OK_NEEDS_SPIKE"
                        save_text(out / "coverage.sha256", sha(cov))
                    else:
                        status = f"RTL_FAILED_RC_{rc}"

                    print(f"  RTL finished ({sec}s)", flush=True)

    except Exception as exc:
        status = "SCRIPT_ERROR"
        print(f"  ERROR: {exc!r}", flush=True)

    finally:
        save_text(status_file, status)
        print(f"  STATUS: {status}", flush=True)
        update_report(initial, universe)


def main():
    ROOT.mkdir(parents=True, exist_ok=True)

    initial, universe = prepare()

    print("=== E0 EXPANSION 3000 x 5 ===", flush=True)
    print("BASELINE: 595/2275", flush=True)
    print("TESTS: 4 x 5 = 20 RTL attempts", flush=True)
    print("SUBPROGRAM: 0", flush=True)
    print("NO ROUND1G / PREFLIGHT", flush=True)

    update_report(initial, universe)

    for i, name in enumerate(TESTS):
        for number in range(1, SEEDS_PER_TEST + 1):
            run_one(i, name, number, initial, universe)

    final = update_report(initial, universe)

    print("\n=== CAMPAIGN COMPLETED ===", flush=True)
    print("E0 INITIAL: 595/2275", flush=True)
    print("EXPANSION NEW BINS:", final - 595, flush=True)
    print(f"E0 OBSERVED TOTAL: {final}/2275", flush=True)
    print(f"E0 OBSERVED %: {final/2275*100:.2f}", flush=True)
    print("SPIKE VALIDATION: PENDING", flush=True)
    print("REPORT:", ROOT / "summary.csv", flush=True)


if __name__ == "__main__":
    main()
