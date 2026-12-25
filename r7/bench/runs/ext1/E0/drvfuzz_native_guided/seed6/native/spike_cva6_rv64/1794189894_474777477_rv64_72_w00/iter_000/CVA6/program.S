    .section .text
    .globl   _start

_start:
    la       t0, trap_handler
    csrw     mtvec, t0

    csrr     t0, mstatus
    li       t1, 0x00003000         # enable FPU (FS = 0b11)
    or       t0, t0, t1
    csrw     mstatus, t0
    csrw     fcsr, x0               # clear floating-point status

    j        user_code

user_code:
li x13, 0x6b563c1b191da90d
li x14, 0x8e6f1dcac2cad382
li x15, 0x4b2adac9bcc0cf6f
li x16, 0xfaf872f60f9ca30a
li x17, 0x28b632916f2962dc
li x18, 0xba70222413bcd20f
li x19, 0x204b291f0599e3b
li x20, 0xfd95ef665032eb74
li x8, 0xe7015faf58aa70a0
fmv.d.x f13, x8
li x8, 0xd2ab6c60fb1475ca
fmv.d.x f14, x8
li x8, 0xf959b3347409189b
fmv.d.x f15, x8
li x8, 0x2e4cf7bf92e0bd74
fmv.d.x f16, x8
li x8, 0x591dc263615e5309
fmv.d.x f17, x8
li x8, 0xd8dce6fc65a1c217
fmv.d.x f18, x8
li x8, 0xd6e88870594b363e
fmv.d.x f19, x8
li x8, 0xb06235f1e527304f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5e357132d2b32484
sd x10, 0(x9)
li x10, 0x942dab5a2959e076
sd x10, 8(x9)
li x10, 0xb361bf9efe0c8f96
sd x10, 16(x9)
li x10, 0x1bc95100e813b789
sd x10, 24(x9)
li x10, 0xec1541515c8c1b12
sd x10, 32(x9)
li x10, 0x583706d76aadb526
sd x10, 40(x9)
li x10, 0xe1735ace88d14cee
sd x10, 48(x9)
li x10, 0xb3a1fc13dd0ef72f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
srliw x20, x20, 21
fltq.d x19, f16, f17
csrrs x14, fflags, x0
fmaxm.d f16, f17, f16
csrrs x15, fflags, x0
fleq.s x14, f15, f18
csrrs x14, fflags, x0
lui x14, 159744
li x8, 2415919037
sd x18, 3(x8)
fnmsub.s f13, f19, f15, f18, rmm
csrrs x14, fflags, x0
fli.s f18, 0.375
csrrs x19, fflags, x0
fmin.s f14, f17, f17
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919071
fsw f19, 16(x10)
csrrs x16, fflags, x0
divu x17, x16, x15
li x11, 2415919072
fsd f19, 8(x11)
csrrs x15, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 10(x10)
divu x15, x20, x14
srl x18, x13, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x17, x17, 57
fence.i
divw x13, x13, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x14
fcvt.s.w f16, x19, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4226822524 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 727451778 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.srai x13, 61
fmin.d f13, f17, f16
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, dyn
csrrs x13, fflags, x0
fence.i
fence.i
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x13, x17
li x2, 2415919044
c.ldsp x19, 0(sp)
fence.i
fcvt.w.d x19, f16, rtz
csrrs x17, fflags, x0
addi x20, x17, -541
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x9)
c.sub x14, x14
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 6(x12)
fmsub.d f15, f14, f13, f17, rdn
csrrs x16, fflags, x0
c.srli x13, 35
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x14, x16, x14
fle.s x13, f20, f14
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x17
c.lui x17, 0xfffea
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f14, f13, f16
csrrs x20, fflags, x0
div x13, x15, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
addw x14, x18, x17
fcvt.wu.d x17, f20, rup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 2
remuw x13, x19, x16
divw x13, x15, x17
fcvt.wu.s x20, f15, rmm
csrrs x15, fflags, x0
fcvt.s.wu f15, x19, rdn
csrrs x15, fflags, x0
slti x20, x16, -1687
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x20, f19, f13
csrrs x20, fflags, x0
fsub.d f14, f17, f14, rmm
csrrs x19, fflags, x0
fcvt.w.d x16, f16, rne
csrrs x18, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4177226949510905391 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1406855638130960738 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 48
c.and x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 4(x9)
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2831013015238029142 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
fence.i
fleq.d x17, f18, f15
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 3(x12)
c.subw x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
andi x19, x16, -1903
fcvt.wu.s x15, f15, dyn
csrrs x14, fflags, x0
c.andi x15, 23
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x19, time, 28
divw x16, x14, x14
fence.i

exit:
    li       t0, 1                  # always report success (exit code 0)
    la       t1, tohost
    sd       t0, 0(t1)
1:
    j        1b

    .align   2
trap_handler:
    csrr     t0, mepc               # offending PC
    csrr     t1, mcause             # trap cause
    slli     t5, t1, 1              # clear interrupt bit -> synchronous cause only
    srli     t1, t5, 1

    li       t2, 2                  # default length (compressed)
    li       t3, 2                  # illegal instruction -> mtval holds encoding
    beq      t1, t3, use_mtval
    li       t3, 1                  # instruction access fault
    beq      t1, t3, update_mepc
    li       t3, 12                 # instruction page fault
    beq      t1, t3, update_mepc

    lhu      t4, 0(t0)              # fetch lower half-word of instruction
    j        decode_length

use_mtval:
    csrr     t4, mtval              # mtval contains the faulting instruction

decode_length:
    andi     t4, t4, 3
    li       t3, 3
    bne      t4, t3, compressed_len
    li       t2, 4                  # standard 32-bit instruction
    j        update_mepc

compressed_len:
    li       t2, 2                  # compressed instruction

update_mepc:
    add      t0, t0, t2             # skip offending instruction
    csrw     mepc, t0
    csrw     mcause, x0
    csrw     mtval, x0
    csrw     mip, x0
    mret

    .section .tohost,"aw",@progbits
    .align   6
    .globl   tohost
    .globl   fromhost
tohost:
    .dword  0
fromhost:
    .dword  0
