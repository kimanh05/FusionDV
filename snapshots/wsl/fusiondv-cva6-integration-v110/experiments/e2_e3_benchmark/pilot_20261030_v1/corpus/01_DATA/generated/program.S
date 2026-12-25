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
li x13, 0xe52ffb85b0b6562d
li x14, 0xfa9bd5de507090a1
li x15, 0xad438aefb5e8c90c
li x16, 0xb8782cebb0bc579e
li x17, 0x2be802afa8fee909
li x18, 0x74d91a827712e3b6
li x19, 0x3923df06555af0aa
li x20, 0xb3edcba30551e9ed
li x8, 0x69ceb168818278d
fmv.d.x f13, x8
li x8, 0x6329c418a3d5e744
fmv.d.x f14, x8
li x8, 0x68bfaf382f676a7f
fmv.d.x f15, x8
li x8, 0xfb11d97e59d4c8fe
fmv.d.x f16, x8
li x8, 0xba1b1609f331280a
fmv.d.x f17, x8
li x8, 0xc0e1528c38e6b385
fmv.d.x f18, x8
li x8, 0x96f1013e66845715
fmv.d.x f19, x8
li x8, 0x31babd707e06bc4a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe30cd84724883a59
sd x10, 0(x9)
li x10, 0x442104b3f35c0159
sd x10, 8(x9)
li x10, 0x498cb2691ede1a1b
sd x10, 16(x9)
li x10, 0x90c320ceb0754a7
sd x10, 24(x9)
li x10, 0xdbda0ade55fed096
sd x10, 32(x9)
li x10, 0xa20584c8c4c5212
sd x10, 40(x9)
li x10, 0x4f0d8fb335fe54ca
sd x10, 48(x9)
li x10, 0xe99626a0a9f0f7a2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
rem x16, x16, x20
fnmadd.s f13, f18, f14, f19, dyn
csrrs x14, fflags, x0
li x8, 2415919042
c.sd x13, 16(x8)
c.or x14, x14
c.addi x16, -21
divw x17, x20, x15
c.addi x19, 7
sllw x14, x18, x19
c.slli x17, 41
li x12, 2415919043
lh x19, 11(x12)
fence.i
fcvtmod.w.d x17, f17, rtz
csrrs x19, fflags, x0
fsqrt.s f20, f19, rup
csrrs x13, fflags, x0
fsub.d f14, f19, f17, dyn
csrrs x18, fflags, x0
fence.i
c.xor x14, x14
c.or x13, x15
csrrsi x14, fcsr, 29
sltiu x19, x14, -1085
fdiv.d f15, f16, f17, dyn
csrrs x17, fflags, x0
fadd.s f16, f14, f14, dyn
csrrs x13, fflags, x0
fmax.d f16, f14, f15
csrrs x19, fflags, x0
fcvt.w.d x16, f17, dyn
csrrs x13, fflags, x0
rem x19, x18, x18
mulhsu x19, x19, x14
fmul.d f18, f16, f20, dyn
csrrs x14, fflags, x0
fmax.d f14, f20, f19
csrrs x16, fflags, x0
fence.i
fsub.s f16, f16, f13, rdn
csrrs x18, fflags, x0
lui x16, 98304
mulhsu x18, x14, x13
li x18, 8783313989235486996
csrrs x16, mtval2, x18
li x10, 2415919051
c.ld x13, 0(x10)
fmul.s f17, f13, f14, rdn
csrrs x15, fflags, x0
fcvt.w.s x20, f17, dyn
csrrs x15, fflags, x0
fleq.s x17, f14, f20
csrrs x16, fflags, x0
fnmadd.s f14, f18, f19, f17, rtz
csrrs x14, fflags, x0
mulw x16, x17, x17
fmul.s f20, f13, f18, rtz
csrrs x17, fflags, x0
fcvt.s.d f14, f18, dyn
csrrs x15, fflags, x0
fence.i
slliw x13, x16, 14
fmax.d f16, f15, f13
csrrs x17, fflags, x0
fadd.s f19, f19, f18, dyn
csrrs x18, fflags, x0
fclass.d x13, f18
csrrs x19, fflags, x0
slli x13, x13, 8
fence.i
fsqrt.d f13, f17, rne
csrrs x19, fflags, x0
ori x13, x13, 1033
froundnx.d f19, f14, dyn
csrrs x17, fflags, x0
remuw x17, x17, x18
remuw x19, x17, x13
fadd.s f18, f20, f15, dyn
csrrs x18, fflags, x0
fltq.s x13, f19, f18
csrrs x13, fflags, x0
fround.d f13, f16, rne
csrrs x20, fflags, x0
fence.tso
li x12, 2415919037
lb x14, 8(x12)
li x2, 2415919067
c.lwsp x14, 12(sp)
subw x15, x17, x20
fence.i
fence.i
addiw x16, x13, -1706
fcvt.wu.s x20, f14, dyn
csrrs x15, fflags, x0
fence.i
mulw x15, x15, x16
fsgnj.d f20, f15, f16
csrrs x18, fflags, x0
li x12, 2415919049
c.ld x15, 16(x12)
remw x19, x16, x14
li x16, -9223372036854775794
csrrc x19, mcause, x16
fcvt.d.s f17, f19
csrrs x16, fflags, x0
fcvt.s.w f13, x16, rdn
csrrs x16, fflags, x0
fcvt.s.d f16, f18, dyn
csrrs x15, fflags, x0
divw x20, x18, x13
fminm.s f14, f13, f18
csrrs x16, fflags, x0
c.ebreak
slti x17, x16, -1419
mulhsu x20, x20, x13
c.ebreak
fmax.s f16, f18, f19
csrrs x19, fflags, x0
fcvt.l.s x14, f19, dyn
csrrs x16, fflags, x0
fleq.d x19, f15, f18
csrrs x18, fflags, x0
c.slli x14, 27
fmv.d.x f16, x16
csrrs x19, fflags, x0
sltu x19, x18, x15
fdiv.s f14, f17, f14, dyn
csrrs x18, fflags, x0
li x9, 2415919043
lwu x13, 8(x9)
li x9, 2415919040
fld f16, 12(x9)
csrrs x15, fflags, x0
slt x14, x19, x15
fence.i
li x11, 2415919068
c.sw x14, 12(x11)
li x11, 2415919056
c.lw x14, 4(x11)
fcvt.w.s x18, f19, rtz
csrrs x13, fflags, x0
fmax.s f19, f17, f17
csrrs x14, fflags, x0
lui x18, 606208
mulw x15, x17, x18
sraiw x19, x20, 19
li x12, 2415919065
c.sd x13, 0(x12)
fcvtmod.w.d x18, f15, rtz
csrrs x20, fflags, x0
c.or x13, x14
fence.i
c.add x15, x19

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
