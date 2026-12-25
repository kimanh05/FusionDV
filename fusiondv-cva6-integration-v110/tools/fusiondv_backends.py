"""Backend adapters for FusionDV multi-backend orchestration.

Every adapter runs the backend's own generation algorithm. A planner's knobs are
validated against configs/backend_capabilities.json and then passed to the tool through
its real interface: DRVFuzz CLI flags and TOML keys, the Cascade descriptor, or a
registered BMC proxy target. Each attempt records the exact argv/env/config that ran,
plus the tool's own echo of that configuration, so a test can prove the decision reached
the backend.
"""
import hashlib
import json
import os
import random
import re
import shutil
import subprocess
import time
import tomllib
from pathlib import Path

import cva6_generators_v116 as generators
from fusiondv_release_paths import ROOT, TOOLS, runtime_profile

REGISTRY_PATH = ROOT / "configs/backend_capabilities.json"
DRVFUZZ, CASCADE, BMC, RISCV_DV = "DRVFUZZ", "CASCADE", "BMC_PROXY", "RISCV_DV"
ACTION = {DRVFUZZ: generators.DATA, CASCADE: generators.SEQUENCE, BMC: generators.STATE,
          RISCV_DV: "RISCV_DV_REFERENCE"}
DRV_PROFILES = {
    "GENERAL": ROOT / "configs/cva6_runner_profiles_v114.json",
    "FP_CONVERSIONS": ROOT / "configs/cva6_runner_profiles_wt_fp_r3.json",
}
HANDOFF_V2 = ROOT / "tools/cascade_cva6_handoff_v2.py"
RISCV_DV_ROOT = Path.home() / "riscv-tools/riscv-dv"  # external tool, used only by the reference arm
RISCV_DV_PYTHON = Path.home() / "riscv-tools/dvvenv/bin/python3"
# The five tests behind the E0 riscv-dv ELFs; riscv_rand_instr_test fails in PyFlow on this install.
RISCV_DV_TESTS = ("riscv_arithmetic_basic_test", "riscv_floating_point_arithmetic_test", "riscv_non_compressed_instr_test",
                  "riscv_no_fence_test", "riscv_illegal_instr_test")


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def load_registry(path=REGISTRY_PATH):
    record = json.loads(Path(path).read_text())
    if record.get("schema") != "fusiondv.backend_capabilities.v1":
        raise ValueError("Unknown capability registry schema")
    return record["backends"], sha(path)


def seed_for(campaign_seed, backend, index):
    """Explicit seed schedule: depends only on the campaign seed, backend and attempt index.

    Arms that run the same backend for the k-th time get the same seed (common random numbers).
    """
    digest = hashlib.sha256(f"fusiondv-bench-v1:{campaign_seed}:{backend}:{index}".encode()).hexdigest()
    return 1 + int(digest[:8], 16) % 2147483646


class KnobError(ValueError):
    """A planner asked for a knob value the backend does not support."""


def validate_knobs(backend, knobs, registry, bmc_targets=()):
    """Return normalized knobs, or raise KnobError naming the unsupported field."""
    spec = registry[backend]["knobs"]
    if not isinstance(knobs, dict):
        raise KnobError("knobs must be an object")
    unknown = set(knobs) - set(spec)
    if unknown:
        raise KnobError(f"{backend} does not support knob(s) {sorted(unknown)}; supported: {sorted(spec)}")
    out = {}
    for name, value in knobs.items():
        rule = spec[name]
        kind = rule["type"]
        if kind == "enum":
            choices = list(bmc_targets) if backend == BMC and name == "target" else rule["choices"]
            if value not in choices:
                raise KnobError(f"{backend}.{name}={value!r} not in {choices}")
        elif kind == "bool":
            if not isinstance(value, bool):
                raise KnobError(f"{backend}.{name} must be a boolean")
        elif kind == "float":
            if isinstance(value, bool) or not isinstance(value, (int, float)) or not rule["min"] <= value <= rule["max"]:
                raise KnobError(f"{backend}.{name} must be a number in [{rule['min']}, {rule['max']}]")
            value = float(value)
        elif kind in ("int", "int_or_null"):
            if kind == "int_or_null" and value in (None, 0):
                value = None
            elif isinstance(value, bool) or not isinstance(value, int) or not rule["min"] <= value <= rule["max"]:
                raise KnobError(f"{backend}.{name} must be an integer in [{rule['min']}, {rule['max']}]"
                                + (" or 0/null" if kind == "int_or_null" else ""))
        elif kind == "subset":
            if not isinstance(value, list) or not set(value) <= set(rule["choices"]) or len(set(value)) != len(value):
                raise KnobError(f"{backend}.{name} must be a subset of {rule['choices']}")
            value = sorted(value)
        out[name] = value
    if backend == DRVFUZZ and "insts_per_extension" in out:
        limit = spec["insts_per_extension"].get("max_by_profile", {}).get(out.get("profile", "GENERAL"))
        if limit and out["insts_per_extension"] > limit:
            raise KnobError(f"DRVFUZZ.insts_per_extension <= {limit} for profile {out.get('profile', 'GENERAL')} "
                            "(CVA6 port memory layout keeps .text below 0x80001000)")
    if backend == DRVFUZZ and "csr_groups" in out and out.get("profile") == "FP_CONVERSIONS":
        raise KnobError("DRVFUZZ.csr_groups has no effect with profile FP_CONVERSIONS (the post-filter drops all Zicsr "
                        "instructions); omit it")
    if backend == DRVFUZZ and "sdmodel_probability" in out and out.get("sdmodel") is False:
        raise KnobError("DRVFUZZ.sdmodel_probability requires sdmodel=true")
    if backend == BMC and "target" not in out and not bmc_targets:
        raise KnobError("BMC_PROXY has no available target at this checkpoint")
    return out


def resolve_knobs(backend, knobs, rng, bmc_targets=()):
    """Fill knobs the planner left out. DRVFuzz uses its FusionDV base profile values; Cascade draws
    the missing descriptor fields the way upstream fuzzdesign does (gen_new_test_instance)."""
    full = dict(knobs)
    sampled = []
    if backend == DRVFUZZ:
        full.setdefault("profile", "GENERAL")
        full.setdefault("sdmodel", True)
        if full["sdmodel"]:
            full.setdefault("sdmodel_probability", 0.5)
        # Omitted TOML knobs keep the pinned base profile values (None = leave the base TOML key unchanged).
        full.setdefault("insts_per_extension", None)
        full.setdefault("csr_groups", None)
    elif backend == CASCADE:
        if "memsize" not in full:
            full["memsize"] = rng.randrange(1 << 15, 1 << 20)
            sampled.append("memsize")
        full.setdefault("max_num_instructions", None)
        if "nmax_bbs" not in full:
            if full["max_num_instructions"] is None:
                full["nmax_bbs"] = rng.randrange(20, 100)
                sampled.append("nmax_bbs")
            else:
                full["nmax_bbs"] = None  # upstream: the instruction cap binds (fuzzdesigntiming.py:88-89)
        # Privileged generation needs Cascade's own design profiling (see registry), so it stays off.
        full["authorize_privileges"] = False
        full.setdefault("no_dependency_bias", False)
    elif backend == BMC:
        if "target" not in full:
            if not bmc_targets:
                raise KnobError("BMC_PROXY has no available target")
            full["target"] = sorted(bmc_targets)[0]
    return full, sampled


# ---------------------------------------------------------------- DRVFuzz

def drvfuzz_profile(name):
    value = runtime_profile(json.loads(DRV_PROFILES[name].read_text()))
    for field in ("binary", "config"):
        if sha(value[field]) != value[field + "_sha256"]:
            raise ValueError(f"DRVFuzz {name} {field} pin mismatch")
    return value


def drvfuzz_toml(base_text, knobs):
    """Derive the round TOML from the pinned base by changing only knob-mapped keys; None keeps the base value."""
    text = base_text
    n = knobs.get("insts_per_extension")
    if n is not None:
        # Only the uncommented header; the base files also carry a commented-out alternative.
        block = re.compile(r"^\[testcase_config\.extension_inst_scaling\]\s*\n(?:[^\[\n].*\n?|\n)*", re.M)
        if len(block.findall(text)) != 1:
            raise ValueError("Base TOML must have exactly one active extension_inst_scaling block")
        text = block.sub(f"[testcase_config.extension_inst_scaling]\nmultiplier = 1.0\nmin_insts = {n}\nmax_insts = {n}\n", text)
    groups = knobs.get("csr_groups")
    if groups is not None:
        for group in ("machine", "floating", "debug"):
            key = f"enable_{group}_csrs"
            value = "true" if group in groups else "false"
            text, count = re.subn(rf"^{key}\s*=\s*(true|false)\s*$", f"{key} = {value}", text, flags=re.M)
            if count != 1:
                raise ValueError(f"Base TOML must set {key} once")
    parsed = tomllib.loads(text)["testcase_config"]
    base = tomllib.loads(base_text)["testcase_config"]
    scaling = parsed["extension_inst_scaling"]
    csr = parsed["random_config"]["csr_config"]
    if n is not None and scaling != dict(multiplier=1.0, min_insts=n, max_insts=n):
        raise ValueError("Derived DRVFuzz TOML does not express insts_per_extension")
    if n is None and scaling != base["extension_inst_scaling"]:
        raise ValueError("Derived DRVFuzz TOML changed the base scaling")
    if groups is not None and any(csr[f"enable_{g}_csrs"] != (g in groups) for g in ("machine", "floating", "debug")):
        raise ValueError("Derived DRVFuzz TOML does not express csr_groups")
    return text


def drvfuzz_command(gen_dir, knobs):
    profile = drvfuzz_profile(knobs["profile"])
    toml_text = drvfuzz_toml(Path(profile["config"]).read_text(), knobs)
    config = gen_dir / "drvfuzz_config.toml"
    config.write_text(toml_text)
    argv = [profile["binary"], "generate", "--config", str(config), "--riscv-impl", "cva6", "--isa", "rv64",
            "--run-dir", str(gen_dir / "generated")]
    if knobs["sdmodel"]:
        argv += ["--sdmodel", "--sdmodel-probability", repr(knobs["sdmodel_probability"])]
    return argv, Path(profile["binary"]).parents[2], dict(
        binary_sha256=profile["binary_sha256"], base_config=profile["config"],
        base_config_sha256=profile["config_sha256"], round_config_sha256=sha(config))


def drvfuzz_echo(testcase):
    """DRVFuzz writes its effective config into testcase.json; extract the knob-relevant part."""
    cfg = testcase["config"]
    csr = cfg["random_config"]["csr_config"]
    test_lines = testcase["test_insts"]
    lines = next(iter(test_lines.values()))["lines"] if isinstance(test_lines, dict) else test_lines
    return dict(data_sensitive_mode=cfg["data_sensitive_mode"],
                data_sensitive_probability=cfg["data_sensitive_probability"],
                extension_inst_scaling=cfg.get("extension_inst_scaling"),
                fp_conversions_only=cfg["random_config"].get("fp_conversions_only", False),
                csr_groups=sorted(g for g in ("machine", "floating", "debug") if csr[f"enable_{g}_csrs"]),
                test_instruction_lines=len(lines))


# ---------------------------------------------------------------- Cascade

def cascade_profile():
    path, value = generators.preflight(generators.SEQUENCE)  # pins upstream Cascade sources, venv, Spike
    return value


def cascade_command(gen_dir, knobs, seed):
    value = cascade_profile()
    meta = Path(value["root"])
    data = gen_dir.resolve() / "cascade"
    env = os.environ.copy()
    env.update(CASCADE_ENV_SOURCED="yes", CASCADE_META_ROOT=str(meta),
               CASCADE_DESIGN_PROCESSING_ROOT=str(meta / "design-processing"),
               CASCADE_DATADIR=str(data), CASCADE_PATH_TO_FIGURES=str(data / "figures"),
               CASCADE_RISCV_BITWIDTH="64", CASCADE_GCC="riscv64-unknown-elf-gcc",
               CASCADE_OBJDUMP="riscv64-unknown-elf-objdump", PYTHONPATH=str(meta / "fuzzer"),
               FUSIONDV_CASCADE_SEED=str(seed), FUSIONDV_CASCADE_MEMSIZE=str(knobs["memsize"]),
               FUSIONDV_CASCADE_NMAX_BBS="" if knobs["nmax_bbs"] is None else str(knobs["nmax_bbs"]),
               FUSIONDV_CASCADE_AUTHORIZE_PRIVILEGES="1" if knobs["authorize_privileges"] else "0",
               FUSIONDV_CASCADE_MAX_INSTRUCTIONS="" if knobs["max_num_instructions"] is None
               else str(knobs["max_num_instructions"]),
               FUSIONDV_CASCADE_NO_DEPENDENCY_BIAS="1" if knobs["no_dependency_bias"] else "0")
    env["PATH"] = str(Path(value["spike"]).parent) + os.pathsep + env["PATH"]
    argv = [value["python"], str(HANDOFF_V2)]
    applied_env = {k: env[k] for k in env if k.startswith("FUSIONDV_CASCADE_")}
    return argv, meta, env, dict(handoff_sha256=sha(HANDOFF_V2), env=applied_env, spike=value["spike"])


def cascade_finish(gen_dir, seed):
    source = gen_dir / "cascade" / f"cascade_cva6_seed{seed}_handoff_v2.elf"
    if source.is_symlink() or not source.is_file():
        raise ValueError("missing Cascade ELF")
    metadata = json.loads(source.with_suffix(".json").read_text())
    out = gen_dir / "generated"
    out.mkdir()
    elf = out / "program.elf"
    shutil.copy2(source, elf)
    dis = subprocess.run(["riscv64-unknown-elf-objdump", "-d", str(elf)], capture_output=True, text=True,
                         check=True, timeout=30)
    (out / "program.S").write_text("# Disassembly of Cascade machine code; not assembly source\n" + dis.stdout)
    spike = cascade_profile()["spike"]
    cmd = [spike, "--isa=rv64gc", "--pc=0x80000000", str(elf.resolve())]
    with (gen_dir / "spike_handoff.log").open("x") as log:
        proc = subprocess.run(cmd, stdout=log, stderr=subprocess.STDOUT, timeout=60)
    if proc.returncode != 0:
        raise ValueError(f"patched ELF Spike failed: {proc.returncode}")
    (out / "testcase.json").write_text(json.dumps(dict(backend="Cascade", seed=seed, metadata=metadata), indent=1))
    return elf, metadata


# ---------------------------------------------------------------- riscv-dv (reference arm only)

def riscvdv_command(gen_dir, test, seed):
    if test not in RISCV_DV_TESTS:
        raise KnobError(f"unknown riscv-dv test {test}")
    root = RISCV_DV_ROOT
    argv = [str(RISCV_DV_PYTHON), str(root / "run.py"), "--target", "rv64imafdc", "--isa", "rv64imafdc",
            "--mabi", "lp64d", "--simulator", "pyflow", "--test", test, "--iterations", "1",
            "--seed", str(seed), "--steps", "gen,gcc_compile", "--output", str(gen_dir / "pyflow")]
    env = os.environ.copy()
    env.update(PATH=str(RISCV_DV_PYTHON.parent) + ":" + env.get("PATH", ""),
               RISCV_GCC="/usr/bin/riscv64-unknown-elf-gcc", RISCV_OBJCOPY="/usr/bin/riscv64-unknown-elf-objcopy")
    return argv, root, env


def generic_elf_check(elf):
    data = elf.read_bytes()
    if data[:6] != b"\x7fELF\x02\x01" or int.from_bytes(data[18:20], "little") != 243:
        raise ValueError("expected little-endian ELF64 RISC-V")
    entry = int.from_bytes(data[24:32], "little")
    nm = subprocess.run(["riscv64-unknown-elf-nm", str(elf)], capture_output=True, text=True, check=True, timeout=15).stdout
    found = re.findall(r"^([0-9a-fA-F]+)\s+\w\s+tohost$", nm, re.M)
    readelf = subprocess.run(["riscv64-unknown-elf-readelf", "-l", str(elf)], capture_output=True, text=True,
                             check=True, timeout=15).stdout
    if entry != 0x80000000 or len(found) != 1 or "LOAD" not in readelf:
        raise ValueError("ELF entry/tohost/load layout not supported by the WT harness")
    return int(found[0], 16)


# ---------------------------------------------------------------- common runner

def run_logged(argv, cwd, env, log, timeout):
    """Run one generator process group; return (returncode, status, wall_s, child_cpu_s)."""
    import resource
    before = resource.getrusage(resource.RUSAGE_CHILDREN)
    tick = time.monotonic()
    with open(log, "x") as handle:
        proc = subprocess.Popen(argv, cwd=cwd, env=env, stdout=handle, stderr=subprocess.STDOUT, start_new_session=True)
        try:
            rc, status = proc.wait(timeout=timeout), "EXITED"
        except subprocess.TimeoutExpired:
            import signal
            os.killpg(proc.pid, signal.SIGKILL)
            proc.wait()
            rc, status = proc.returncode, "TIMEOUT"
    after = resource.getrusage(resource.RUSAGE_CHILDREN)
    cpu = (after.ru_utime - before.ru_utime) + (after.ru_stime - before.ru_stime)
    return rc, status, round(time.monotonic() - tick, 3), round(cpu, 3)


def generate(backend, gen_dir, knobs, seed, round_name, timeout):
    """Generate one testcase with the backend's own algorithm.

    Returns dict(elf, tohost, action, target, applied, gen_seconds, gen_cpu_seconds).
    """
    gen_dir.mkdir(parents=True)
    if backend == DRVFUZZ:
        argv, cwd, pins = drvfuzz_command(gen_dir, knobs)
        rc, status, wall, cpu = run_logged(argv, cwd, os.environ.copy(), gen_dir / "generate.log", timeout)
        if rc or status != "EXITED":
            raise ValueError(f"DRVFuzz generate failed: {status} rc={rc}")
        out = gen_dir / "generated"
        testcase = json.loads((out / "testcase.json").read_text())
        elf = out / "program.elf"
        # The DRVFuzz CVA6 port keeps .text below 0x80001000 (tohost) because test data lives from 0x80002000
        # (impls/cva6/config.rs:95-115). Larger programs would overlap it, so the pinned layout check stays.
        tohost = generators.elf_check(elf, generators.DATA)["tohost"]
        applied = dict(argv=argv, cwd=str(cwd), **pins, tool_echo=drvfuzz_echo(testcase), seed="UNSUPPORTED",
                       tohost=hex(tohost))
        return dict(elf=elf, tohost=tohost, action=ACTION[backend], target=None, applied=applied,
                    gen_seconds=wall, gen_cpu_seconds=cpu)
    if backend == CASCADE:
        argv, cwd, env, pins = cascade_command(gen_dir, knobs, seed)
        rc, status, wall, cpu = run_logged(argv, cwd, env, gen_dir / "generate.log", timeout)
        if rc or status != "EXITED":
            raise ValueError(f"Cascade generation failed: {status} rc={rc}")
        tick = time.monotonic()
        elf, metadata = cascade_finish(gen_dir, seed)
        tohost = generators.elf_check(elf, generators.SEQUENCE)["tohost"]
        applied = dict(argv=argv, cwd=str(cwd), **pins, tool_echo=dict(
            seed=metadata["seed"], memory_size=metadata["memory_size"], basic_block_limit=metadata["basic_block_limit"],
            authorize_privileges=metadata["authorize_privileges"], max_num_instructions=metadata["max_num_instructions"],
            no_dependency_bias=metadata["no_dependency_bias"], generated_basic_blocks=metadata["generated_basic_blocks"],
            generated_instructions=metadata["generated_instructions"],
            instruction_cap_reached=(metadata["max_num_instructions"] is not None
                                     and metadata["generated_instructions"] >= metadata["max_num_instructions"])))
        return dict(elf=elf, tohost=tohost, action=ACTION[backend], target=None, applied=applied,
                    gen_seconds=round(wall + time.monotonic() - tick, 3), gen_cpu_seconds=cpu)
    if backend == BMC:
        import cva6_state_proxy_v120 as state
        target = knobs["target"]
        # The proxy hashes its plan file to pick a search window. This plan holds only the target,
        # round and campaign seed, so the window never depends on planner text.
        plan = dict(decision=dict(action_id=generators.STATE), candidates=[state.candidate(None, target)],
                    state_binding=state.binding(target, wt=True), requested_goal="STATE",
                    resume_binding=dict(round=round_name), benchmark_seed=seed)
        plan_path = gen_dir.parent / "bmc_plan.json"
        plan_path.write_text(json.dumps(plan, indent=1))
        import resource
        before = resource.getrusage(resource.RUSAGE_CHILDREN)
        tick = time.monotonic()
        info = state.generate(gen_dir, plan_path, round_name, timeout, True)
        state.validate_manifest(gen_dir, plan)
        after = resource.getrusage(resource.RUSAGE_CHILDREN)
        elf = gen_dir / "generated/program.elf"
        tohost = generators.elf_check(elf, generators.STATE)["tohost"]
        applied = dict(plan=str(plan_path), plan_sha256=sha(plan_path), target=target, bounds=info["bounds"],
                       tool_echo=json.loads((gen_dir / "generated/testcase.json").read_text()), seed=seed,
                       seed_use="campaign seed enters the deterministic plan file the proxy hashes for its search window")
        cpu = (after.ru_utime - before.ru_utime) + (after.ru_stime - before.ru_stime)
        return dict(elf=elf, tohost=tohost, action=ACTION[backend], target=target, applied=applied,
                    gen_seconds=round(time.monotonic() - tick, 3), gen_cpu_seconds=round(cpu, 3))
    if backend == RISCV_DV:
        test = knobs["test"]
        argv, cwd, env = riscvdv_command(gen_dir, test, seed)
        rc, status, wall, cpu = run_logged(argv, cwd, env, gen_dir / "generate.log", timeout)
        elf = gen_dir / f"pyflow/asm_test/{test}_0.o"
        if rc or status != "EXITED" or not elf.is_file():
            raise ValueError(f"riscv-dv generation failed: {status} rc={rc}")
        tohost = generic_elf_check(elf)
        applied = dict(argv=argv, cwd=str(cwd), test=test, seed=seed)
        return dict(elf=elf, tohost=tohost, action=ACTION[backend], target=None, applied=applied,
                    gen_seconds=wall, gen_cpu_seconds=cpu)
    raise KnobError(f"unknown backend {backend}")


def bmc_available(open_bins):
    """Registered, auto-eligible, preflight-passing proxy targets that are still open."""
    import cva6_state_proxy_v120 as state
    available, rejected = [], {}
    for target, prop in sorted(state.PROPERTIES.items()):
        if not getattr(prop, "auto_eligible", True):
            rejected[target] = "diagnostic-only property (known RTL issue)"
            continue
        if target not in open_bins:
            rejected[target] = "already validated at this checkpoint"
            continue
        try:
            state.preflight(True, target)
        except (ValueError, OSError) as exc:
            rejected[target] = f"preflight failed: {exc}"
            continue
        available.append(target)
    return available, rejected


def rng_for(campaign_seed, backend, index):
    return random.Random(seed_for(campaign_seed, backend + ":knobs", index))
