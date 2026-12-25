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
li x13, 0x24dbb51934d0a761
li x14, 0xae0a79eea7d3f06f
li x15, 0xfcb70e6c4f2e2d73
li x16, 0x58bbac373e318728
li x17, 0x66d7df234d7652dd
li x18, 0x916a52db6383c277
li x19, 0x79356edcf6fe3f4e
li x20, 0x8255ae8e8b048e55
li x8, 0xfba8a709c9f44fb7
fmv.d.x f13, x8
li x8, 0x498ce06dddf1057
fmv.d.x f14, x8
li x8, 0xf16ac2f7988a7611
fmv.d.x f15, x8
li x8, 0x894976c3426ece2a
fmv.d.x f16, x8
li x8, 0xb8ee501e1e13c5ad
fmv.d.x f17, x8
li x8, 0x65ee16d4473ab98
fmv.d.x f18, x8
li x8, 0x793ae2f4d5788b52
fmv.d.x f19, x8
li x8, 0xda75724c944940c6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe1b0f3991d56d9e2
sd x10, 0(x9)
li x10, 0x5c94b2704f030dac
sd x10, 8(x9)
li x10, 0xd40f195b408874c
sd x10, 16(x9)
li x10, 0x1aae7bae39176b6
sd x10, 24(x9)
li x10, 0xe0eadfd530f4e901
sd x10, 32(x9)
li x10, 0xd069d045c7fd71d7
sd x10, 40(x9)
li x10, 0xfb989e6cbbfbbd4a
sd x10, 48(x9)
li x10, 0xdacfa8d315b70ec1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
mul x17, x18, x20
add x18, x20, x15
fsgnjn.s f16, f15, f20
csrrs x15, fflags, x0
c.srai x13, 42
fnmsub.s f15, f17, f15, f15, rup
csrrs x13, fflags, x0
li x10, 2415919059
sb x17, 4(x10)
li x8, 2415919057
c.sd x15, 8(x8)
c.ebreak
slliw x13, x16, 24
fence.i
fence.i
addiw x19, x20, -1037
li x11, 2415919060
lhu x13, 12(x11)
mulhsu x16, x15, x18
c.subw x13, x13
fence.i
fltq.d x16, f17, f13
csrrs x19, fflags, x0
c.nop
c.andi x13, 12
fmv.x.w x15, f19
csrrs x18, fflags, x0
fmaxm.s f14, f19, f20
csrrs x19, fflags, x0
li x8, 2415919037
lh x18, 13(x8)
divuw x18, x18, x18
c.slli x17, 15
c.andi x13, -30
div x13, x17, x15
fdiv.s f15, f13, f13, rmm
csrrs x15, fflags, x0
fence.i
fmadd.d f15, f15, f15, f16, rup
csrrs x20, fflags, x0
addw x14, x15, x15
fsub.s f17, f15, f15, rmm
csrrs x18, fflags, x0
fadd.d f19, f13, f18, rtz
csrrs x15, fflags, x0
fence.i
fmaxm.d f19, f13, f18
csrrs x16, fflags, x0
fcvt.lu.d x18, f17, rmm
csrrs x19, fflags, x0
li x9, 2415919039
sh x20, 15(x9)
c.lui x13, 0xfffe0
fence.i
c.subw x15, x13
fence.i
li x2, 2415919057
c.swsp x20, 16(sp)
fcvtmod.w.d x19, f13, rtz
csrrs x14, fflags, x0
mul x18, x14, x14
li x8, 2415919048
fsw f20, 16(x8)
csrrs x17, fflags, x0
fcvt.d.lu f20, x14, rtz
csrrs x15, fflags, x0
fcvt.w.s x13, f17, rtz
csrrs x19, fflags, x0
li x12, 2415919061
fsd f16, 12(x12)
csrrs x19, fflags, x0
divu x19, x18, x13
fminm.s f16, f13, f15
csrrs x14, fflags, x0
divw x19, x18, x15
fmax.d f20, f15, f15
csrrs x20, fflags, x0
sltu x15, x16, x20
fmadd.s f19, f16, f14, f15, dyn
csrrs x16, fflags, x0
fadd.s f13, f19, f14, rup
csrrs x17, fflags, x0
c.addi x14, -19
fcvt.d.wu f18, x16
csrrs x20, fflags, x0
fcvt.d.w f14, x16
csrrs x20, fflags, x0
fence.i
li x11, 2415919035
fld f18, 10(x11)
csrrs x16, fflags, x0
froundnx.s f20, f14, rtz
csrrs x18, fflags, x0
fsgnj.s f13, f15, f14
csrrs x18, fflags, x0
rem x16, x16, x20
li x8, 2415919035
c.ld x15, 0(x8)
fcvt.lu.d x17, f17, dyn
csrrs x14, fflags, x0
fmv.x.w x15, f15
csrrs x17, fflags, x0
fmv.x.w x13, f15
csrrs x19, fflags, x0
div x13, x19, x19
fround.s f13, f15, dyn
csrrs x19, fflags, x0
lui x16, 1044480
c.ebreak
li x10, 2415919059
sd x13, 2(x10)
li x2, 2415919070
c.sdsp x18, 0(sp)
li x12, 2415919048
c.lw x14, 0(x12)
fence.i
fcvt.w.s x14, f18, rne
csrrs x20, fflags, x0
fround.s f17, f13, dyn
csrrs x13, fflags, x0
fcvt.d.s f18, f15
csrrs x19, fflags, x0
c.addi x14, 8
fcvt.l.d x20, f13, dyn
csrrs x13, fflags, x0
li x9, 2415919067
lwu x17, 11(x9)
remuw x16, x15, x13
fsgnjn.d f19, f14, f17
csrrs x18, fflags, x0
fmv.d.x f19, x18
csrrs x19, fflags, x0
srlw x16, x13, x19
mulw x18, x19, x19
fcvt.d.w f15, x18
csrrs x20, fflags, x0
fdiv.d f16, f19, f13, dyn
csrrs x19, fflags, x0
add x13, x19, x17
fence.i
fmul.s f16, f14, f13, dyn
csrrs x14, fflags, x0
mulhu x14, x20, x13
div x17, x15, x14
li x8, 2415919059
lh x20, 2(x8)
c.addiw x17, -10
csrrci x14, dscratch1, 8
fmul.d f18, f15, f13, dyn
csrrs x19, fflags, x0
fmax.s f13, f20, f16
csrrs x18, fflags, x0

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
