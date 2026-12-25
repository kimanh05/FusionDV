
import json
import re
import subprocess
import sys
from pathlib import Path

# ==========================================
# CONFIGURATION
# ==========================================

BASE_DIR = Path.home() / "fusiondv-spike"
SPIKE = Path.home() / "riscv-tools/install/bin/spike"

SOURCE = BASE_DIR / "div_overflow.S"
LINKER = BASE_DIR / "linker.ld"
ELF = BASE_DIR / "div_overflow.elf"
TRACE = BASE_DIR / "div_overflow_adapter.trace"

GOAL_ID = "G001"

INT_MIN = 0x8000000000000000
NEGATIVE_ONE = 0xFFFFFFFFFFFFFFFF


# ==========================================
# COMPILE AND RUN
# ==========================================

def run_command(command, timeout=60):
    return subprocess.run(
        command,
        cwd=BASE_DIR,
        text=True,
        capture_output=True,
        timeout=timeout
    )


def compile_program():
    result = run_command([
        "riscv64-unknown-elf-gcc",
        "-march=rv64imac",
        "-mabi=lp64",
        "-mcmodel=medany",
        "-nostdlib",
        "-nostartfiles",
        "-Wl,-T,linker.ld",
        "-Wl,--no-relax",
        "-o", str(ELF),
        str(SOURCE)
    ])

    if result.returncode != 0:
        raise RuntimeError(
            "GCC compilation failed: " + result.stderr
        )


def execute_spike():
    # Remove stale trace from previous executions.
    TRACE.unlink(missing_ok=True)

    return run_command([
        str(SPIKE),
        "--isa=rv64imac",
        "-l",
        "--log-commits",
        f"--log={TRACE}",
        str(ELF)
    ], timeout=15)


# ==========================================
# ANALYZE EXECUTION TRACE
# ==========================================

def analyze_trace():
    registers = {}

    div_seen = False
    div_pc = None
    dividend = None
    divisor = None
    quotient = None

    instruction_pattern = re.compile(
        r"^core\s+0:\s+"
        r"0x([0-9a-fA-F]+)\s+"
        r"\(0x[0-9a-fA-F]+\)\s+(.+)$"
    )

    commit_pattern = re.compile(
        r"^core\s+0:\s+\d+\s+"
        r"0x([0-9a-fA-F]+)\s+"
        r"\(0x[0-9a-fA-F]+\)\s+"
        r"x(\d+)\s+(0x[0-9a-fA-F]+)"
    )

    for line in TRACE.read_text(
        encoding="utf-8", errors="replace"
    ).splitlines():

        instruction = instruction_pattern.match(line)

        if instruction:
            pc = int(instruction.group(1), 16)
            asm = instruction.group(2).strip()

            if re.match(
                r"^div\s+t2,\s*t0,\s*t1(?:\s|$)",
                asm
            ):
                div_seen = True
                div_pc = pc

                # Operand values immediately before DIV.
                dividend = registers.get(5)
                divisor = registers.get(6)

        commit = commit_pattern.match(line)

        if commit:
            pc = int(commit.group(1), 16)
            reg = int(commit.group(2))
            value = int(commit.group(3), 16)

            registers[reg] = value

            # DIV must commit its result into x7.
            if div_seen and pc == div_pc and reg == 7:
                quotient = value

    return {
        "div_executed": div_seen,
        "dividend": dividend,
        "divisor": divisor,
        "quotient": quotient
    }


def hex64(value):
    if value is None:
        return None
    return f"0x{value:016x}"


# ==========================================
# TOOL ADAPTER
# ==========================================

def main():
    try:
        if not SOURCE.exists():
            raise FileNotFoundError(str(SOURCE))

        if not LINKER.exists():
            raise FileNotFoundError(str(LINKER))

        compile_program()
        execution = execute_spike()

        if execution.returncode != 0:
            raise RuntimeError(
                "Spike failed with exit code "
                f"{execution.returncode}: "
                f"{execution.stderr}"
            )

        if not TRACE.exists():
            raise RuntimeError("Spike trace not found")

        analyzed = analyze_trace()

        hit = (
            analyzed["div_executed"]
            and analyzed["dividend"] == INT_MIN
            and analyzed["divisor"] == NEGATIVE_ONE
            and analyzed["quotient"] == INT_MIN
        )

        feedback = {
            "goal_id": GOAL_ID,
            "tool": "data_sensitive_tool",
            "execution_mode": "SPIKE_ISS",
            "status": "HIT" if hit else "MISS",
            "spike_exit_code": execution.returncode,
            "div_executed": analyzed["div_executed"],
            "rs1": hex64(analyzed["dividend"]),
            "rs2": hex64(analyzed["divisor"]),
            "rd": hex64(analyzed["quotient"]),
            "trace_file": str(TRACE)
        }

        print(json.dumps(feedback, indent=2))

    except Exception as error:
        print(json.dumps({
            "goal_id": GOAL_ID,
            "execution_mode": "SPIKE_ISS",
            "status": "ERROR",
            "error": str(error)
        }, indent=2))
        sys.exit(1)


if __name__ == "__main__":
    main()
