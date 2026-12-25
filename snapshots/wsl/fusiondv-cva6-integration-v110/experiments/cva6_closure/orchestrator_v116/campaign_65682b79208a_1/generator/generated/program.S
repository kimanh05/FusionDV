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
li x13, 0x8045b1fcb556bfb7
li x14, 0xa45bb36df3e2b6cc
li x15, 0x2f3abf1d42d1043
li x16, 0x7c6a8481c201d151
li x17, 0x3ed6a55d21dc357b
li x18, 0xa0b869b11ee8b80f
li x19, 0x88478aaf49eb4946
li x20, 0x1285b1b18fd2a6f0
li x8, 0x34b3c3f6f853e825
fmv.d.x f13, x8
li x8, 0xd4b0a639cab588fe
fmv.d.x f14, x8
li x8, 0xa81c0ac9dd6021e
fmv.d.x f15, x8
li x8, 0x57fd200212982496
fmv.d.x f16, x8
li x8, 0xe4ae421fa2837c85
fmv.d.x f17, x8
li x8, 0x35f62239d82ca4a5
fmv.d.x f18, x8
li x8, 0x458ed04503b8243a
fmv.d.x f19, x8
li x8, 0x2a2b52469f491b86
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8bf69be61502f9bb
sd x10, 0(x9)
li x10, 0x42dce138b215df69
sd x10, 8(x9)
li x10, 0x8eeabd2af7559eb3
sd x10, 16(x9)
li x10, 0x761be9f66616da16
sd x10, 24(x9)
li x10, 0x1395fc1258d78af8
sd x10, 32(x9)
li x10, 0x44ffe6135332935
sd x10, 40(x9)
li x10, 0xd2f2cff04f060b6e
sd x10, 48(x9)
li x10, 0xf2b67fa2fe316ccb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
srli x17, x18, 34
ori x13, x20, 1776
mulw x20, x16, x18
li x12, 2415919051
lb x20, 16(x12)
fcvt.s.l f19, x14, dyn
csrrs x14, fflags, x0
li x8, 2415919066
lwu x20, 10(x8)
froundnx.d f16, f17, dyn
csrrs x15, fflags, x0
li x10, 2415919046
ld x18, 4(x10)
li x9, 2415919056
lhu x13, 8(x9)
divw x13, x18, x13
fmax.d f14, f19, f18
csrrs x16, fflags, x0
addiw x17, x16, -229
fsgnjx.d f17, f14, f14
csrrs x15, fflags, x0
mul x17, x16, x17
mulh x18, x14, x13
fcvt.d.s f15, f18
csrrs x14, fflags, x0
fmin.d f18, f13, f18
csrrs x15, fflags, x0
c.or x13, x14
fadd.s f14, f19, f14, rtz
csrrs x20, fflags, x0
fmadd.d f13, f17, f14, f15, rne
csrrs x16, fflags, x0
xori x20, x15, 1689
c.srli x14, 16
csrrci x17, time, 10
fence.i
fminm.s f19, f16, f14
csrrs x17, fflags, x0
divw x15, x18, x13
fadd.s f17, f16, f17, dyn
csrrs x19, fflags, x0
li x12, 2415919050
c.lw x15, 16(x12)
li x2, 2415919039
c.ldsp x18, 8(sp)
xori x15, x20, 500
fsgnjn.s f15, f18, f13
csrrs x15, fflags, x0
c.slli x16, 52
sra x17, x18, x20
fcvt.lu.s x20, f15, rdn
csrrs x16, fflags, x0
or x15, x17, x13
fence.i
c.addi16sp sp, 16
li x11, 2415919058
fsw f16, 9(x11)
csrrs x17, fflags, x0
sra x17, x20, x15
fmul.s f19, f19, f18, rne
csrrs x20, fflags, x0
fmul.d f13, f17, f18, rdn
csrrs x13, fflags, x0
divu x15, x16, x17
c.addi x19, -13
fmaxm.s f14, f20, f19
csrrs x19, fflags, x0
fmadd.s f15, f17, f14, f16, dyn
csrrs x13, fflags, x0
ori x17, x19, -1459
divw x14, x20, x20
rem x14, x16, x19
fence.i
li x8, 2415919052
ld x20, 1(x8)
fsqrt.s f19, f14, rup
csrrs x13, fflags, x0
li x17, 126
csrrw x17, fcsr, x17
fence.i
fence.i
fcvt.d.w f15, x13
csrrs x20, fflags, x0
c.ebreak
fle.d x16, f19, f17
csrrs x18, fflags, x0
fli.s f13, 256.0
csrrs x16, fflags, x0
fli.d f18, inf
csrrs x15, fflags, x0
li x18, 6105468951187823774
csrrw x16, time, x18
fclass.s x18, f15
csrrs x18, fflags, x0
fcvt.l.d x15, f17, rup
csrrs x14, fflags, x0
addw x18, x15, x15
fmv.x.w x14, f18
csrrs x16, fflags, x0
divu x13, x13, x16
fence or, o
li x11, 2415919044
c.sd x13, 8(x11)
remuw x19, x18, x17
fmin.s f17, f20, f18
csrrs x16, fflags, x0
c.subw x15, x15
fcvt.d.wu f20, x14
csrrs x19, fflags, x0
c.xor x14, x13
li x2, 2415919038
c.sdsp x16, 8(sp)
li x10, 2415919067
c.sd x14, 8(x10)
xori x15, x19, -298
fmul.d f16, f16, f19, rdn
csrrs x17, fflags, x0
c.li x19, 2
fmadd.d f17, f16, f16, f15, dyn
csrrs x18, fflags, x0
fence.i
fmax.d f17, f20, f15
csrrs x18, fflags, x0
fsgnjn.d f14, f15, f14
csrrs x20, fflags, x0
fcvtmod.w.d x13, f15, rtz
csrrs x15, fflags, x0
froundnx.s f19, f18, dyn
csrrs x14, fflags, x0
fence.i
fnmadd.s f20, f16, f16, f14, rup
csrrs x18, fflags, x0
c.slli x15, 9
c.xor x15, x15
remu x16, x17, x13
li x20, 36
csrrc x17, fcsr, x20
fclass.s x13, f16
csrrs x15, fflags, x0
add x19, x16, x19
divu x16, x19, x16
fmsub.d f15, f13, f13, f15, rtz
csrrs x16, fflags, x0
fmax.d f17, f17, f20
csrrs x19, fflags, x0
fence.i
fence.i
fence.i
li x12, 2415919057
fsd f17, 6(x12)
csrrs x16, fflags, x0
rem x19, x19, x14
flt.s x19, f20, f13
csrrs x13, fflags, x0
fnmsub.s f14, f18, f15, f13, dyn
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
