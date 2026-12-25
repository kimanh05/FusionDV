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
li x13, 0xda0b253d5efc4954
li x14, 0xa39848dc2bc2d299
li x15, 0xc45d5708e11f682b
li x16, 0xe2bd56cabe1c2d1
li x17, 0x371411283b222ca5
li x18, 0xffb445a488f39545
li x19, 0xf00732f0372aca91
li x20, 0x39bba4068d6979c2
li x8, 0xd8edd98edae1fbd7
fmv.d.x f13, x8
li x8, 0x221b63730677ab87
fmv.d.x f14, x8
li x8, 0x1f265cd67b6f2c16
fmv.d.x f15, x8
li x8, 0x4067b9e599039bbc
fmv.d.x f16, x8
li x8, 0x77f05c4fc663db91
fmv.d.x f17, x8
li x8, 0xa96a6bfbf0cae49f
fmv.d.x f18, x8
li x8, 0xdd8b2ef755acde24
fmv.d.x f19, x8
li x8, 0xf08773fef0b09cee
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2adca45888746ad2
sd x10, 0(x9)
li x10, 0xba5cd49749ba2a93
sd x10, 8(x9)
li x10, 0x464bd766b6a103f2
sd x10, 16(x9)
li x10, 0x91f02f10b7662314
sd x10, 24(x9)
li x10, 0xfbd93b9c0f178d40
sd x10, 32(x9)
li x10, 0x5f923e36e12d9a0
sd x10, 40(x9)
li x10, 0x2743f4269bd83f36
sd x10, 48(x9)
li x10, 0xe5f1be105aa9ebc3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
div x13, x17, x13
c.add x17, x19
mul x15, x16, x16
slt x19, x17, x14
sraiw x13, x13, 12
li x11, 2415919061
c.sd x13, 16(x11)
fcvt.s.w f20, x18, rdn
csrrs x13, fflags, x0
c.li x18, -32
li x14, 147
csrrs x19, fcsr, x14
fcvt.d.lu f17, x18, dyn
csrrs x13, fflags, x0
fsqrt.d f20, f17, dyn
csrrs x16, fflags, x0
fence.i
fltq.d x16, f16, f14
csrrs x18, fflags, x0
fminm.s f16, f14, f16
csrrs x19, fflags, x0
li x2, 2415919035
c.sdsp x19, 8(sp)
fmv.x.d x16, f13
csrrs x14, fflags, x0
fnmsub.s f16, f17, f16, f17, rdn
csrrs x15, fflags, x0
fmv.x.d x16, f15
csrrs x20, fflags, x0
fcvt.s.d f14, f18, rmm
csrrs x18, fflags, x0
fnmsub.s f15, f18, f20, f13, rtz
csrrs x14, fflags, x0
andi x17, x17, 1008
froundnx.s f19, f17, rup
csrrs x20, fflags, x0
mulh x13, x15, x15
fence.i
fence.i
mulhsu x15, x19, x17
slliw x17, x16, 0
c.ebreak
li x2, 2415919035
c.sdsp x19, 16(sp)
slli x17, x14, 8
fmax.s f17, f19, f20
csrrs x20, fflags, x0
fence.i
and x19, x17, x18
li x8, 2415919051
sh x14, 6(x8)
div x18, x16, x19
fle.d x18, f14, f13
csrrs x19, fflags, x0
slti x17, x14, -46
mul x13, x15, x15
li x11, 2415919054
c.ld x15, 0(x11)
remuw x13, x20, x14
c.addiw x17, 30
fcvt.s.d f15, f19, rup
csrrs x18, fflags, x0
fmul.s f15, f19, f13, dyn
csrrs x16, fflags, x0
li x8, 2415919041
flw f15, 16(x8)
csrrs x14, fflags, x0
flt.s x15, f18, f14
csrrs x15, fflags, x0
flt.d x13, f18, f16
csrrs x16, fflags, x0
froundnx.s f13, f20, dyn
csrrs x14, fflags, x0
li x8, 2415919033
sh x14, 4(x8)
rem x18, x14, x13
c.mv x15, x19
fcvt.s.w f16, x15, dyn
csrrs x20, fflags, x0
remw x20, x17, x20
c.mv x14, x18
c.srai x13, 37
c.xor x13, x15
or x17, x20, x20
li x18, -9223372036854775792
csrrs x16, mcause, x18
c.and x15, x14
li x8, 2415919070
c.lw x13, 8(x8)
and x16, x20, x17
fcvt.s.d f17, f14, rup
csrrs x14, fflags, x0
or x16, x16, x19
fcvt.d.w f17, x19
csrrs x13, fflags, x0
mulw x20, x20, x17
fmin.d f20, f13, f18
csrrs x20, fflags, x0
c.srli x15, 36
fcvt.d.s f17, f16
csrrs x20, fflags, x0
li x13, -4417295637626975105
csrrs x16, mscratch, x13
fence.i
add x14, x13, x20
li x2, 2415919063
c.ldsp x20, 0(sp)
fsgnjn.s f13, f18, f19
csrrs x20, fflags, x0
c.subw x13, x14
fnmsub.d f16, f16, f19, f20, rmm
csrrs x14, fflags, x0
li x11, 2415919072
flw f18, 13(x11)
csrrs x13, fflags, x0
rem x17, x20, x13
fence.i
feq.d x18, f17, f19
csrrs x20, fflags, x0
fmv.x.d x18, f16
csrrs x13, fflags, x0
fnmsub.s f16, f16, f17, f15, rne
csrrs x16, fflags, x0
sub x17, x19, x15
fcvtmod.w.d x15, f20, rtz
csrrs x16, fflags, x0
fence.i
li x9, 2415919034
lwu x19, 5(x9)
mul x14, x20, x14
rem x20, x18, x18
froundnx.s f15, f20, dyn
csrrs x18, fflags, x0
fcvt.s.w f19, x13, rne
csrrs x19, fflags, x0
feq.d x19, f16, f15
csrrs x18, fflags, x0
fence.i
sub x18, x19, x17
li x9, 2415919046
sd x14, 2(x9)
li x8, 2415919056
fld f13, 2(x8)
csrrs x20, fflags, x0
fmax.s f14, f20, f17
csrrs x17, fflags, x0
fmax.s f16, f15, f16
csrrs x18, fflags, x0
li x9, 2415919064
c.sd x15, 16(x9)
fmsub.s f17, f14, f15, f18, dyn
csrrs x19, fflags, x0
fence.i
fsgnjn.d f13, f15, f13
csrrs x18, fflags, x0
li x8, 2415919055
c.lw x15, 8(x8)
fli.s f20, 2.0
csrrs x17, fflags, x0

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
