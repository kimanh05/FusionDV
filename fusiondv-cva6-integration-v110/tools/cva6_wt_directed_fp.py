"""Directed FP conversions: two pinned bindings and agent-authored boundary stimuli."""
import re
import shutil
from pathlib import Path

import cva6_fp_ref as ref

ACTION = "DIRECTED_WT_FP"
BACKEND = "DirectedFP"
TARGETS = {
    "cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S": ("fmv.w.x", "fcvt.d.s", "fmv.x.d", 0x3fc00000, 0x3ff8000000000000),
    "cg_d_ext_conv.cp_d_conv_opcode.FCVT_S_D": ("fmv.d.x", "fcvt.s.d", "fmv.x.w", 0x3ff8000000000000, 0x3fc00000),
}
MAX_CASES = 8
ROUNDING = ("RNE", "RTZ", "RDN", "RUP", "RMM", "DYN")
BOUNDARY = re.compile(r"cg_[fd]_ext_conv\.cross_conv_opcode_boundary\.FCVT_([A-Z]+)_([A-Z]+)_x_\w+")
INT_KINDS = ("W", "WU", "L", "LU")
EXACT_CONVERSIONS = ("fcvt.d.w", "fcvt.d.wu")
FP_KINDS = ("S", "D")
# The R7 sampler predicate the agent reasons from. FP operands are unboxed before this runs.
PREDICATE = """Boundary mask m = {out, max, min, zero} sampled at commit:
F->I, src is the FP operand after NaN-unboxing, res is rd, ff is fflags:
  NaN: no bin. |src| == 0: m[0], stop. ff.NV: m[3], stop.
  W: m[1]=(res==0xFFFFFFFF80000000) m[2]=(res==0x7FFFFFFF)
  WU: m[1]=(res==0) m[2]=(res==0xFFFFFFFFFFFFFFFF)
  L: m[1]=(res==0x8000000000000000) m[2]=(res==0x7FFFFFFFFFFFFFFF)
  LU: m[1]=(res==0) m[2]=(res==0xFFFFFFFFFFFFFFFF)
I->F, src is rs1:
  W: m[0]=(src[31:0]==0) m[1]=(src[31:0]==0x80000000) m[2]=(src[31:0]==0x7FFFFFFF)
  WU: m[0]=(src[31:0]==0) m[1]=(src[31:0]==0) m[2]=(src[31:0]==0xFFFFFFFF)
  L: m[0]=(src==0) m[1]=(src==1<<63) m[2]=(src==2^63-1)
  LU: m[0]=(src==0) m[1]=(src==0) m[2]=(src==2^64-1)
Bins: x_zero=m[0], x_min_in_range=m[1], x_max_in_range=m[2], x_just_below_min_or_above_max=m[3]."""
LINK = """ENTRY(_start)
SECTIONS {
  . = 0x80000000;
  .text : { *(.text.init) *(.text*) }
  . = ALIGN(0x1000);
  .tohost : { *(.tohost) }
}
"""


def stimulus_spec(target):
    """Return the conversion a boundary bin needs, or None if the agent cannot steer this bin."""
    match = BOUNDARY.fullmatch(target)
    if not match or target in TARGETS:
        return None
    dst, src = match.groups()
    if not ((dst in FP_KINDS and src in INT_KINDS) or (dst in INT_KINDS and src in FP_KINDS)):
        return None
    return dict(instruction=f"fcvt.{dst.lower()}.{src.lower()}", dst=dst, src=src)


def schema():
    """Live JSON schema of a stimulus plan."""
    case = dict(type="object", additionalProperties=False, required=["operand", "boxed", "rm", "frm"], properties=dict(
        operand=dict(type="string", description="Hex rs1 value. An FP source is the raw register value."),
        boxed=dict(type="boolean", description="Only for an S source: true loads operand with fmv.w.x, false "
                                               "writes the raw 64 bits. Ignored for every other source."),
        rm=dict(type="string", enum=list(ROUNDING)),
        frm=dict(type="string", enum=list(ROUNDING[:5]), description="Used only when rm is DYN.")))
    return dict(type="object", additionalProperties=False, required=["instruction", "cases"], properties=dict(
        instruction=dict(type="string"), cases=dict(type="array", items=case)))


def validate_stimulus(target, plan):
    """Check an agent plan against the target and return it in canonical form."""
    spec = stimulus_spec(target)
    if spec is None:
        raise ValueError("Target does not accept agent stimulus")
    if not isinstance(plan, dict) or set(plan) != {"instruction", "cases"}:
        raise ValueError("Invalid stimulus plan fields")
    if plan["instruction"] != spec["instruction"]:
        raise ValueError(f"Stimulus must use {spec['instruction']}")
    cases = plan["cases"]
    if not isinstance(cases, list) or not 1 <= len(cases) <= MAX_CASES:
        raise ValueError(f"Stimulus needs 1 to {MAX_CASES} cases")
    width = 32 if spec["src"] == "S" else 64
    canonical = []
    for case in cases:
        if not isinstance(case, dict) or set(case) != {"operand", "boxed", "rm", "frm"}:
            raise ValueError("Invalid stimulus case fields")
        operand, boxed, rm, frm = case["operand"], case["boxed"], case["rm"], case["frm"]
        if not isinstance(operand, str) or not re.fullmatch(r"0x[0-9a-fA-F]{1,16}", operand):
            raise ValueError("Operand must be hexadecimal")
        if not isinstance(boxed, bool) or rm not in ROUNDING or frm not in ROUNDING[:5]:
            raise ValueError("Invalid stimulus rounding or boxing")
        value = int(operand, 16)
        if spec["src"] == "S" and boxed and value >> width:
            raise ValueError("A boxed S operand has at most 32 bits")
        canonical.append(dict(operand=value, boxed=boxed or spec["src"] != "S", rm=rm, frm=frm))
    return dict(spec, cases=canonical)


def default_stimulus(target):
    """Fixed control-arm stimulus: it carries no reasoning about the target."""
    spec = stimulus_spec(target)
    operand = {"S": "0x3f800000", "D": "0x3ff0000000000000"}.get(spec["src"], "0x1")
    return dict(instruction=spec["instruction"], cases=[dict(operand=operand, boxed=True, rm="RNE", frm="RNE")])


def expected(plan, case):
    """Compute result bits and flags independently of the agent, the DUT and Spike."""
    rm = case["frm"] if case["rm"] == "DYN" else case["rm"]
    value, src, dst = case["operand"], plan["src"], plan["dst"]
    if src in FP_KINDS:
        bits = (value if case["boxed"] else ref.unbox(value)) if src == "S" else value
        return ref.float_to_int(bits, src, dst, rm)
    number = {"W": ((value & 0xffffffff) ^ 0x80000000) - 0x80000000, "WU": value & 0xffffffff,
              "L": (value ^ (1 << 63)) - (1 << 63), "LU": value}[src]
    bits, flags = ref.int_to_float(number, dst, rm)
    return (0xffffffff00000000 | bits if dst == "S" else bits), flags


def stimulus_assembly(plan):
    body, table = [], []
    for case in plan["cases"]:
        result, flags = expected(plan, case)
        table.append(dict(case, expected_result=hex(result), expected_flags=flags))
        rm = "dyn" if case["rm"] == "DYN" else case["rm"].lower()
        frm = ref.RM[case["frm"]] if case["rm"] == "DYN" else 0
        lines = [f" li t0, {frm}", " csrw frm, t0", " csrw fflags, zero", f" li a7, {case['operand']:#x}"]
        if plan["src"] in FP_KINDS:
            move = "fmv.w.x" if plan["src"] == "S" and case["boxed"] else "fmv.d.x"
            lines += [f" {move} fa5, a7", f" {plan['instruction']} a0, fa5, {rm}"]
            check = ""
        else:
            # FCVT.D.W and FCVT.D.WU are always exact, so the assembler takes no rounding operand.
            mode = "" if plan["instruction"] in EXACT_CONVERSIONS else f", {rm}"
            lines.append(f" {plan['instruction']} fa4, a7{mode}")
            check = " fmv.x.d a0, fa4\n"
        lines += [" csrr t3, fflags", check.rstrip("\n"), f" li t2, {result:#x}", " bne a0, t2, fail",
                  f" li t2, {flags:#x}", " bne t3, t2, fail"]
        body.append("\n".join(line for line in lines if line))
    return HEADER + "\n".join(body) + FOOTER, table


def preflight():
    compiler = shutil.which("riscv64-unknown-elf-gcc")
    if not compiler:
        raise ValueError("Directed FP requires riscv64-unknown-elf-gcc")
    return compiler


HEADER = """.option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
"""
FOOTER = """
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


def assembly(target):
    load, convert, move, operand, expected_bits = TARGETS[target]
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
 li t2, {expected_bits:#x}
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


def generate(directory, target, timeout, runner, generators, save, stimulus=None):
    compiler = preflight()
    generated = directory / "generated"
    generated.mkdir()
    program, link, elf = (generated / name for name in ("program.S", "link.ld", "program.elf"))
    table = None
    if stimulus is None:
        program.write_text(assembly(target), encoding="ascii")
    else:
        canonical = validate_stimulus(target, stimulus)
        source, table = stimulus_assembly(canonical)
        program.write_text(source, encoding="ascii")
    link.write_text(LINK, encoding="ascii")
    command = [compiler, "-march=rv64imafd_zicsr", "-mabi=lp64", "-nostdlib", "-nostartfiles",
               "-Wl,--no-relax", "-Wl,--build-id=none", "-T", str(link), str(program), "-o", str(elf)]
    code, status = runner.run_bounded(command, directory, directory / "compile.log", timeout)
    if code or status != "EXITED":
        raise ValueError(f"Directed FP compiler failed: {status}, returncode={code}")
    manifest = generators.elf_check(elf, generators.DATA)
    save(directory / "elf_validation.json", manifest)
    if table is None:
        testcase = dict(target=target, profile=ACTION, operand="+1.5", fflags=0, instructions=TARGETS[target][1])
    else:
        testcase = dict(target=target, profile=ACTION, source="AGENT_STIMULUS", instructions=stimulus["instruction"],
                        cases=[dict(c, operand=hex(c["operand"])) for c in table])
    save(generated / "testcase.json", testcase)
    return elf, manifest["tohost"]

