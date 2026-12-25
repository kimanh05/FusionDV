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
li x13, 0xa3f366ab86782472
li x14, 0xa6fd9442abb93aec
li x15, 0x4d877b90ff376328
li x16, 0x6ed280e0af1b2e04
li x17, 0xe6b5e527642416e9
li x18, 0xe06e03068110ffdf
li x19, 0x5eb64c21b16356cf
li x20, 0xeb9774ebeb2bb163
li x8, 0x6015552a94fdba
fmv.d.x f13, x8
li x8, 0x2c04c3efa6310f5
fmv.d.x f14, x8
li x8, 0xafed82eab33197ba
fmv.d.x f15, x8
li x8, 0xf12f811d2071ae02
fmv.d.x f16, x8
li x8, 0x9b0b1cd034c9c2dc
fmv.d.x f17, x8
li x8, 0xd886e536c130cd0b
fmv.d.x f18, x8
li x8, 0xe9b6666cbe831e4f
fmv.d.x f19, x8
li x8, 0xe60acf2114b3c24a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5f537e05726bdef0
sd x10, 0(x9)
li x10, 0x3d212a4923e49b4d
sd x10, 8(x9)
li x10, 0x543e6a71a90f3bf4
sd x10, 16(x9)
li x10, 0x79bcdfba2100a670
sd x10, 24(x9)
li x10, 0x2762faf2a0224fbb
sd x10, 32(x9)
li x10, 0xef8b4aee9cdb573
sd x10, 40(x9)
li x10, 0x1da7a22a12808238
sd x10, 48(x9)
li x10, 0xdd3fc9302cc568ea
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
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 11(x10)
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fcvt.w.s x18, f13, rne
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x18, x18
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x20, x16
fmsub.d f18, f16, f18, f16, rtz
csrrs x20, fflags, x0
xori x19, x16, -693
froundnx.s f16, f18, dyn
csrrs x14, fflags, x0
fcvt.d.l f13, x18, rmm
csrrs x19, fflags, x0
fence.i
fcvt.wu.d x13, f19, dyn
csrrs x18, fflags, x0
remuw x16, x19, x20
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.xor x14, x13
fmaxm.d f14, f18, f20
csrrs x14, fflags, x0
c.srli x15, 5
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rtz
csrrs x13, fflags, x0
sltu x14, x19, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, dyn
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x20
fence.i
divw x13, x17, x20
fmul.d f15, f14, f15, dyn
csrrs x18, fflags, x0
mulh x19, x15, x15
csrrwi x17, dscratch0, 27
fence.i
mulhsu x16, x20, x17
fmaxm.d f13, f14, f14
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x14, x17, x14
fmaxm.d f16, f16, f13
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x15, mtval, 18
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x8)
fence.i
addw x14, x16, x19
csrrwi x17, fflags, 25
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x15, fflags, x0
li x16, 2737064532502603812
csrrs x20, dscratch0, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
ori x13, x14, 700
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 12(x10)
fmv.x.w x17, f19
csrrs x13, fflags, x0
fmv.w.x f17, x14
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x18, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f16, f19, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.sub x13, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x20, -1436
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x20, x20
fmul.s f16, f13, f20, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f17, f14, f13, rtz
csrrs x20, fflags, x0
fcvtmod.w.d x15, f20, rtz
csrrs x20, fflags, x0
fnmsub.d f13, f17, f16, f15, rmm
csrrs x17, fflags, x0
fence.i
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fround.s f15, f18, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x19, fflags, 27
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 0(x8)
li x9, 2415919042
fsw f20, 1(x9)
csrrs x15, fflags, x0
c.addi16sp sp, 16
flt.d x19, f13, f17
csrrs x17, fflags, x0
fcvt.d.s f20, f19
csrrs x17, fflags, x0
fcvt.s.l f16, x20, dyn
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x17
fcvt.wu.d x20, f19, dyn
csrrs x19, fflags, x0
fence.i
fmadd.s f15, f20, f19, f19, dyn
csrrs x14, fflags, x0
li x2, 2415919071
c.swsp x19, 16(sp)
fcvt.s.l f15, x18, rtz
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fcvt.l.s x14, f19, dyn
csrrs x16, fflags, x0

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
