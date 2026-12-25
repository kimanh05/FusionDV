"""Two exact, independently self-checking FP format-conversion bindings."""
import shutil
from pathlib import Path

ACTION = "DIRECTED_WT_FP"
BACKEND = "DirectedFP"
TARGETS = {
    "cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S": ("fmv.w.x", "fcvt.d.s", "fmv.x.d", 0x3fc00000, 0x3ff8000000000000),
    "cg_d_ext_conv.cp_d_conv_opcode.FCVT_S_D": ("fmv.d.x", "fcvt.s.d", "fmv.x.w", 0x3ff8000000000000, 0x3fc00000),
}
LINK = """ENTRY(_start)
SECTIONS {
  . = 0x80000000;
  .text : { *(.text.init) *(.text*) }
  . = ALIGN(0x1000);
  .tohost : { *(.tohost) }
}
"""


def preflight():
    compiler = shutil.which("riscv64-unknown-elf-gcc")
    if not compiler:
        raise ValueError("Directed FP requires riscv64-unknown-elf-gcc")
    return compiler


def assembly(target):
    load, convert, move, operand, expected = TARGETS[target]
    # +1.5 is exactly representable in both formats. Clear fflags before
    # conversion and independently check the output bits and zero flags.
    return f""".option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
 li t0, {operand:#x}
 {load} ft1, t0
 {convert} ft0, ft1
 {move} t1, ft0
 li t2, {expected:#x}
 bne t1, t2, fail
 csrr t3, fflags
 bnez t3, fail
 li t4, 1
 j finish
fail:
 li t4, 3
finish:
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
"""


def generate(directory, target, timeout, runner, generators, save):
    compiler = preflight()
    generated = directory / "generated"
    generated.mkdir()
    program, link, elf = (generated / name for name in ("program.S", "link.ld", "program.elf"))
    program.write_text(assembly(target), encoding="ascii")
    link.write_text(LINK, encoding="ascii")
    command = [compiler, "-march=rv64imafd_zicsr", "-mabi=lp64", "-nostdlib", "-nostartfiles",
               "-Wl,--no-relax", "-Wl,--build-id=none", "-T", str(link), str(program), "-o", str(elf)]
    code, status = runner.run_bounded(command, directory, directory / "compile.log", timeout)
    if code or status != "EXITED":
        raise ValueError(f"Directed FP compiler failed: {status}, returncode={code}")
    manifest = generators.elf_check(elf, generators.DATA)
    save(directory / "elf_validation.json", manifest)
    save(generated / "testcase.json", dict(target=target, profile=ACTION, operand="+1.5",
                                           fflags=0, instructions=TARGETS[target][1]))
    return elf, manifest["tohost"]

