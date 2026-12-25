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
li x13, 0x42a246e949cdf5d4
li x14, 0x835d9cd31d1ee430
li x15, 0x642a826ab164bd7d
li x16, 0x8b9e361897b13e18
li x17, 0xe17b37afa5a0e6fd
li x18, 0x6684383b71e72f41
li x19, 0xb1670bc8fd52c4a8
li x20, 0x5a58599cfba9f5ac
li x8, 0x152eeed0feaee1a2
fmv.d.x f13, x8
li x8, 0xadea7af85ca07f20
fmv.d.x f14, x8
li x8, 0x54160ef3193849bb
fmv.d.x f15, x8
li x8, 0x8ce0aa148809ee0c
fmv.d.x f16, x8
li x8, 0x28307bc0324689e9
fmv.d.x f17, x8
li x8, 0xc9563379059ff1e7
fmv.d.x f18, x8
li x8, 0x18fb0c34d2c0f907
fmv.d.x f19, x8
li x8, 0x5fb9ce9f0e5beed5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8bdcbcd25c115fd2
sd x10, 0(x9)
li x10, 0x507d819db00bb6b8
sd x10, 8(x9)
li x10, 0x946fd5e7a0169748
sd x10, 16(x9)
li x10, 0x45b3ee0ff2f1640
sd x10, 24(x9)
li x10, 0x1d1c284a7ce1eb62
sd x10, 32(x9)
li x10, 0xa20e8811d685cb0d
sd x10, 40(x9)
li x10, 0x674d708f2df4086d
sd x10, 48(x9)
li x10, 0x40521c2c4959740a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x18
c.andi x13, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x13, x19, x15
fsgnjn.s f19, f14, f16
csrrs x20, fflags, x0
fcvtmod.w.d x14, f17, rtz
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 39
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, dyn
csrrs x20, fflags, x0
fmax.s f19, f13, f19
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x17
csrrs x14, fflags, x0
c.ebreak
c.slli x18, 52
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 54
li x9, 2415919059
lh x14, 7(x9)
c.li x13, 28
fsgnjx.d f17, f14, f20
csrrs x19, fflags, x0
sllw x18, x20, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f13, f15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sraiw x19, x17, 27
fence ow, i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 0(x12)
csrrs x19, fflags, x0
csrrsi x13, mcause, 21
csrrwi x13, dscratch0, 26
c.addw x15, x14
fsgnjx.s f19, f18, f13
csrrs x19, fflags, x0
fminm.s f13, f18, f15
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x10)
fence.i
srai x13, x20, 62
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.d f15, f13, rdn
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.s x18, f18, f15
csrrs x15, fflags, x0
fence.i
lui x15, 815104
fsqrt.d f19, f20, rdn
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x16, 34
c.ebreak
fmin.d f15, f16, f16
csrrs x14, fflags, x0
fmv.w.x f18, x15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f18, f15, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -225513363912516493
csrrc x14, cycle, x16
c.li x14, 19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 0(x9)
fadd.s f14, f13, f13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
sltu x19, x14, x18
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 12(x10)
fcvt.d.l f15, x16, dyn
csrrs x18, fflags, x0
fadd.s f18, f17, f20, rup
csrrs x18, fflags, x0
lui x14, 503808
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x13
li x17, 7
csrrs x18, fflags, x17
fcvt.w.d x18, f13, rdn
csrrs x13, fflags, x0
fcvt.lu.d x16, f19, rmm
csrrs x19, fflags, x0
remw x19, x14, x16
c.or x14, x15
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x18
li x2, 2415919035
c.lwsp x17, 12(sp)
li x11, 2415919032
fsw f19, 9(x11)
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, dyn
csrrs x17, fflags, x0
fmax.s f20, f17, f16
csrrs x20, fflags, x0
fnmsub.d f16, f15, f20, f20, rtz
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x17
addi x18, x16, -1828
div x17, x15, x16
sll x17, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 11
c.lui x17, 0xffffd
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -39046341360573845
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x15, mtval, x14
fcvt.d.wu f18, x13
csrrs x18, fflags, x0
remu x14, x14, x20
sraiw x19, x13, 23
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x20
csrrs x19, fflags, x0
c.slli x19, 7
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x17
c.ebreak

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
