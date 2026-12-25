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
li x13, 0xa43ed0a9ca18a42b
li x14, 0x9c89e3ccd157428b
li x15, 0x2ac39306ab29b7e3
li x16, 0x75b01dbc6fa4b0d4
li x17, 0xa90a1fa4367974e1
li x18, 0xfc0c614ce68889ce
li x19, 0xd0a136a1084065aa
li x20, 0x3ae2e2e4d5cc3a07
li x8, 0x4d05aa7ff4adc380
fmv.d.x f13, x8
li x8, 0xa0cbd88d6916626c
fmv.d.x f14, x8
li x8, 0x250031694a450b40
fmv.d.x f15, x8
li x8, 0xb9f21c34032521ef
fmv.d.x f16, x8
li x8, 0x93c74bcaf759edaa
fmv.d.x f17, x8
li x8, 0xb6a8f7667c531db9
fmv.d.x f18, x8
li x8, 0x9b80abfa59a632d1
fmv.d.x f19, x8
li x8, 0x9660fea4a847a47e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x53309a4ea9773f0e
sd x10, 0(x9)
li x10, 0x8807c31039b7c0ad
sd x10, 8(x9)
li x10, 0x4b9acf27f77f0074
sd x10, 16(x9)
li x10, 0x467309e4c19d0fd1
sd x10, 24(x9)
li x10, 0x3799449a293858fc
sd x10, 32(x9)
li x10, 0xb7a9cec8b7c4fa43
sd x10, 40(x9)
li x10, 0x7abb1b95b872f317
sd x10, 48(x9)
li x10, 0x8d80c8d782b7ece0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x8, 2415919044
c.ld x15, 0(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x18
li x9, 2415919041
sw x20, 7(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f13, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f16, f20, f14
csrrs x20, fflags, x0
fence.i
fminm.s f17, f19, f14
csrrs x13, fflags, x0
srliw x18, x19, 0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 10(x8)
feq.s x16, f16, f15
csrrs x15, fflags, x0
csrrwi x14, cycle, 12
fcvt.l.s x18, f15, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x13, f17
csrrs x19, fflags, x0
c.nop
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x16, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, dyn
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x19, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 24
fsgnj.d f16, f20, f18
csrrs x15, fflags, x0
fence.i
froundnx.s f13, f18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -22
fmin.s f17, f19, f19
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 38
fence.i
fence.i
mulhsu x18, x18, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli x19, x17, 32
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 1(x11)
csrrs x15, fflags, x0
li x10, 2415919048
c.ld x13, 8(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x17, x16
li x8, 2415919053
flw f15, 0(x8)
csrrs x20, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 16(x9)
li x17, 12
csrrc x15, fflags, x17
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fence.i
fence.i
li x11, 2415919033
sh x20, 8(x11)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x14
add x15, x19, x16
flt.d x17, f16, f17
csrrs x14, fflags, x0
fsgnjx.d f13, f20, f18
csrrs x13, fflags, x0
sltu x18, x18, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x18
csrrs x13, fflags, x0
remuw x14, x18, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.or x15, x15
mul x18, x16, x14
fnmadd.s f18, f14, f20, f20, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.w f14, x14
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fmin.s f15, f16, f13
csrrs x20, fflags, x0
fli.s f18, nan
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x14, fflags, x0
fsgnjn.s f19, f15, f15
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 27
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 4(x11)
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, 653
li x8, 2415919054
lbu x14, 1(x8)
fle.s x16, f13, f16
csrrs x13, fflags, x0
froundnx.s f15, f13, dyn
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x14, x18
fli.s f13, 1.75
csrrs x15, fflags, x0
fcvt.l.s x13, f15, rdn
csrrs x18, fflags, x0
fence.i
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x14, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x15
divuw x18, x19, x13
fcvt.s.d f14, f18, dyn
csrrs x17, fflags, x0
mulh x19, x18, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x15, x18, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -28
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x16, x19
fcvtmod.w.d x14, f14, rtz
csrrs x13, fflags, x0
fmax.d f18, f18, f18
csrrs x15, fflags, x0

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
