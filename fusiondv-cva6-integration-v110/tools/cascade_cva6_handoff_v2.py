
#!/usr/bin/env python3
"""Cascade -> CVA6 ELF handoff, v2: the upstream descriptor comes from the environment.

v1 fixed memsize=65536 and nmax_bbs=8. v2 passes every descriptor field of
gen_fuzzerstate_elf_expectedvals from FUSIONDV_CASCADE_* variables, so the planner's
choice reaches Cascade. Generation itself is unmodified upstream Cascade.
"""

import hashlib
import json
import os
import shutil
import struct
import subprocess
from pathlib import Path

from common.spike import calibrate_spikespeed
from cascade.fuzzerstate import FuzzerState
from cascade.fuzzfromdescriptor import gen_fuzzerstate_elf_expectedvals
from cascade.cfinstructionclasses import (
    IntStoreInstruction,
    FloatStoreInstruction,
    CSRRegInstruction,
)
from params.fuzzparams import (
    MAX_NUM_PICKABLE_REGS,
    MAX_NUM_PICKABLE_FLOATING_REGS,
)

BOOT = 0x80000000
REGION = 0x4000
REGION_SIZE = 0x200
TOHOST = BOOT + REGION
T5 = 30
FENCE = 0x0FF0000F
NOP = 0x00000013

def _env_int(name, low, high, required=True):
    raw = os.environ.get(name)
    if raw is None or raw == "":
        if required:
            raise ValueError(f"Missing {name}")
        return None
    value = int(raw)
    if not low <= value <= high:
        raise ValueError(f"{name} out of range: {value}")
    return value


def _env_bool(name):
    raw = os.environ.get(name, "0")
    if raw not in ("0", "1"):
        raise ValueError(f"{name} must be 0 or 1")
    return raw == "1"


SEED = _env_int("FUSIONDV_CASCADE_SEED", 1, 2147483647)
MEMSIZE = _env_int("FUSIONDV_CASCADE_MEMSIZE", 32768, 1048575)
AUTHORIZE_PRIVILEGES = _env_bool("FUSIONDV_CASCADE_AUTHORIZE_PRIVILEGES")
MAX_INSTRUCTIONS = _env_int("FUSIONDV_CASCADE_MAX_INSTRUCTIONS", 50, 20000, required=False)
# Upstream leaves nmax_bbs unset when an instruction cap is given (top/fuzzdesigntiming.py:88-89).
MAX_BBS = _env_int("FUSIONDV_CASCADE_NMAX_BBS", 1, 99, required=MAX_INSTRUCTIONS is None)
NO_DEPENDENCY_BIAS = _env_bool("FUSIONDV_CASCADE_NO_DEPENDENCY_BIAS")

outdir = Path(os.environ["CASCADE_DATADIR"]).resolve()
outdir.mkdir(parents=True, exist_ok=True)

# Reserve the region on every reset, including generation retries.
original_reset = FuzzerState.reset


def reserved_reset(self):
    original_reset(self)

    if self.design_name != "cva6":
        return

    if self.memsize < REGION + REGION_SIZE:
        raise ValueError("Memory too small for handoff region")

    for view in (self.memview, self.memview_blacklist):
        if not view.is_mem_range_free(
            REGION, REGION + REGION_SIZE
        ):
            raise ValueError("Handoff region already allocated")

        view.alloc_mem_range(REGION, REGION_SIZE)


FuzzerState.reset = reserved_reset


def auipc_addi(rd, pc, target):
    delta = target - pc
    hi = (delta + 0x800) >> 12
    lo = delta - (hi << 12)

    if not -(1 << 19) <= hi < (1 << 19):
        raise ValueError("AUIPC displacement out of range")

    if not -2048 <= lo <= 2047:
        raise ValueError("ADDI displacement out of range")

    auipc = ((hi & 0xFFFFF) << 12) | (rd << 7) | 0x17
    addi = (
        ((lo & 0xFFF) << 20)
        | (rd << 15)
        | (rd << 7)
        | 0x13
    )
    return [auipc, addi]


def store(rs2, offset, floating=False):
    if offset < 0 or offset > 2047 or offset % 8:
        raise ValueError("Invalid store offset")

    opcode = 0x27 if floating else 0x23

    return (
        ((offset >> 5) << 25)
        | (rs2 << 20)
        | (T5 << 15)
        | (3 << 12)
        | ((offset & 31) << 7)
        | opcode
    )


def build_final_block(state):
    original = state.final_bb

    integer_stores = [
        x for x in original
        if isinstance(x, IntStoreInstruction)
    ]
    floating_stores = [
        x for x in original
        if isinstance(x, FloatStoreInstruction)
    ]
    csr_instructions = [
        x for x in original
        if isinstance(x, CSRRegInstruction)
    ]

    assert len(integer_stores) == MAX_NUM_PICKABLE_REGS  # 24 register dumps + 1 stop store
    assert len(floating_stores) in (
        0, MAX_NUM_PICKABLE_FLOATING_REGS
    )
    assert len(csr_instructions) <= 1

    pc = BOOT + state.final_bb_base_addr
    words = auipc_addi(T5, pc, TOHOST)
    words.append(FENCE)

    # Dump x1..x24, preserving their original values.
    for reg in range(1, MAX_NUM_PICKABLE_REGS):
        offset = 8 + (reg - 1) * 8
        words.extend([store(reg, offset), FENCE])

    # Preserve Cascade's optional FPU-enable instruction.
    for instr in csr_instructions:
        words.append(
            instr.gen_bytecode_int(is_spike_resolution=False)
        )

    # Dump f0..f13 when the original final block uses FP.
    fp_base = 8 + (MAX_NUM_PICKABLE_REGS - 1) * 8

    for reg in range(len(floating_stores)):
        offset = fp_base + reg * 8
        words.extend([store(reg, offset, floating=True), FENCE])

    # Signal successful completion.
    words.extend([
        0x00100293,        # addi t0,zero,1
        store(5, 0),       # sd t0,0(t5)
        FENCE,
        0x0000006F,       # jal zero,0
    ])

    # Keep modifications inside the original final block.
    if len(words) > len(original):
        raise ValueError(
            f"Final block too large: {len(words)} > {len(original)}"
        )

    # Unused original slots become NOPs.
    words += [NOP] * (len(original) - len(words))

    return words, len(floating_stores)


def patch_elf(source, destination, state, words):
    data = bytearray(Path(source).read_bytes())

    if data[:6] != b"\x7fELF\x02\x01":
        raise ValueError("Expected ELF64 little-endian")

    if struct.unpack_from("<H", data, 18)[0] != 243:
        raise ValueError("Expected RISC-V ELF")

    phoff = struct.unpack_from("<Q", data, 32)[0]
    phentsize = struct.unpack_from("<H", data, 54)[0]
    phnum = struct.unpack_from("<H", data, 56)[0]

    segment = None

    for i in range(phnum):
        p = struct.unpack_from(
            "<IIQQQQQQ", data, phoff + i * phentsize
        )
        if p[0] == 1 and p[3] == BOOT:
            segment = p
            break

    if segment is None:
        raise ValueError("Expected RAM LOAD segment not found")

    p_offset, p_filesz = segment[2], segment[5]
    final_offset = state.final_bb_base_addr

    if p_filesz < MEMSIZE:
        raise ValueError("ELF LOAD segment is too small")

    # Reservation must remain zero-filled in the generated ELF.
    reserved = data[
        p_offset + REGION:
        p_offset + REGION + REGION_SIZE
    ]
    if reserved != bytes(REGION_SIZE):
        raise ValueError("Reserved memory was modified")

    end_offset = final_offset + len(words) * 4
    if end_offset > p_filesz:
        raise ValueError("Final block outside LOAD segment")

    for i, word in enumerate(words):
        struct.pack_into(
            "<I", data,
            p_offset + final_offset + i * 4,
            word,
        )

    temporary = destination.with_suffix(".tmp.elf")

    try:
        temporary.write_bytes(data)

        objcopy = shutil.which("riscv64-unknown-elf-objcopy")
        if not objcopy:
            raise RuntimeError("RISC-V objcopy not found")

        subprocess.run([
            objcopy,
            f"--set-start={BOOT:#x}",
            f"--add-symbol=tohost=.text.init:{REGION:#x},global,object",
            f"--add-symbol=fromhost=.text.init:{REGION + REGION_SIZE - 8:#x},global,object",
            str(temporary),
            str(destination),
        ], check=True)

    finally:
        temporary.unlink(missing_ok=True)

    result = destination.read_bytes()
    entry = struct.unpack_from("<Q", result, 24)[0]
    assert entry == BOOT

    symbols = subprocess.check_output(
        ["riscv64-unknown-elf-nm", "-n", str(destination)],
        text=True,
    )
    assert any(
        len(parts := line.split()) >= 3
        and parts[-1] == "tohost"
        and int(parts[0], 16) == TOHOST
        for line in symbols.splitlines()
    )


def main():
    if MAX_NUM_PICKABLE_REGS != 25:
        raise ValueError("Unexpected integer register configuration")

    if MAX_NUM_PICKABLE_FLOATING_REGS != 14:
        raise ValueError("Unexpected FP register configuration")

    destination = outdir / f"cascade_cva6_seed{SEED}_handoff_v2.elf"

    if destination.exists():
        raise FileExistsError(
            f"Output already exists: {destination}"
        )

    print("=== CASCADE GENERATION ===", flush=True)
    calibrate_spikespeed(1000)

    state, source, expected, *_ = gen_fuzzerstate_elf_expectedvals(
        memsize=MEMSIZE,
        design_name="cva6",
        randseed=SEED,
        nmax_bbs=MAX_BBS,
        authorize_privileges=AUTHORIZE_PRIVILEGES,
        check_pc_spike_again=False,
        max_num_instructions=MAX_INSTRUCTIONS,
        no_dependency_bias=NO_DEPENDENCY_BIAS,
    )

    if state.design_base_addr != BOOT or not state.is_design_64bit:
        raise ValueError("Unexpected CVA6 design configuration")

    words, fp_count = build_final_block(state)
    patch_elf(Path(source), destination, state, words)

    metadata = {
        "schema": "fusiondv.cascade.handoff.v2",
        "status": "ELF_CREATED_NOT_EXECUTED",
        "seed": SEED,
        "memory_size": MEMSIZE,
        "basic_block_limit": MAX_BBS,
        "authorize_privileges": AUTHORIZE_PRIVILEGES,
        "max_num_instructions": MAX_INSTRUCTIONS,
        "no_dependency_bias": NO_DEPENDENCY_BIAS,
        "generated_basic_blocks": len(state.instr_objs_seq),
        "generated_instructions": sum(len(bb) for bb in state.instr_objs_seq),
        "elf": str(destination),
        "elf_sha256": hashlib.sha256(
            destination.read_bytes()
        ).hexdigest(),
        "final_block": hex(BOOT + state.final_bb_base_addr),
        "tohost": hex(TOHOST),
        "reserved_bytes": REGION_SIZE,
        "integer_dump_registers": MAX_NUM_PICKABLE_REGS - 1,
        "floating_dump_registers": fp_count,
        "spike_expected_register_count": len(expected),
        "architectural_equivalence": "NOT_CHECKED",
        "coverage_merge": "NOT_RUN",
    }

    destination.with_suffix(".json").write_text(
        json.dumps(metadata, indent=2) + "\n"
    )

    print("\n=== HANDOFF RESULT ===")
    print(json.dumps(metadata, indent=2))


if __name__ == "__main__":
    main()
