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
li x13, 0x63554cd318f9ca52
li x14, 0xbc99643a2eb8a356
li x15, 0x78f79bb766a3fe71
li x16, 0x3711b86ad656e01a
li x17, 0x1bd50f1c0cee8148
li x18, 0x7aac076fac07f263
li x19, 0xc24c185380a0de3
li x20, 0xf0b672bc979943bb
li x8, 0x6a006a26cf195294
fmv.d.x f13, x8
li x8, 0x2b15f2d67cd91d05
fmv.d.x f14, x8
li x8, 0x7e4272b311516aff
fmv.d.x f15, x8
li x8, 0xd87438acdda8903f
fmv.d.x f16, x8
li x8, 0x3096fc6db208ff22
fmv.d.x f17, x8
li x8, 0xe2c6bed1fea5297c
fmv.d.x f18, x8
li x8, 0x122ee3db57bee028
fmv.d.x f19, x8
li x8, 0xdaac568190d1e0d9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf91fe83e28cb0fb3
sd x10, 0(x9)
li x10, 0x154d01667499d510
sd x10, 8(x9)
li x10, 0x47b62fbc79b7240d
sd x10, 16(x9)
li x10, 0xfb5bdcf9a76a659
sd x10, 24(x9)
li x10, 0x3dd4c7c5af3e78b4
sd x10, 32(x9)
li x10, 0xbb01eac14bfa6f85
sd x10, 40(x9)
li x10, 0xb3b0fb30d103995a
sd x10, 48(x9)
li x10, 0xb388c61047425c98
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
li x2, 2415919048
c.sdsp x20, 16(sp)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 11(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f20, f13, f14
csrrs x13, fflags, x0
andi x19, x19, -1678
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3897698430 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.l f19, x13, rmm
csrrs x14, fflags, x0
fence.i
fence.i
fli.d f18, 1.25
csrrs x20, fflags, x0
fcvt.lu.d x16, f20, dyn
csrrs x14, fflags, x0
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
fsgnjn.d f15, f17, f17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -3094461541297831849
csrrs x18, cycle, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x17
fmadd.s f14, f18, f13, f16, dyn
csrrs x20, fflags, x0
fmax.d f15, f14, f13
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x18, x16, -1233
fcvt.w.d x14, f15, rne
csrrs x17, fflags, x0
fmaxm.d f20, f16, f13
csrrs x14, fflags, x0
fmaxm.s f14, f19, f15
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f20, f16, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.d x16, f20, rmm
csrrs x17, fflags, x0
fsgnjn.s f13, f15, f15
csrrs x18, fflags, x0
fence.i
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 16
fence.i
li x2, 2415919061
c.sdsp x13, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x15, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f16, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
remu x15, x15, x15
fcvt.wu.s x18, f14, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sllw x15, x14, x19
c.addi16sp sp, 16
li x9, 2415919037
c.lw x13, 8(x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x13
c.add x14, x16
li x9, 2415919037
c.sd x13, 16(x9)
li x20, -9223372036854775786
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x20
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x17, x20
fclass.d x15, f15
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f18, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x14, x16, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x13, x14, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
c.li x18, -4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sll x15, x14, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x19, x19
fence.i
c.mv x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.d f13, f17, rmm
csrrs x16, fflags, x0
fmadd.d f19, f20, f15, f15, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x12)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x8)
mulhu x13, x14, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 12
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srai x14, 54
c.add x15, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x14, fflags, x0
fcvt.d.s f15, f18
csrrs x16, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x19, x13
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 3(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.s x18, f19, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x18, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x13, x16
and x15, x20, x16
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
mulh x18, x15, x15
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
