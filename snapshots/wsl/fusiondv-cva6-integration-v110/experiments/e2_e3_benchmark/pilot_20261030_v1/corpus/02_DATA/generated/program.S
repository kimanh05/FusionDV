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
li x13, 0x982a7d38a6227d9e
li x14, 0x9861d140260c6c39
li x15, 0xef222dbc3c6e2a93
li x16, 0xfb739123378949e1
li x17, 0x94c06c5456653fd2
li x18, 0x516156a82d39f7a6
li x19, 0xa1c85e75341803f3
li x20, 0x1d0a682131c8dbfa
li x8, 0x4acb44019718fd5c
fmv.d.x f13, x8
li x8, 0x97b0cea10d67bb84
fmv.d.x f14, x8
li x8, 0x6ab9c4c311091a89
fmv.d.x f15, x8
li x8, 0x2c1ec4354bd91abe
fmv.d.x f16, x8
li x8, 0x4d3883c09dbaabc4
fmv.d.x f17, x8
li x8, 0xd9605c36101d5c42
fmv.d.x f18, x8
li x8, 0x7832207fa742f5ed
fmv.d.x f19, x8
li x8, 0xff846d381a906cdb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdbe5a2b2a5e82a46
sd x10, 0(x9)
li x10, 0xc2fd63e0bad0378e
sd x10, 8(x9)
li x10, 0x39278a64bf4a3f1f
sd x10, 16(x9)
li x10, 0xfc3637a7f1ffd542
sd x10, 24(x9)
li x10, 0x3949e11f0f85c259
sd x10, 32(x9)
li x10, 0xc1ed6d7d390df18
sd x10, 40(x9)
li x10, 0x575b76106e2193c7
sd x10, 48(x9)
li x10, 0x4e34483bc2deff88
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fleq.s x20, f16, f17
csrrs x18, fflags, x0
fcvt.d.wu f19, x13
csrrs x17, fflags, x0
lui x19, 634880
c.addi16sp sp, 16
mulh x19, x15, x13
c.and x13, x14
or x13, x19, x16
c.addiw x19, -7
remuw x19, x19, x15
li x12, 2415919042
lbu x16, 9(x12)
fleq.d x20, f14, f14
csrrs x15, fflags, x0
fence.i
fmul.d f18, f15, f17, rtz
csrrs x14, fflags, x0
fadd.s f14, f13, f14, rdn
csrrs x20, fflags, x0
mulw x14, x20, x18
fmul.s f20, f20, f19, rtz
csrrs x13, fflags, x0
fmsub.s f16, f17, f14, f20, rtz
csrrs x19, fflags, x0
li x12, 2415919035
sw x14, 13(x12)
addw x19, x16, x16
mulh x16, x15, x19
fcvt.s.l f16, x14, rmm
csrrs x20, fflags, x0
fltq.d x14, f17, f16
csrrs x14, fflags, x0
fsqrt.s f19, f15, rne
csrrs x17, fflags, x0
fcvt.d.wu f15, x17
csrrs x17, fflags, x0
fmv.x.d x19, f20
csrrs x19, fflags, x0
fence.i
c.lui x14, 0x14
c.li x15, -21
csrrci x17, frm, 28
li x10, 2415919053
lw x15, 13(x10)
csrrci x17, cycle, 10
mul x20, x13, x18
fence.i
fcvt.l.d x16, f13, rmm
csrrs x15, fflags, x0
fence.i
li x2, 2415919072
c.sdsp x19, 8(sp)
fmv.x.d x16, f18
csrrs x14, fflags, x0
fsgnjn.s f19, f17, f13
csrrs x19, fflags, x0
fcvt.d.lu f15, x19, rup
csrrs x20, fflags, x0
remu x15, x15, x19
fence orw, iow
divuw x14, x17, x16
csrrwi x14, time, 12
li x8, 2415919065
c.sw x15, 8(x8)
li x10, 2415919057
lb x18, 5(x10)
c.add x13, x20
li x8, 2415919041
fsd f17, 0(x8)
csrrs x15, fflags, x0
fence.i
fence.i
c.addi x17, -17
divuw x14, x17, x19
add x15, x13, x13
divu x15, x16, x17
fcvt.d.l f13, x17, rne
csrrs x19, fflags, x0
srlw x19, x16, x20
fli.s f18, 0.75
csrrs x20, fflags, x0
fmsub.s f13, f19, f16, f16, dyn
csrrs x16, fflags, x0
csrrwi x20, mtval, 11
mul x19, x20, x17
mulw x18, x19, x20
fsgnj.s f14, f15, f20
csrrs x18, fflags, x0
c.li x20, -11
fmax.s f20, f16, f20
csrrs x20, fflags, x0
fcvt.d.s f16, f13
csrrs x16, fflags, x0
c.addi x20, -5
fmsub.s f14, f14, f14, f16, dyn
csrrs x13, fflags, x0
fmv.w.x f16, x18
csrrs x14, fflags, x0
fnmsub.d f19, f18, f14, f17, dyn
csrrs x13, fflags, x0
fsgnjx.d f16, f19, f14
csrrs x18, fflags, x0
fmv.x.w x17, f18
csrrs x14, fflags, x0
csrrwi x19, dscratch1, 2
sllw x20, x15, x15
li x16, 7071276690580372876
csrrs x15, dpc, x16
fence.i
feq.d x16, f14, f18
csrrs x14, fflags, x0
andi x20, x16, 1586
c.srai x14, 5
fsub.s f15, f20, f19, rdn
csrrs x18, fflags, x0
fleq.d x15, f15, f18
csrrs x13, fflags, x0
fmaxm.s f16, f19, f15
csrrs x16, fflags, x0
mul x18, x15, x15
fsgnjx.s f18, f19, f16
csrrs x18, fflags, x0
fence.i
fence.i
fcvt.d.l f19, x19, rmm
csrrs x19, fflags, x0
li x2, 2415919050
c.ldsp x19, 8(sp)
fsgnj.d f15, f14, f18
csrrs x13, fflags, x0
li x8, 2415919060
sh x15, 4(x8)
fcvt.wu.s x17, f14, dyn
csrrs x19, fflags, x0
sraiw x19, x13, 5
fcvt.s.w f19, x19, rmm
csrrs x13, fflags, x0
li x10, 2415919053
lhu x18, 7(x10)
c.mv x19, x13
c.subw x14, x13
c.addw x13, x15
li x9, 2415919041
c.sd x15, 0(x9)
c.mv x17, x17
sll x17, x16, x13
divuw x13, x17, x17
fence.i
li x11, 2415919042
lh x19, 11(x11)
fadd.s f14, f14, f19, dyn
csrrs x17, fflags, x0
fcvt.wu.d x20, f20, dyn
csrrs x20, fflags, x0
li x9, 2415919048
fld f14, 15(x9)
csrrs x13, fflags, x0
srli x14, x18, 45
c.andi x15, 3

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
