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
li x13, 0x1bb59fd8d4113b2b
li x14, 0xd9b82d6e814db9f2
li x15, 0x7441f5a8febd3a2e
li x16, 0xcd59d191b2362ef5
li x17, 0x166e746a0a927ffd
li x18, 0x4bb5a1961d9a53f
li x19, 0xa9f3cd9e38d68441
li x20, 0xe470feaa58d46779
li x8, 0x8804cd960e5f2540
fmv.d.x f13, x8
li x8, 0x9756cc0327c7fc83
fmv.d.x f14, x8
li x8, 0x32b7a4ca832e1b6e
fmv.d.x f15, x8
li x8, 0xd5ea96ed243b1bef
fmv.d.x f16, x8
li x8, 0x42dd942812659baf
fmv.d.x f17, x8
li x8, 0x882a139f2aeccc09
fmv.d.x f18, x8
li x8, 0xf68a1a514f3f80f6
fmv.d.x f19, x8
li x8, 0xc1f89332b9526366
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa6aa4bf475c0178a
sd x10, 0(x9)
li x10, 0x8e7ac97e71de4e30
sd x10, 8(x9)
li x10, 0x126a963139d210f0
sd x10, 16(x9)
li x10, 0xd97d75115baec811
sd x10, 24(x9)
li x10, 0x9a8cb7a449c04f99
sd x10, 32(x9)
li x10, 0xedee1855b8d937e
sd x10, 40(x9)
li x10, 0x912c6ad2230d53f6
sd x10, 48(x9)
li x10, 0x65c9327af6d88a78
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x15, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x20, x16
fmin.d f18, f13, f19
csrrs x16, fflags, x0
andi x20, x17, 428
fmadd.d f15, f19, f16, f20, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032
c.sd x15, 16(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, rup
csrrs x13, fflags, x0
fence.i
srlw x15, x13, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x13
c.subw x13, x15
xori x19, x14, -184
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x18, rne
csrrs x17, fflags, x0
fence.i
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x12)
li x2, 2415919047
c.swsp x14, 0(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fence.i
slli x17, x14, 39
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x17, x14, x17
fsqrt.d f18, f15, rup
csrrs x18, fflags, x0
divw x14, x19, x16
csrrwi x17, fcsr, 28
c.addi16sp sp, 16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, rne
csrrs x18, fflags, x0
fcvt.s.w f15, x19, rup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x16
slli x19, x13, 38
fcvt.w.s x17, f14, rup
csrrs x20, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 13(x12)
c.mv x13, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rup
csrrs x14, fflags, x0
fminm.d f20, f18, f13
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 13(x12)
remu x18, x15, x16
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 12(x8)
csrrs x14, fflags, x0
fence.i
fence.i
c.li x16, 29
fcvt.d.l f19, x19, dyn
csrrs x17, fflags, x0
li x11, 2415919049
flw f19, 12(x11)
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x15, fflags, x0
sltu x14, x20, x19
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x20
fsgnjn.d f19, f19, f13
csrrs x18, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
srli x16, x17, 23
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fmul.d f16, f17, f19, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
xor x17, x15, x14
csrrsi x18, frm, 17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x18, x15
feq.s x14, f14, f14
csrrs x20, fflags, x0
mul x17, x19, x20
fcvt.s.w f19, x19, rmm
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x18, x20
mulh x15, x19, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3463804562411095037 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 348352785904618054 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
sraw x17, x19, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x20, x20, x15
fleq.d x19, f16, f14
csrrs x15, fflags, x0
li x11, 2415919066
ld x13, 8(x11)
fdiv.s f18, f17, f16, rtz
csrrs x14, fflags, x0
sra x16, x14, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x15, f15, f17
csrrs x16, fflags, x0
c.nop
fcvt.d.w f18, x13
csrrs x13, fflags, x0
c.mv x16, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 0(x12)
csrrs x17, fflags, x0
fnmsub.s f18, f15, f14, f16, rup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, dyn
csrrs x15, fflags, x0
fmaxm.s f15, f13, f20
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 1(x10)
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
xori x13, x18, 838
fcvt.lu.s x16, f15, dyn
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x14
csrrci x16, dscratch1, 19
c.subw x13, x14
li x9, 2415919038
sh x20, 7(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addi x15, 3
mulhu x14, x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919053
c.swsp x16, 12(sp)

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
