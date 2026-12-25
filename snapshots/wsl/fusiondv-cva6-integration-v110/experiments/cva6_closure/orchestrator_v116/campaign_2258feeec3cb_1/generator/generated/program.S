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
li x13, 0xf9fc5a743c0bdf41
li x14, 0xb052bbff9aec5d83
li x15, 0x20139fda42e9d01a
li x16, 0x2a4d455c611786cf
li x17, 0xfc60e4a97b8d0d7f
li x18, 0xaf94bdb2b4050d2b
li x19, 0x2e7d968ce85b9587
li x20, 0xba4ec7c3107d4374
li x8, 0xb47f5cc99d56ba13
fmv.d.x f13, x8
li x8, 0x5be22b613b4b6fd5
fmv.d.x f14, x8
li x8, 0x7e9b2f5659502241
fmv.d.x f15, x8
li x8, 0x85a69edf7a27a851
fmv.d.x f16, x8
li x8, 0x24e4107b1e14c5fb
fmv.d.x f17, x8
li x8, 0xf73ef3f942d42947
fmv.d.x f18, x8
li x8, 0x417449554fbfde
fmv.d.x f19, x8
li x8, 0x85ba53a6ef6cd1dc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8071d62413331d
sd x10, 0(x9)
li x10, 0x4e8c00249fecb072
sd x10, 8(x9)
li x10, 0x97887b1139dd3fd4
sd x10, 16(x9)
li x10, 0x67583f72aed61826
sd x10, 24(x9)
li x10, 0x1f936e4f10dbdc4f
sd x10, 32(x9)
li x10, 0x197909219b57448d
sd x10, 40(x9)
li x10, 0x2fed28262f72cbac
sd x10, 48(x9)
li x10, 0x5515069802db8c84
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.d f13, f18, dyn
csrrs x19, fflags, x0
c.ebreak
froundnx.d f15, f20, rne
csrrs x18, fflags, x0
remuw x16, x19, x15
c.addw x14, x14
c.sub x13, x13
li x9, 2415919062
fsd f16, 12(x9)
csrrs x17, fflags, x0
mulw x15, x20, x19
fmin.s f13, f17, f17
csrrs x18, fflags, x0
li x2, 2415919057
c.lwsp x17, 0(sp)
fadd.d f15, f13, f18, rtz
csrrs x16, fflags, x0
mul x13, x13, x18
fadd.s f17, f15, f16, dyn
csrrs x14, fflags, x0
fence.i
fmaxm.d f13, f13, f15
csrrs x16, fflags, x0
fnmadd.d f18, f15, f20, f19, dyn
csrrs x13, fflags, x0
c.mv x19, x20
li x12, 2415919040
fsw f19, 5(x12)
csrrs x19, fflags, x0
divu x17, x14, x15
li x10, 2415919039
flw f14, 15(x10)
csrrs x18, fflags, x0
fcvt.wu.d x13, f14, dyn
csrrs x16, fflags, x0
fcvt.s.lu f19, x20, rmm
csrrs x20, fflags, x0
froundnx.s f15, f15, rne
csrrs x19, fflags, x0
fmul.s f18, f19, f17, dyn
csrrs x18, fflags, x0
mul x18, x19, x16
ori x13, x16, -898
li x11, 2415919057
sd x16, 6(x11)
fminm.d f18, f13, f16
csrrs x13, fflags, x0
fence.i
li x2, 2415919050
c.swsp x14, 12(sp)
fadd.s f20, f20, f15, rne
csrrs x19, fflags, x0
sra x13, x20, x16
c.li x16, 20
li x10, 2415919034
sd x20, 7(x10)
froundnx.s f18, f16, rne
csrrs x14, fflags, x0
csrrwi x17, mscratch, 16
mul x18, x13, x17
c.subw x15, x13
li x10, 2415919070
c.ld x14, 8(x10)
fle.s x17, f19, f15
csrrs x20, fflags, x0
sltu x19, x15, x19
fsqrt.d f18, f15, rtz
csrrs x18, fflags, x0
feq.d x15, f13, f17
csrrs x13, fflags, x0
li x12, 2415919059
sd x20, 12(x12)
csrrsi x20, mscratch, 29
xor x20, x13, x16
div x19, x15, x18
flt.d x14, f17, f15
csrrs x17, fflags, x0
csrrci x18, fflags, 6
fmv.w.x f15, x16
csrrs x20, fflags, x0
fdiv.d f16, f16, f18, dyn
csrrs x13, fflags, x0
fround.d f14, f17, rne
csrrs x13, fflags, x0
fence.i
li x2, 2415919072
c.swsp x16, 8(sp)
addiw x17, x17, 1934
andi x17, x19, -1011
mulhu x19, x15, x14
li x11, 2415919043
c.sd x13, 8(x11)
li x11, 2415919072
c.sw x15, 12(x11)
div x16, x14, x15
c.mv x13, x15
fleq.s x18, f18, f17
csrrs x17, fflags, x0
fmv.x.d x18, f20
csrrs x16, fflags, x0
fcvt.d.s f15, f16
csrrs x19, fflags, x0
divu x19, x20, x19
fsgnjx.s f14, f17, f14
csrrs x20, fflags, x0
fence.i
srliw x20, x15, 25
li x12, 2415919057
fld f14, 4(x12)
csrrs x17, fflags, x0
slliw x16, x14, 15
li x9, 2415919049
fsw f17, 5(x9)
csrrs x15, fflags, x0
fsqrt.d f15, f19, dyn
csrrs x18, fflags, x0
fence.i
fcvt.lu.d x13, f17, dyn
csrrs x17, fflags, x0
fmin.s f18, f19, f19
csrrs x16, fflags, x0
fcvt.s.l f20, x18, dyn
csrrs x19, fflags, x0
fcvt.s.lu f13, x18, rtz
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
csrrwi x14, time, 6
c.nop
fence.i
remu x14, x15, x19
mulw x14, x17, x17
li x8, 2415919042
fsw f16, 8(x8)
csrrs x13, fflags, x0
fle.s x14, f15, f16
csrrs x14, fflags, x0
fsqrt.d f17, f17, rmm
csrrs x19, fflags, x0
srliw x14, x16, 16
c.and x14, x15
divuw x15, x20, x16
li x9, 2415919055
fsd f15, 8(x9)
csrrs x19, fflags, x0
li x17, 4054221898353980149
csrrc x13, instret, x17
fence.i
fle.s x13, f13, f20
csrrs x17, fflags, x0
li x12, 2415919063
lhu x20, 11(x12)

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
