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
li x13, 0x558326babffca982
li x14, 0x4b45c25e7cd5d7db
li x15, 0xb2cd7e01a60d8cd4
li x16, 0x7919c06d29597627
li x17, 0xd50bbd6629edcec2
li x18, 0x39cff480f6fdc03
li x19, 0x31a009761d1f5054
li x20, 0x35e22f2c9d139515
li x8, 0x9605d30c1c074fb1
fmv.d.x f13, x8
li x8, 0x17150910afb2699
fmv.d.x f14, x8
li x8, 0x2dd856e9bf4c1b6f
fmv.d.x f15, x8
li x8, 0x3d111b2dc74334ce
fmv.d.x f16, x8
li x8, 0xa21765fb0087fa18
fmv.d.x f17, x8
li x8, 0x90aee0738c5d16d
fmv.d.x f18, x8
li x8, 0xf305da3b5e75e99b
fmv.d.x f19, x8
li x8, 0x95cf0c6fcf7efe33
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7a17010a27a31226
sd x10, 0(x9)
li x10, 0xdb463d32a8d3fd4a
sd x10, 8(x9)
li x10, 0x1254940b08a25c6
sd x10, 16(x9)
li x10, 0xa8d0a38ef487bb01
sd x10, 24(x9)
li x10, 0x4f78a06f5fd9c700
sd x10, 32(x9)
li x10, 0xa16cdf57ff53b607
sd x10, 40(x9)
li x10, 0x8d3fec8cd6158c67
sd x10, 48(x9)
li x10, 0x14d0c74d5143d49b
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
fclass.s x13, f15
csrrs x13, fflags, x0
fmadd.s f19, f19, f18, f15, rmm
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f15, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x19, f17, f15
csrrs x19, fflags, x0
csrrwi x15, fcsr, 4
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.li x13, 14
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 4(x8)
csrrs x20, fflags, x0
fmaxm.d f20, f16, f18
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x17, x18, x13
li x11, 2415919061
fsd f15, 7(x11)
csrrs x16, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x8)
fltq.s x20, f14, f19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x14, dscratch1, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 2415919047
c.sdsp x16, 16(sp)
subw x13, x13, x17
fminm.s f14, f20, f17
csrrs x16, fflags, x0
c.mv x17, x13
li x2, 2415919055
c.lwsp x19, 12(sp)
fli.d f16, 0x1.0p-7
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x17, x16, x19
fcvt.s.w f17, x19, rmm
csrrs x16, fflags, x0
li x13, -9223372036854775783
csrrw x17, mcause, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x15, x15
li x12, 2415919052
fsw f14, 11(x12)
csrrs x13, fflags, x0
csrrwi x18, mtval, 8
fence.i
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x16
mul x13, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.d x15, f20
csrrs x16, fflags, x0
mulw x20, x18, x16
xori x14, x14, -1545
fence.tso
fence.i
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mul x17, x20, x14
fcvt.d.s f20, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f13, 0x1.0p-3
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x17
divu x15, x18, x19
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 14(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f16, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.lu.d x18, f15, rmm
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 14(x8)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.s f14, f15, f15, dyn
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rdn
csrrs x14, fflags, x0
li x2, 2415919068
c.ldsp x17, 0(sp)
fcvt.lu.d x16, f15, rtz
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x15
and x16, x13, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f14, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x14, 0x1d
flt.s x20, f18, f14
csrrs x13, fflags, x0
fence.i
divuw x14, x19, x20
c.lui x14, 0x1a
c.nop
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, 16
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 11(x11)
fmin.d f17, f14, f15
csrrs x16, fflags, x0
add x13, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
slli x15, x18, 30
c.nop
fround.d f14, f13, rmm
csrrs x20, fflags, x0
c.andi x13, -31
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 0(sp)
mulw x14, x18, x17
srl x16, x20, x17
li x11, 2415919062
sb x18, 11(x11)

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
