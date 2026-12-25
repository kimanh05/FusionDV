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
li x13, 0xdc5181803a7a6de1
li x14, 0xcc727cbbd2d8d60c
li x15, 0x292e711801f20b14
li x16, 0xbc726692379ca389
li x17, 0xb176472be36bcb37
li x18, 0x7897951c9bfe0549
li x19, 0x55b3a278cb51bf52
li x20, 0xa307ac0d6e05a375
li x8, 0xf3de6e7b4bad1461
fmv.d.x f13, x8
li x8, 0xd7adfc264fb4b359
fmv.d.x f14, x8
li x8, 0x8e66dbf830eb36e1
fmv.d.x f15, x8
li x8, 0xad38b9060317d5f5
fmv.d.x f16, x8
li x8, 0x1dbe06abee28328b
fmv.d.x f17, x8
li x8, 0x733c47b5e775479e
fmv.d.x f18, x8
li x8, 0x62a8bb5916b1f837
fmv.d.x f19, x8
li x8, 0x7aeb9174157bfded
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xad24326f0cc1690a
sd x10, 0(x9)
li x10, 0x65fa6b3fc81899d1
sd x10, 8(x9)
li x10, 0xfb1e0a8f0310a03b
sd x10, 16(x9)
li x10, 0xc8196e0b40303d2a
sd x10, 24(x9)
li x10, 0xa17f98081f31fe2b
sd x10, 32(x9)
li x10, 0x51b7f168fea4d21a
sd x10, 40(x9)
li x10, 0xd6758ee333eb9c52
sd x10, 48(x9)
li x10, 0x944c2c3b2da92179
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x20, x15
and x16, x15, x20
li x16, -7278087025904243404
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, instret, x16
fnmadd.d f15, f18, f13, f18, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x16, x18, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 39
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x16
fmul.s f20, f14, f17, rmm
csrrs x17, fflags, x0
fence.i
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 9(x11)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
fence.i
li x14, -2160389357273958429
csrrc x19, mscratch, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x14
fleq.d x15, f15, f14
csrrs x14, fflags, x0
fli.s f18, 1.25
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x17, x20, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x20, 84
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x17, fcsr, x20
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3227870444 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4117021025 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x20, 245760
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fmul.d f16, f18, f15, rne
csrrs x14, fflags, x0
li x2, 2415919041
c.ldsp x19, 8(sp)
li x11, 2415919068
c.sw x15, 4(x11)
fcvt.s.lu f16, x15, dyn
csrrs x20, fflags, x0
mulhu x20, x16, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x20, x19
fle.d x13, f20, f20
csrrs x15, fflags, x0
fsgnjn.d f18, f20, f13
csrrs x16, fflags, x0
fsub.s f17, f18, f18, rdn
csrrs x13, fflags, x0
li x9, 2415919039
lwu x14, 14(x9)
slliw x18, x16, 30
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remu x14, x13, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 725358880787691439 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x19, mscratch, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvtmod.w.d x19, f16, rtz
csrrs x18, fflags, x0
fcvt.wu.d x20, f13, rne
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f19, 0.375
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, rup
csrrs x15, fflags, x0
fence.i
fminm.d f20, f17, f13
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 6(x12)
c.andi x14, -14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.w x19, f17
csrrs x15, fflags, x0
fence io, ow
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x20, x19, x18
csrrsi x14, dcsr, 11
fdiv.s f16, f16, f20, dyn
csrrs x19, fflags, x0
fcvt.s.wu f16, x13, rne
csrrs x19, fflags, x0
mulh x18, x15, x13
fence.i
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x13
c.or x15, x14
li x9, 2415919056
fsw f14, 9(x9)
csrrs x19, fflags, x0
fence.i
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x16, x18
sltiu x13, x18, 1605
sra x14, x17, x20
fence.i
fcvt.d.s f17, f14
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fmv.x.w x15, f18
csrrs x19, fflags, x0
li x10, 2415919061
lwu x17, 14(x10)
c.xor x14, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x16
fleq.s x14, f19, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x18, 0xd
mulw x16, x18, x15
fcvt.s.l f16, x20, dyn
csrrs x19, fflags, x0
fadd.s f20, f15, f14, rdn
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
c.li x15, 9
fence.i
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sltiu x20, x20, 1256
feq.s x18, f19, f19
csrrs x15, fflags, x0
srliw x15, x16, 15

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
