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
li x13, 0xc8fed18f9e021cf6
li x14, 0xf41492debd16067a
li x15, 0xdfe34719beeb40c0
li x16, 0xab6dea5b4f2f5bc9
li x17, 0xc365f72eadcb06ad
li x18, 0x41956f438db41365
li x19, 0x3c7e7bfdc91afc3d
li x20, 0x3c52a0fba8878022
li x8, 0x5ee8a4d5dc679ad4
fmv.d.x f13, x8
li x8, 0x19422b8565225e51
fmv.d.x f14, x8
li x8, 0x2c9bf98ea5ad98ff
fmv.d.x f15, x8
li x8, 0x3b73ab08043a9340
fmv.d.x f16, x8
li x8, 0x3c9f916ad9fc537d
fmv.d.x f17, x8
li x8, 0x95ac926c677963b2
fmv.d.x f18, x8
li x8, 0x2ede59cbbb1a85bd
fmv.d.x f19, x8
li x8, 0xf588227073ece91a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa9cbddf6a71ca773
sd x10, 0(x9)
li x10, 0x1e97168fe77c5c49
sd x10, 8(x9)
li x10, 0x1bd555097aa6a42f
sd x10, 16(x9)
li x10, 0x8d400c9d0abadc78
sd x10, 24(x9)
li x10, 0x9307cd0c2095d357
sd x10, 32(x9)
li x10, 0x88f69cae3ff32688
sd x10, 40(x9)
li x10, 0xa6be33b9ea86f61c
sd x10, 48(x9)
li x10, 0x486f5d3f39105853
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
fcvtmod.w.d x16, f16, rtz
csrrs x18, fflags, x0
fcvtmod.w.d x16, f16, rtz
csrrs x16, fflags, x0
c.subw x15, x13
li x8, 2415919070
c.lw x14, 4(x8)
li x17, 1364968103787423049
csrrc x16, time, x17
fclass.s x18, f16
csrrs x17, fflags, x0
mulhsu x14, x13, x15
c.slli x15, 9
remuw x19, x20, x16
fence.tso
fmsub.d f14, f19, f13, f14, dyn
csrrs x17, fflags, x0
fsub.s f15, f18, f19, rup
csrrs x20, fflags, x0
fence.i
fmul.d f15, f13, f19, rtz
csrrs x14, fflags, x0
li x12, 2415919059
flw f18, 13(x12)
csrrs x15, fflags, x0
fence.i
sub x18, x19, x17
c.addiw x14, -13
fcvt.w.s x13, f16, rmm
csrrs x18, fflags, x0
fsgnjx.d f13, f15, f20
csrrs x15, fflags, x0
froundnx.s f15, f19, rup
csrrs x17, fflags, x0
fence.i
fsqrt.d f20, f14, dyn
csrrs x16, fflags, x0
fmv.w.x f14, x19
csrrs x18, fflags, x0
feq.s x17, f20, f13
csrrs x19, fflags, x0
li x11, 2415919048
lwu x20, 9(x11)
fmax.s f19, f15, f20
csrrs x16, fflags, x0
fmsub.d f16, f14, f13, f17, rmm
csrrs x15, fflags, x0
fence.i
c.srai x15, 17
remw x20, x19, x20
fsgnjn.s f18, f15, f17
csrrs x18, fflags, x0
fcvt.s.wu f18, x13, dyn
csrrs x16, fflags, x0
fround.d f15, f18, rup
csrrs x14, fflags, x0
li x11, 2415919069
sh x13, 15(x11)
c.ebreak
fence.i
fcvt.d.lu f16, x15, dyn
csrrs x14, fflags, x0
fnmsub.s f16, f15, f20, f20, rmm
csrrs x16, fflags, x0
fmax.d f18, f19, f20
csrrs x14, fflags, x0
fsgnjx.s f16, f14, f13
csrrs x20, fflags, x0
fcvt.l.d x19, f20, rtz
csrrs x15, fflags, x0
li x9, 2415919054
ld x20, 13(x9)
fcvt.s.d f18, f13, rdn
csrrs x19, fflags, x0
fmax.d f18, f15, f18
csrrs x13, fflags, x0
li x16, -8226637757639553808
csrrc x19, dpc, x16
fround.d f13, f14, rne
csrrs x19, fflags, x0
li x20, 1123034277976985109
csrrc x20, mtval, x20
fli.s f15, 0.3125
csrrs x19, fflags, x0
fsgnjn.s f15, f15, f16
csrrs x20, fflags, x0
fmin.d f14, f15, f13
csrrs x19, fflags, x0
remw x18, x13, x13
sltiu x17, x16, 1383
fmadd.d f17, f14, f19, f15, rtz
csrrs x16, fflags, x0
li x20, -7845018616363945162
csrrw x15, dscratch1, x20
srliw x16, x19, 20
c.nop
fence.i
fcvt.s.w f20, x15, rmm
csrrs x13, fflags, x0
mulh x16, x16, x18
li x9, 2415919042
c.ld x15, 8(x9)
fcvt.d.w f19, x19
csrrs x20, fflags, x0
fmin.s f14, f18, f14
csrrs x20, fflags, x0
feq.d x15, f17, f20
csrrs x17, fflags, x0
c.addw x13, x13
fence.i
li x9, 2415919036
lh x17, 4(x9)
srlw x20, x14, x20
mulh x20, x17, x18
li x9, 2415919055
c.sw x14, 16(x9)
slt x16, x19, x16
fcvt.wu.d x16, f18, dyn
csrrs x20, fflags, x0
fmv.x.w x17, f14
csrrs x13, fflags, x0
divu x17, x14, x16
sltu x17, x19, x18
fcvt.s.wu f13, x13, rdn
csrrs x19, fflags, x0
li x10, 2415919061
c.lw x15, 16(x10)
fdiv.d f15, f18, f19, rmm
csrrs x20, fflags, x0
srli x16, x14, 15
fence.i
divu x18, x15, x13
fmadd.s f17, f16, f16, f18, dyn
csrrs x13, fflags, x0
divu x18, x20, x14
li x9, 2415919035
lw x13, 1(x9)
divuw x16, x20, x13
li x12, 2415919057
c.sw x14, 0(x12)
csrrwi x13, dscratch1, 0
and x15, x17, x17
remw x17, x20, x15
li x2, 2415919056
c.sdsp x19, 8(sp)
fence.i
mulhsu x14, x18, x18
c.subw x14, x13
divw x14, x17, x16
fnmsub.s f14, f20, f13, f13, rtz
csrrs x17, fflags, x0
ori x16, x19, 1874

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
