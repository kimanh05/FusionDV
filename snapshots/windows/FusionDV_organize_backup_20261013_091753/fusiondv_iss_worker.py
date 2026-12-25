"""WSL-only RISC-V GCC + Spike worker. Input/output JSON via stdin/stdout.

This is an ISS-level directed-stimulus experiment. It is NOT a DUT coverage tool.
"""
import json
import re
import shutil
import subprocess
import sys
import traceback
from pathlib import Path

MASK = (1 << 64) - 1
MIN = 1 << 63
SPIKE_DEFAULT = Path.home() / "riscv-tools" / "install" / "bin" / "spike"
OUTPUT_ROOT = Path.home() / "fusiondv-iss-v03" / "runs"
KINDS = {
    "DIV_OVERFLOW", "DIV_BY_ZERO", "REM_OVERFLOW", "REM_BY_ZERO",
    "SLT_SIGNED", "SLTU_UNSIGNED", "LW_ADD_RAW", "ADD_BEQ_TAKEN_RAW",
}
RE_INST = re.compile(r"^core\s+0:\s+(0x[0-9a-fA-F]+)\s+\(0x[0-9a-fA-F]+\)\s+(.+)$")
RE_COMMIT = re.compile(r"^core\s+0:\s+\d+\s+(0x[0-9a-fA-F]+)\s+\(0x[0-9a-fA-F]+\)(?:\s+x(\d+)\s+(0x[0-9a-fA-F]+))?")

LINKER_SCRIPT = """ENTRY(_start)
PHDRS { text PT_LOAD FLAGS(5); data PT_LOAD FLAGS(6); }
SECTIONS {
  . = 0x80000000;
  .text : { *(.text) *(.text.*) } :text
  .rodata : { *(.rodata) *(.rodata.*) } :text
  . = ALIGN(4096);
  .data : { *(.data) *(.data.*) } :data
  .tohost : { *(.tohost) } :data
  .bss (NOLOAD) : { *(.bss) *(.bss.*) *(COMMON) } :data
}
"""


def unsigned(value):
    return value & MASK


def signed(value):
    value &= MASK
    return value - (1 << 64) if (value & MIN) else value


def semantics(op, a, b):
    """RV64 arithmetic (RISC-V signed DIV/REM truncates toward zero)."""
    a, b = unsigned(a), unsigned(b)
    if op == "slt":
        return int(signed(a) < signed(b))
    if op == "sltu":
        return int(a < b)
    if op not in {"div", "rem"}:
        raise ValueError(op)
    sa, sb = signed(a), signed(b)
    if sb == 0:
        return MASK if op == "div" else a
    if sa == -(1 << 63) and sb == -1:
        return MIN if op == "div" else 0
    q = abs(sa) // abs(sb)
    if (sa < 0) ^ (sb < 0):
        q = -q
    return unsigned(q if op == "div" else sa - q * sb)


def li(reg, val):
    # GAS expands a 64-bit immediate into one or more RV64 instructions.
    return f"    li {reg}, {signed(val)}"


def generate_assembly(kind, mode, seed):
    """Create independently executed RISC-V program for a selected goal.

    'explore' is a deliberately non-targeted NEGATIVE CONTROL, not an AI failure.
    A seed varies harmless setup instructions; it does not choose mock HIT/MISS.
    """
    if kind not in KINDS:
        raise ValueError("Unsupported kind: " + kind)
    if mode not in {"targeted", "explore"}:
        raise ValueError("Mode must be targeted or explore")
    if not isinstance(seed, int) or seed < 0 or seed > 10000000:
        raise ValueError("Invalid seed")

    noise = "    addi s4, s4, 1\n" * (seed % 4)
    preamble = [".section .text", ".globl _start", ".option norvc", ".option norelax", "_start:", "    li s4, 0"]
    body = []
    data = ""

    if kind in {"DIV_OVERFLOW", "DIV_BY_ZERO", "REM_OVERFLOW", "REM_BY_ZERO", "SLT_SIGNED", "SLTU_UNSIGNED"}:
        table = {
            "DIV_OVERFLOW": ("div", MIN, MASK),
            "DIV_BY_ZERO": ("div", 0x1234, 0),
            "REM_OVERFLOW": ("rem", MIN, MASK),
            "REM_BY_ZERO": ("rem", unsigned(-12345), 0),
            "SLT_SIGNED": ("slt", MIN, MIN - 1),
            "SLTU_UNSIGNED": ("sltu", MASK, 0),
        }
        op, a, b = table[kind]
        if mode == "explore":
            a, b = 19 + (seed % 7), 3
        body += [li("t0", a), li("t1", b), f"    {op} t2, t0, t1"]
    elif kind == "LW_ADD_RAW":
        # Instruction adjacency is an actual, trace-checked property.
        second = "    add t2, t0, t1" if mode == "targeted" else "    add t2, t1, t1"
        body += ["    la t3, payload", li("t1", 7), "    lw t0, 0(t3)", second]
        data = ".section .data\n.p2align 2\npayload: .word 0x12345678\n"
    elif kind == "ADD_BEQ_TAKEN_RAW":
        # BEQ immediately consumes the result of ADD. In explore mode it is not taken.
        body += [
            li("t1", 20), li("t2", 22), li("t3", 42 if mode == "targeted" else 43),
            "    add t0, t1, t2", "    beq t0, t3, taken", "    li t6, 77", "    j seq_end",
            "taken:", "    li t6, 11", "seq_end:", "    nop",
        ]

    tail = [
        "    li a0, 1", "    la t5, tohost", "    sd a0, 0(t5)",
        "1:", "    j 1b", "",
    ]
    tohost = """.section .tohost, "aw", @progbits
.p2align 6
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
"""
    return "\n".join(preamble) + "\n" + noise + "\n".join(body + tail) + "\n" + data + tohost


def parse_trace(text):
    """Track architectural registers at each executed instruction and its commits."""
    registers = {0: 0}
    events = []
    for line in text.splitlines():
        match = RE_INST.match(line)
        if match:
            events.append({
                "pc": int(match.group(1), 16),
                "asm": match.group(2).strip(),
                "before": dict(registers),
                "writes": {},
            })
            continue
        commit = RE_COMMIT.match(line)
        if commit and events:
            pc = int(commit.group(1), 16)
            if pc != events[-1]["pc"]:
                continue
            if commit.group(2) is not None:
                reg = int(commit.group(2))
                val = int(commit.group(3), 16)
                if reg != 0:
                    registers[reg] = val
                events[-1]["writes"][reg] = val
    return events


def find_opcode(events, opcode):
    for i, event in enumerate(events):
        if re.match(r"^" + re.escape(opcode) + r"\s+", event["asm"]):
            return i, event
    return None, None


def check_trace(kind, text):
    events = parse_trace(text)
    if not events:
        return {"status": "ERROR", "reason": "No instruction records", "coverage_hit": False, "oracle_pass": False}
    details = {}
    if kind in {"DIV_OVERFLOW", "DIV_BY_ZERO", "REM_OVERFLOW", "REM_BY_ZERO", "SLT_SIGNED", "SLTU_UNSIGNED"}:
        table = {
            "DIV_OVERFLOW": ("div", MIN, MASK),
            "DIV_BY_ZERO": ("div", 0x1234, 0),
            "REM_OVERFLOW": ("rem", MIN, MASK),
            "REM_BY_ZERO": ("rem", unsigned(-12345), 0),
            "SLT_SIGNED": ("slt", MIN, MIN - 1),
            "SLTU_UNSIGNED": ("sltu", MASK, 0),
        }
        op, want_a, want_b = table[kind]
        _, event = find_opcode(events, op)
        if event is None:
            return {"status": "MISS", "reason": f"No {op} executed", "coverage_hit": False, "oracle_pass": None}
        a, b = event["before"].get(5), event["before"].get(6)
        observed = event["writes"].get(7)
        reference = semantics(op, a, b) if a is not None and b is not None else None
        coverage_hit = a == want_a and b == want_b
        oracle_pass = observed == reference if reference is not None else None
        details = {"instruction": op, "pc": f"0x{event['pc']:016x}",
                   "rs1": f"0x{a:016x}" if a is not None else None,
                   "rs2": f"0x{b:016x}" if b is not None else None,
                   "rd": f"0x{observed:016x}" if observed is not None else None,
                   "expected_rd_isa": f"0x{reference:016x}" if reference is not None else None}
    elif kind == "LW_ADD_RAW":
        ilw, lw = find_opcode(events, "lw")
        ia, add = find_opcode(events, "add")
        if lw is None or add is None:
            return {"status": "MISS", "reason": "LW or ADD missing", "coverage_hit": False, "oracle_pass": None}
        adjacent = ia == ilw + 1 and add["pc"] == lw["pc"] + 4
        dependent = bool(re.match(r"^add\s+t2,\s*t0,\s*t1(?:\s|$)", add["asm"]))
        loaded = lw["writes"].get(5)
        add_value = add["writes"].get(7)
        if dependent:
            expected_add = unsigned(0x12345678 + add["before"].get(6, 0))
        else:
            expected_add = unsigned(add["before"].get(6, 0) * 2)
        coverage_hit = adjacent and dependent and loaded == 0x12345678
        oracle_pass = loaded == 0x12345678 and add_value == expected_add
        details = {"lw_pc": hex(lw["pc"]), "add_pc": hex(add["pc"]),
                   "adjacent": adjacent, "raw_dependency": dependent,
                   "loaded_value": hex(loaded) if loaded is not None else None,
                   "add_result": hex(add_value) if add_value is not None else None,
                   "expected_add_result": hex(expected_add)}
    elif kind == "ADD_BEQ_TAKEN_RAW":
        ia, add = find_opcode(events, "add")
        ib, beq = find_opcode(events, "beq")
        if add is None or beq is None:
            return {"status": "MISS", "reason": "ADD or BEQ missing", "coverage_hit": False, "oracle_pass": None}
        adjacent = ib == ia + 1 and beq["pc"] == add["pc"] + 4
        dependent = bool(re.match(r"^beq\s+t0,\s*t3,", beq["asm"]))
        taken = ib + 1 < len(events) and events[ib + 1]["pc"] != beq["pc"] + 4
        marker_events = [e for e in events if 31 in e["writes"]]
        marker = marker_events[-1]["writes"][31] if marker_events else None
        add_result = add["writes"].get(5)
        oracle_pass = add_result == 42 and (marker == (11 if taken else 77))
        coverage_hit = adjacent and dependent and taken and add_result == 42
        details = {"add_pc": hex(add["pc"]), "beq_pc": hex(beq["pc"]),
                   "adjacent": adjacent, "raw_dependency": dependent,
                   "branch_taken": taken, "marker": marker, "add_result": add_result}
    else:
        raise ValueError(kind)
    status = "HIT" if coverage_hit and oracle_pass is True else "FAIL" if oracle_pass is False else "MISS"
    return {"status": status, "coverage_hit": bool(coverage_hit), "oracle_pass": oracle_pass,
            "executed_instructions": len(events), **details}


def run_checked(command, timeout):
    try:
        return subprocess.run(command, capture_output=True, text=True, timeout=timeout, check=False)
    except subprocess.TimeoutExpired as exc:
        raise RuntimeError(f"Command timed out after {timeout}s: {command[0]}") from exc


def handle(request):
    kind = request["kind"]
    mode = request.get("mode", "targeted")
    seed = request.get("seed", 42)
    goal_id = request["goal_id"]
    run_id = request["run_id"]
    attempt = request["attempt"]
    if not all(re.fullmatch(r"[A-Za-z0-9_-]{1,60}", str(x)) for x in [kind, goal_id, run_id]):
        raise ValueError("Invalid identifier")
    if not isinstance(attempt, int) or not 1 <= attempt <= 10:
        raise ValueError("Invalid attempt")
    if not isinstance(seed, int):
        raise ValueError("Invalid seed")
    if kind not in KINDS:
        raise ValueError("Unknown goal kind: " + kind)
    spike = SPIKE_DEFAULT
    gcc = shutil.which("riscv64-unknown-elf-gcc")
    if not gcc or not spike.is_file():
        raise FileNotFoundError("Required RISC-V GCC or Spike executable not found")
    job_dir = OUTPUT_ROOT / run_id / goal_id / f"attempt_{attempt:02d}"
    job_dir.mkdir(parents=True, exist_ok=True)
    src, ld, elf, trace = (job_dir / x for x in ["program.S", "linker.ld", "program.elf", "commits.trace"])
    src.write_text(generate_assembly(kind, mode, seed), encoding="utf-8")
    ld.write_text(LINKER_SCRIPT, encoding="utf-8")
    trace.unlink(missing_ok=True)
    compilation = run_checked([
        gcc, "-march=rv64imac", "-mabi=lp64", "-mcmodel=medany",
        "-nostdlib", "-nostartfiles", f"-Wl,-T,{ld}", "-Wl,--no-relax",
        "-o", str(elf), str(src),
    ], timeout=30)
    if compilation.returncode:
        raise RuntimeError("GCC error: " + compilation.stderr[-3000:])
    execution = run_checked([
        str(spike), "--isa=rv64imac", "-l", "--log-commits",
        f"--log={trace}", str(elf),
    ], timeout=15)
    if execution.returncode:
        raise RuntimeError(f"Spike exit={execution.returncode}: {execution.stderr[-2000:]}")
    if not trace.is_file():
        raise RuntimeError("Spike commit trace not generated")
    checked = check_trace(kind, trace.read_text(encoding="utf-8", errors="replace"))
    return {"goal_id": goal_id, "goal_kind": kind, "mode": mode, "seed": seed,
            "execution_mode": "SPIKE_ISS", "spike_exit_code": execution.returncode,
            "program": str(src), "elf": str(elf), "trace_file": str(trace), **checked}


def main():
    try:
        request = json.load(sys.stdin)
        answer = handle(request)
        print(json.dumps(answer, ensure_ascii=False))
    except Exception as exc:
        print(json.dumps({"status": "ERROR", "execution_mode": "SPIKE_ISS",
                          "error": f"{type(exc).__name__}: {exc}"}, ensure_ascii=False))
        sys.exit(1)


if __name__ == "__main__":
    main()
