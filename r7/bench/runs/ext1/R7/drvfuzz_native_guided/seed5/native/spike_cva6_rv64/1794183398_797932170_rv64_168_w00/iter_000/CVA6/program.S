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
li x13, 0x2243208434e22388
li x14, 0x5cde69235eb2f7e8
li x15, 0x3355fd2c6c6631cc
li x16, 0xce3a08a469f52665
li x17, 0xa619a59b8a60903f
li x18, 0xdbbbea7d4124b35a
li x19, 0xb5f9d2eeca9eab27
li x20, 0x2588d3ba17fcb8ba
li x8, 0xfa382f065d0fb901
fmv.d.x f13, x8
li x8, 0xa826da9359653c14
fmv.d.x f14, x8
li x8, 0xee8e42a260f639e0
fmv.d.x f15, x8
li x8, 0x69ff1dc57e8e2d5d
fmv.d.x f16, x8
li x8, 0xf3800203c42feb07
fmv.d.x f17, x8
li x8, 0x217c7454657b2346
fmv.d.x f18, x8
li x8, 0x39072d20e269dc54
fmv.d.x f19, x8
li x8, 0xb353fc1273fb5c98
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x49bd3594c7d8c7c4
sd x10, 0(x9)
li x10, 0x9a725db16f9bea36
sd x10, 8(x9)
li x10, 0x29858bdf08878ea3
sd x10, 16(x9)
li x10, 0x58058b0537286cfe
sd x10, 24(x9)
li x10, 0x324745646663f2e4
sd x10, 32(x9)
li x10, 0x42d6cbb17e8f9d59
sd x10, 40(x9)
li x10, 0xbe7eafba7b86c319
sd x10, 48(x9)
li x10, 0x14626cde8443085e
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
fmv.x.w x16, f13
csrrs x18, fflags, x0
add x16, x16, x20
fence.i
fence ior, ow
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fence.i
c.li x17, -31
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 9(x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x20
fsgnjx.d f18, f18, f19
csrrs x14, fflags, x0
fmin.s f13, f18, f18
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x16, f13, f16
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f13, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 3
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x18, frm, x14
c.srai x13, 6
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 515832448 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2024727085 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2552147091716580493 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -14646126046794031 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
addw x15, x17, x18
fnmsub.d f19, f18, f19, f16, rne
csrrs x16, fflags, x0
c.xor x15, x14
c.li x14, -19
fence.i
li x11, 2415919054
sh x18, 10(x11)
fsgnjn.d f17, f18, f18
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 39
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f20, f15, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x17
fsub.s f13, f20, f19, rne
csrrs x13, fflags, x0
rem x13, x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
and x13, x17, x14
c.lui x14, 0xfffef
fcvt.d.wu f13, x18
csrrs x13, fflags, x0
li x11, 2415919053
sw x19, 6(x11)
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x17, x14
fence.tso
li x13, 8481145296969245371
csrrs x20, dscratch1, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f16, f16, f20
csrrs x20, fflags, x0
feq.d x14, f19, f19
csrrs x17, fflags, x0
fsgnjx.d f19, f16, f16
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
fmaxm.d f14, f14, f19
csrrs x14, fflags, x0
li x15, 762135881101584939
csrrs x13, instret, x15
csrrwi x19, mtval2, 16
fnmsub.s f14, f20, f20, f19, rup
csrrs x13, fflags, x0
fmaxm.s f17, f15, f17
csrrs x18, fflags, x0
sub x19, x16, x13
li x8, 2415919053
c.sd x13, 16(x8)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 16(x10)
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x19
fclass.s x18, f15
csrrs x15, fflags, x0
fsgnj.d f16, f19, f20
csrrs x13, fflags, x0
c.li x14, 20
div x15, x14, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x19
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x9)
fcvt.l.s x15, f13, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f17, f18, f19
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence ir, iow
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
flt.d x18, f17, f14
csrrs x17, fflags, x0
fltq.d x13, f13, f18
csrrs x14, fflags, x0
divu x20, x18, x17
li x8, 2415919069
c.sw x13, 0(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.li x16, -21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
divu x19, x19, x18
divu x15, x20, x16
sllw x18, x16, x19
li x12, 2415919061
c.sw x14, 8(x12)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup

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
