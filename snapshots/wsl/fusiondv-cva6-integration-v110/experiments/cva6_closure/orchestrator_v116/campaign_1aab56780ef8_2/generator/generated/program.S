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
li x13, 0xfca84a07c5d1f974
li x14, 0x8090554cb30d7e76
li x15, 0x1051c45518650e02
li x16, 0x75c2857fbb236aeb
li x17, 0x3ccf6dcb9778b8e4
li x18, 0xc0816e0e93f5dee7
li x19, 0xd96758399b6399cf
li x20, 0x73324dcca00e65fb
li x8, 0xeb773fb8721f0c7c
fmv.d.x f13, x8
li x8, 0x9da7ccd545fd75e4
fmv.d.x f14, x8
li x8, 0xbb83a1308e3e9423
fmv.d.x f15, x8
li x8, 0x51a89b3af249838a
fmv.d.x f16, x8
li x8, 0xe20586057b23ff81
fmv.d.x f17, x8
li x8, 0xd099b5832b3b015e
fmv.d.x f18, x8
li x8, 0xadebfc1dfd346096
fmv.d.x f19, x8
li x8, 0x369b52456281eeb0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x127a8a97d6eb465c
sd x10, 0(x9)
li x10, 0x98142e6ea7b76325
sd x10, 8(x9)
li x10, 0x1730b4b21a5e3635
sd x10, 16(x9)
li x10, 0x700811586d694673
sd x10, 24(x9)
li x10, 0x609c9ae7de64fcc
sd x10, 32(x9)
li x10, 0x977231c54e5047
sd x10, 40(x9)
li x10, 0xa0a38c7b85acac8b
sd x10, 48(x9)
li x10, 0x1f2efc40597d6ce3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.w.x f14, x14
csrrs x16, fflags, x0
fmin.s f17, f19, f19
csrrs x14, fflags, x0
fcvt.lu.d x13, f17, rmm
csrrs x14, fflags, x0
srliw x14, x18, 14
fcvt.w.s x13, f17, dyn
csrrs x14, fflags, x0
fle.d x20, f18, f16
csrrs x18, fflags, x0
fmaxm.d f15, f16, f14
csrrs x15, fflags, x0
fli.d f20, 0x1.0p-4
csrrs x14, fflags, x0
fclass.s x15, f16
csrrs x14, fflags, x0
li x8, 2415919061
lbu x15, 0(x8)
fle.s x13, f20, f19
csrrs x16, fflags, x0
fence.i
c.nop
fltq.s x19, f18, f20
csrrs x16, fflags, x0
addiw x14, x19, 769
fsub.d f13, f13, f19, rup
csrrs x15, fflags, x0
fence.i
slti x19, x17, 555
fminm.s f14, f17, f17
csrrs x15, fflags, x0
li x9, 2415919052
sd x17, 5(x9)
fadd.s f17, f17, f20, rup
csrrs x14, fflags, x0
mul x15, x18, x16
fmax.d f13, f15, f18
csrrs x16, fflags, x0
fnmsub.s f18, f20, f14, f20, rtz
csrrs x20, fflags, x0
fmax.d f19, f14, f14
csrrs x20, fflags, x0
fcvt.l.s x13, f20, rmm
csrrs x15, fflags, x0
fltq.d x13, f17, f17
csrrs x18, fflags, x0
fmadd.s f14, f20, f19, f15, dyn
csrrs x17, fflags, x0
xori x17, x20, -1543
div x18, x18, x18
li x20, 1074267328
csrrs x19, dcsr, x20
c.srli x15, 17
fmin.s f15, f17, f20
csrrs x15, fflags, x0
fcvt.d.lu f18, x16, rdn
csrrs x20, fflags, x0
fround.s f16, f17, rup
csrrs x15, fflags, x0
fnmsub.s f20, f16, f18, f20, rne
csrrs x15, fflags, x0
sltu x17, x13, x15
ori x17, x15, 168
mulhsu x13, x16, x20
flt.d x19, f18, f15
csrrs x19, fflags, x0
csrrsi x14, dscratch1, 22
li x2, 2415919055
c.ldsp x16, 8(sp)
slti x14, x18, -430
sltiu x17, x20, -1792
andi x20, x14, -48
li x9, 2415919061
lh x14, 1(x9)
fence.i
slli x19, x14, 14
fmin.d f20, f17, f19
csrrs x14, fflags, x0
fround.s f18, f18, rup
csrrs x15, fflags, x0
c.xor x13, x15
fence.i
sltu x16, x16, x14
remuw x19, x17, x14
fence.i
c.ebreak
fence o, irw
remuw x14, x19, x14
froundnx.d f18, f17, dyn
csrrs x14, fflags, x0
remw x15, x19, x15
fmaxm.d f19, f14, f19
csrrs x20, fflags, x0
fcvt.w.d x17, f15, rup
csrrs x14, fflags, x0
c.srai x14, 17
flt.d x15, f15, f13
csrrs x13, fflags, x0
fence.i
remu x14, x17, x20
fsgnjn.s f19, f20, f19
csrrs x15, fflags, x0
remu x17, x15, x17
fcvtmod.w.d x19, f20, rtz
csrrs x20, fflags, x0
fcvt.s.wu f15, x14, rtz
csrrs x20, fflags, x0
mulhsu x19, x14, x18
mulhsu x20, x15, x20
mulhu x19, x19, x17
fence.i
li x10, 2415919069
lh x16, 10(x10)
fltq.d x20, f18, f19
csrrs x20, fflags, x0
fence.i
fsqrt.d f20, f13, dyn
csrrs x20, fflags, x0
li x11, 2415919059
flw f14, 5(x11)
csrrs x16, fflags, x0
c.srai x13, 39
li x9, 2415919059
lhu x20, 13(x9)
li x2, 2415919065
c.lwsp x17, 16(sp)
remuw x15, x18, x17
li x12, 2415919065
lwu x19, 5(x12)
li x2, 2415919038
c.swsp x14, 8(sp)
c.srli x13, 4
li x2, 2415919046
c.sdsp x13, 8(sp)
sraiw x16, x13, 19
div x18, x16, x20
fence.i
fence.i
csrrwi x16, dpc, 28
c.xor x13, x15
srli x13, x17, 39
fle.d x13, f15, f16
csrrs x19, fflags, x0
fmul.s f13, f17, f13, rtz
csrrs x19, fflags, x0
fmin.d f14, f19, f16
csrrs x17, fflags, x0
fmax.s f17, f17, f17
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
