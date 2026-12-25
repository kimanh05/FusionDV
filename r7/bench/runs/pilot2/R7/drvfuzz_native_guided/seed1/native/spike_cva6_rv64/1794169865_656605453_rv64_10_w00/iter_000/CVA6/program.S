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
li x13, 0x5239b47f31eb03b
li x14, 0xcc78ebb4a829666f
li x15, 0x29094b952560a76a
li x16, 0x4c9a986c594799a3
li x17, 0x79463e6dfaa4e43d
li x18, 0xdb213ee16e6a5583
li x19, 0x3e7cd426f0d208b8
li x20, 0xe0427d2282133a06
li x8, 0x7b6e556995526356
fmv.d.x f13, x8
li x8, 0x7fba52d59d363743
fmv.d.x f14, x8
li x8, 0x5ce128554886cc70
fmv.d.x f15, x8
li x8, 0x448d67e73b28b0c
fmv.d.x f16, x8
li x8, 0xfb8cef2a4fa6c58c
fmv.d.x f17, x8
li x8, 0xac35e91b5076e959
fmv.d.x f18, x8
li x8, 0x598bc3e969a27bed
fmv.d.x f19, x8
li x8, 0x777407a4ef95bdb0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa6b5c1ef1bcb9639
sd x10, 0(x9)
li x10, 0xf2e829e7ea7d5b84
sd x10, 8(x9)
li x10, 0xe3f2e001601ae3b
sd x10, 16(x9)
li x10, 0x1cc8d3ccc5db5674
sd x10, 24(x9)
li x10, 0x70a4f1d3824fae7c
sd x10, 32(x9)
li x10, 0x80dae733b27e9b9f
sd x10, 40(x9)
li x10, 0x4d71b223653097d0
sd x10, 48(x9)
li x10, 0x486cf1d17083cacb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x13, -22
slliw x19, x20, 21
srai x13, x17, 34
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x13
fcvt.s.l f14, x17, rmm
csrrs x15, fflags, x0
fmv.w.x f16, x16
csrrs x16, fflags, x0
fcvt.wu.s x18, f18, dyn
csrrs x18, fflags, x0
fence.i
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x18
fence.i
divuw x16, x13, x17
csrrwi x13, instret, 1
fcvtmod.w.d x14, f16, rtz
csrrs x14, fflags, x0
li x10, 2415919066
c.ld x14, 8(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rmm
csrrs x18, fflags, x0
csrrsi x13, mscratch, 23
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x17, x14, x13
slliw x20, x17, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x16, x13, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fcvt.lu.s x17, f15, rup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x16, x13, x19
fltq.s x18, f13, f18
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x15, x13, -407
c.addi16sp sp, 16
fnmsub.s f19, f19, f16, f18, rtz
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f20, 4.0
csrrs x13, fflags, x0
fmadd.d f13, f18, f16, f14, rmm
csrrs x18, fflags, x0
fnmadd.s f16, f18, f20, f19, rdn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f17, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x15, x15, x16
fnmsub.d f18, f15, f19, f14, rdn
csrrs x15, fflags, x0
froundnx.d f18, f17, rdn
csrrs x18, fflags, x0
fence.i
c.or x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.ebreak
fence.i
fence.i
and x13, x13, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x16
fence.i
csrrci x14, frm, 0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
or x18, x14, x19
c.subw x14, x15
fmv.w.x f16, x15
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x19, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
mul x16, x13, x20
fmv.d.x f15, x14
csrrs x18, fflags, x0
fence.i
c.subw x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x20, x13
c.srai x14, 8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f13, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.s x17, f13
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x16, x19, 17
flt.s x14, f20, f15
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x19, x14
c.li x15, 14
slliw x17, x14, 14
c.addw x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, rtz
csrrs x16, fflags, x0
divuw x15, x15, x20
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x15, x17
fnmadd.s f16, f19, f19, f16, rdn
csrrs x17, fflags, x0
li x10, 2415919032
c.lw x13, 12(x10)
li x8, 2415919059
c.sw x13, 4(x8)
fence.i
fleq.s x14, f14, f16
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x14
fmv.x.d x19, f13
csrrs x15, fflags, x0
li x10, 2415919036
fld f18, 6(x10)
csrrs x17, fflags, x0
fltq.d x15, f20, f19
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
