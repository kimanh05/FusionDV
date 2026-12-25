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
li x13, 0xd6bfbf6347d6b71b
li x14, 0x3ea2d0e68b0f0443
li x15, 0xfe1b0db80332c0ed
li x16, 0xd7a8498941a0206
li x17, 0xa31bcd7099aa2bf3
li x18, 0x54ec8256866f4d7f
li x19, 0xe304a05e79eba17a
li x20, 0xcddfe7312d54d01
li x8, 0x39916f1a358ec7cc
fmv.d.x f13, x8
li x8, 0x9c11e205e0861083
fmv.d.x f14, x8
li x8, 0x6f07727ce80ead6b
fmv.d.x f15, x8
li x8, 0xa8232bdb2b6e456f
fmv.d.x f16, x8
li x8, 0xf66d68ad61935be
fmv.d.x f17, x8
li x8, 0xb09f3e2a9a4c04b9
fmv.d.x f18, x8
li x8, 0x83cb922af545a8f4
fmv.d.x f19, x8
li x8, 0x95e6fab6d81ddc9f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa6dca9ae2e74ff74
sd x10, 0(x9)
li x10, 0x45f602e0aec6abcf
sd x10, 8(x9)
li x10, 0xb23915b134b5e5b1
sd x10, 16(x9)
li x10, 0x480380752b35dac4
sd x10, 24(x9)
li x10, 0xb5dbeaf0d943dc14
sd x10, 32(x9)
li x10, 0xb4385bf5b1ff4161
sd x10, 40(x9)
li x10, 0xadc2e3e3f7aa8d8b
sd x10, 48(x9)
li x10, 0xd3627c1f0ff436f9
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
fadd.d f19, f17, f19, dyn
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x13, x18
feq.d x19, f20, f18
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 3(x8)
flt.s x17, f14, f14
csrrs x17, fflags, x0
feq.s x14, f13, f13
csrrs x18, fflags, x0
fence.i
fcvt.wu.d x15, f19, rtz
csrrs x15, fflags, x0
c.li x15, 29
mul x13, x18, x20
mulhsu x20, x16, x15
addiw x14, x16, -1333
c.or x13, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
or x18, x20, x14
fence.i
mulhsu x19, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
sraw x13, x20, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rmm
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
and x16, x14, x18
fsgnjn.d f20, f14, f20
csrrs x15, fflags, x0
mulhu x14, x20, x20
fmadd.s f18, f19, f18, f17, rmm
csrrs x15, fflags, x0
fence.i
srli x15, x13, 43
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x20, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 36
slliw x19, x18, 11
fclass.s x18, f17
csrrs x20, fflags, x0
fclass.s x16, f14
csrrs x14, fflags, x0
fmax.d f14, f16, f16
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -28
fence.i
div x16, x13, x18
c.slli x17, 25
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x20, x13, x20
fminm.s f16, f15, f16
csrrs x17, fflags, x0
fmin.s f19, f14, f13
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x13, f18, rmm
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 15
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x14, rmm
csrrs x19, fflags, x0
fence.i
fcvt.lu.s x16, f13, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f15, x18, rtz
csrrs x18, fflags, x0
li x2, 2415919068
c.ldsp x20, 8(sp)
fcvt.s.lu f19, x19, rtz
csrrs x17, fflags, x0
add x16, x14, x19
slt x20, x17, x15
li x12, 2415919042
ld x18, 11(x12)
fmax.d f15, f18, f20
csrrs x15, fflags, x0
li x17, 4926717682151407770
csrrc x14, dscratch1, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x16, x16
c.andi x15, -17
c.nop
fround.s f18, f15, rup
csrrs x14, fflags, x0
csrrwi x14, fcsr, 18
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x19, 7
fcvt.s.w f19, x19, rtz
csrrs x16, fflags, x0
remw x15, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x16, f17, f19
csrrs x20, fflags, x0
fltq.s x20, f20, f16
csrrs x13, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, dyn
csrrs x19, fflags, x0
li x9, 2415919041
fsw f13, 3(x9)
csrrs x19, fflags, x0
c.and x13, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x15, fflags, x0
mulh x20, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fdiv.s f19, f16, f14, rmm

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
