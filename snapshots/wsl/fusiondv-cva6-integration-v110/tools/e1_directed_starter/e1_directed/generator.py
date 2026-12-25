"""Deterministic RISC-V RV64 directed test generation (no pyvsc/UVM)."""
from __future__ import annotations

import random
from dataclasses import dataclass

MASK64 = (1 << 64) - 1

HEADER = '''.section .text.init,"ax",@progbits
.globl _start
_start:
'''
FOOTER = '''
pass:
    la t0, tohost
    li t1, 1
    sd t1, 0(t0)
stop:
    j stop
fail:
    la t0, tohost
    li t1, 3
    sd t1, 0(t0)
    j stop

.section .data
.align 4
payload: .space 128
trap_flag: .word 0
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
'''

@dataclass(frozen=True)
class DirectedCase:
    name: str
    family: str
    asm: str
    params: dict


def wrap(body: str) -> str:
    return HEADER + body.rstrip() + '\n' + FOOTER


def csr_case(index: int, rng: random.Random) -> DirectedCase:
    ops = ("csrrw", "csrrs", "csrrc", "csrrwi", "csrrsi", "csrrci")
    op = ops[index % len(ops)]
    # Keep CSR writes restricted to mscratch, which is safe for a bare-metal smoke test.
    before = rng.choice((0, 1, 0xFFFF, 0x55AA55AA55AA55AA, MASK64,
                         0x8000000000000001, rng.getrandbits(64)))
    operand = rng.choice((0, 1, 0x20, 0xF0, MASK64, rng.getrandbits(64)))
    imm = rng.choice((0, 1, 3, 7, 15, 31))
    if op == 'csrrw':
        after, instr = operand, 'csrrw t3, mscratch, t2'
    elif op == 'csrrs':
        after, instr = (before | operand) & MASK64, 'csrrs t3, mscratch, t2'
    elif op == 'csrrc':
        after, instr = before & (~operand & MASK64), 'csrrc t3, mscratch, t2'
    elif op == 'csrrwi':
        after, instr = imm, f'csrrwi t3, mscratch, {imm}'
    elif op == 'csrrsi':
        after, instr = (before | imm) & MASK64, f'csrrsi t3, mscratch, {imm}'
    else:
        after, instr = before & (~imm & MASK64), f'csrrci t3, mscratch, {imm}'

    # Extra read-only probes avoid writing WARL/privilege-sensitive CSRs.
    probe = ('misa', 'mhartid', 'mstatus', 'mie', 'mip', 'mtvec',
             'mepc', 'mcause', 'mtval')[index % 9]
    body = f'''
    li t0, 0x{before:016x}
    csrw mscratch, t0
    csrr t1, mscratch
    bne t1, t0, fail
    li t2, 0x{operand:016x}
    {instr}
    bne t3, t0, fail
    csrr t4, mscratch
    li t5, 0x{after:016x}
    bne t4, t5, fail
    # A zero mask must not modify mscratch.
    csrrs t3, mscratch, x0
    bne t3, t5, fail
    csrrc t3, mscratch, x0
    bne t3, t5, fail
    csrrsi t3, mscratch, 0
    bne t3, t5, fail
    csrrci t3, mscratch, 0
    bne t3, t5, fail
    csrr t6, {probe}
    j pass
'''
    return DirectedCase(f'csr_{index:03d}_{op}', 'csr', wrap(body),
                        {'op': op, 'before': hex(before), 'operand': hex(operand),
                         'imm': imm, 'expected': hex(after), 'probe': probe})


def signed(raw: int, bits: int) -> int:
    raw &= (1 << bits) - 1
    return raw - (1 << bits) if raw & (1 << (bits - 1)) else raw


def memory_case(index: int, rng: random.Random) -> DirectedCase:
    widths = (8, 16, 32, 64)
    bits = widths[index % len(widths)]
    store = {8: 'sb', 16: 'sh', 32: 'sw', 64: 'sd'}[bits]
    load_signed = {8: 'lb', 16: 'lh', 32: 'lw', 64: 'ld'}[bits]
    load_unsigned = {8: 'lbu', 16: 'lhu', 32: 'lwu', 64: 'ld'}[bits]
    # Include sign bit cases, zero, all ones and random values.
    values = (0, 1 << (bits - 1), (1 << bits) - 1, rng.getrandbits(bits))
    value = values[(index // 4) % len(values)]
    offset = (index % 8 + 1) * (bits // 8)
    assert offset + bits // 8 <= 128
    expected_signed = signed(value, bits)
    expected_unsigned = value & ((1 << bits) - 1)
    body = f'''
    la t0, payload
    li t1, 0x{value:x}
    {store} t1, {offset}(t0)
    {load_signed} t2, {offset}(t0)
    li t3, {expected_signed}
    bne t2, t3, fail
    {load_unsigned} t2, {offset}(t0)
    li t3, 0x{expected_unsigned:x}
    bne t2, t3, fail
    j pass
'''
    return DirectedCase(f'memory_{index:03d}_{bits}b', 'memory', wrap(body),
                        {'bits': bits, 'offset': offset, 'value': hex(value),
                         'signed': expected_signed, 'unsigned': hex(expected_unsigned)})


def illegal_case(index: int, rng: random.Random) -> DirectedCase:
    # Deliberately illegal 32-bit encoding, expect mcause=2; verify mepc exactly.
    # Using a .word with low two bits 11 avoids 16-bit compressed ambiguity.
    encoding = 0xffffffff if index % 2 == 0 else 0x0000007f
    body = f'''
    la t0, illegal_handler
    csrw mtvec, t0
    la s0, illegal_site
    li s1, 0
illegal_site:
    .word 0x{encoding:08x}
after_illegal:
    li s2, 1
    bne s1, s2, fail
    j pass
.align 2
illegal_handler:
    csrr t1, mcause
    li t2, 2
    bne t1, t2, fail
    csrr t3, mepc
    bne t3, s0, fail
    addi t3, t3, 4
    csrw mepc, t3
    li s1, 1
    mret
'''
    return DirectedCase(f'illegal_{index:03d}', 'illegal', wrap(body),
                        {'encoding': hex(encoding), 'expected_mcause': 2})



def atomic_case(index: int, rng: random.Random) -> DirectedCase:
    """Self-check RV64 A-extension AMOs and LR/SC on aligned local memory."""
    ops = ('amoadd', 'amoxor', 'amoand', 'amoor', 'amoswap',
           'amomin', 'amomax', 'amominu', 'amomaxu', 'lrsc')
    op = ops[index % len(ops)]
    bits = (32, 64)[(index // len(ops)) % 2]
    suffix = 'w' if bits == 32 else 'd'
    mask = (1 << bits) - 1
    before = rng.choice((0, 1, (1 << (bits - 1)), mask, rng.getrandbits(bits)))
    operand = rng.choice((0, 1, mask, (1 << (bits - 1)), rng.getrandbits(bits)))
    a, b = before & mask, operand & mask
    sa, sb = signed(a, bits), signed(b, bits)
    after = {
        'amoadd': (a + b) & mask,
        'amoxor': a ^ b,
        'amoand': a & b,
        'amoor': a | b,
        'amoswap': b,
        'amomin': a if sa <= sb else b,
        'amomax': a if sa >= sb else b,
        'amominu': a if a <= b else b,
        'amomaxu': a if a >= b else b,
        'lrsc': b,
    }[op]
    st, ld = ('sw', 'lw') if bits == 32 else ('sd', 'ld')
    expected_old, expected_after = signed(a, bits), signed(after, bits)
    if op == 'lrsc':
        # Bounded retries permit an SC to fail spuriously, without concealing
        # an indefinitely failing reservation.
        operation = f'''li t6, 16
lr_retry:
    lr.{suffix} t3, (t0)
    bne t3, t4, fail
    sc.{suffix} t5, t2, (t0)
    beqz t5, lr_done
    addi t6, t6, -1
    bnez t6, lr_retry
    j fail
lr_done:
'''
    else:
        operation = f'''{op}.{suffix} t3, t2, (t0)
    bne t3, t4, fail
'''
    body = f'''
    la t0, payload
    li t1, 0x{a:x}
    {st} t1, 0(t0)
    li t2, 0x{b:x}
    li t4, {expected_old}
    {operation}
    {ld} t3, 0(t0)
    li t4, {expected_after}
    bne t3, t4, fail
    j pass
'''
    return DirectedCase(f'atomic_{index:03d}_{op}_{bits}', 'atomic', wrap(body),
                        {'op': op, 'bits': bits, 'before': hex(a),
                         'operand': hex(b), 'expected': hex(after)})


def branch_case(index: int, rng: random.Random) -> DirectedCase:
    """Generate branches with independently calculated taken/not-taken outcomes."""
    ops = ('beq', 'bne', 'blt', 'bge', 'bltu', 'bgeu')
    op = ops[index % len(ops)]
    a, b = rng.choice(((0, 0), (1, 2), (-1, 0), (0, -1),
                       (0x7fffffffffffffff, -1), (-1, -1)))
    ua, ub = a & MASK64, b & MASK64
    taken = {
        'beq': a == b, 'bne': a != b, 'blt': a < b,
        'bge': a >= b, 'bltu': ua < ub, 'bgeu': ua >= ub,
    }[op]
    body = f'''
    li t0, {a}
    li t1, {b}
    li t2, 0
    {op} t0, t1, branch_taken
    j branch_end
branch_taken:
    li t2, 1
branch_end:
    li t3, {int(taken)}
    bne t2, t3, fail
    j pass
'''
    return DirectedCase(f'branch_{index:03d}_{op}', 'branch', wrap(body),
                        {'op': op, 'lhs': a, 'rhs': b, 'expected_taken': taken})


def generate(families: list[str], count: int, seed: int, start_index: int = 0) -> list[DirectedCase]:
    if not families or count <= 0:
        raise ValueError('Select at least one family and a positive count')
    from .fl_directed import fl_trap_case
    from .fl_holes import fl_holes_case
    from .fl_vm import fl_vm_case
    factories = {'fl_vm': fl_vm_case, 'fl_holes': fl_holes_case, 'fl_trap': fl_trap_case, 'csr': csr_case, 'memory': memory_case, 'illegal': illegal_case,
                 'atomic': atomic_case, 'branch': branch_case}
    if set(families) - factories.keys():
        raise ValueError(f'Unknown family: {set(families) - factories.keys()}')
    rng = random.Random(seed)
    return [factories[family](i, rng) for family in families for i in range(start_index, start_index + count)]
