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
li x13, 0xaa5c4094b5c3d0d2
li x14, 0x1e29b02925925abb
li x15, 0x8ada4a160de526d4
li x16, 0x56d2db3fb1b87893
li x17, 0xbe66ba8d25a9a338
li x18, 0x8f3d00a027bf2112
li x19, 0x664b120c11f2e832
li x20, 0x6a8f11cf4514b2bf
li x8, 0x9808cf83af0f7398
fmv.d.x f13, x8
li x8, 0xea15694058608ae3
fmv.d.x f14, x8
li x8, 0xaa309932c73eb94b
fmv.d.x f15, x8
li x8, 0x5ea0c39959c0fba0
fmv.d.x f16, x8
li x8, 0xb3fd344ab73bd45a
fmv.d.x f17, x8
li x8, 0x388090617305e6fd
fmv.d.x f18, x8
li x8, 0x8969d9f371bfd8ff
fmv.d.x f19, x8
li x8, 0x2f7408962a9119de
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x82f536138e4218f
sd x10, 0(x9)
li x10, 0x736146d222ac9796
sd x10, 8(x9)
li x10, 0xa05f8b499d65a2ea
sd x10, 16(x9)
li x10, 0x48d8b88551f6de00
sd x10, 24(x9)
li x10, 0xb2429b772ff3951e
sd x10, 32(x9)
li x10, 0xe730cb2fc835ed46
sd x10, 40(x9)
li x10, 0xad44b452b977e2ee
sd x10, 48(x9)
li x10, 0xfddab6db4fe87507
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.nop
li x8, 2415919051
c.sd x14, 8(x8)
fence.i
csrrci x19, dcsr, 7
fcvt.l.s x17, f15, dyn
csrrs x17, fflags, x0
c.addiw x18, 28
fcvt.s.lu f16, x19, rdn
csrrs x14, fflags, x0
c.ebreak
fnmsub.s f17, f14, f20, f15, dyn
csrrs x15, fflags, x0
fmin.d f17, f14, f13
csrrs x13, fflags, x0
fcvt.s.d f14, f13, rdn
csrrs x13, fflags, x0
fcvt.s.d f13, f13, rdn
csrrs x20, fflags, x0
fcvt.d.w f15, x20
csrrs x20, fflags, x0
li x11, 2415919066
sh x14, 16(x11)
fli.d f13, inf
csrrs x19, fflags, x0
fdiv.s f15, f18, f17, rmm
csrrs x19, fflags, x0
li x11, 2415919042
lwu x19, 1(x11)
c.lui x14, 0x3
sll x15, x13, x20
divw x14, x19, x18
fmadd.s f17, f14, f14, f15, rtz
csrrs x17, fflags, x0
fence.i
csrrsi x18, dpc, 21
fence.i
fcvt.s.wu f17, x13, dyn
csrrs x16, fflags, x0
fmsub.d f20, f16, f18, f17, rtz
csrrs x20, fflags, x0
fsub.d f15, f19, f15, rup
csrrs x19, fflags, x0
sraw x13, x17, x18
fli.d f14, 1.25
csrrs x17, fflags, x0
rem x17, x16, x19
fsqrt.s f20, f15, rdn
csrrs x20, fflags, x0
remw x20, x13, x14
fadd.d f19, f14, f20, dyn
csrrs x14, fflags, x0
addiw x20, x13, 760
li x8, 2415919066
lw x16, 14(x8)
fence.tso
fmv.x.d x20, f18
csrrs x16, fflags, x0
fclass.s x16, f18
csrrs x16, fflags, x0
fence.i
mulh x20, x17, x20
fence.i
c.addi16sp sp, 16
c.mv x14, x20
fadd.d f15, f19, f20, dyn
csrrs x19, fflags, x0
fsgnjx.s f16, f16, f14
csrrs x14, fflags, x0
remw x19, x20, x19
mul x13, x17, x19
mulh x19, x13, x15
csrrsi x13, fflags, 16
add x13, x17, x16
srl x17, x15, x14
c.srai x15, 8
li x14, 145541317426507446
csrrc x13, mtval, x14
srl x17, x16, x20
fclass.d x14, f17
csrrs x18, fflags, x0
andi x18, x17, -674
fmadd.d f17, f15, f14, f18, dyn
csrrs x17, fflags, x0
mul x15, x17, x18
fcvt.s.lu f16, x16, dyn
csrrs x13, fflags, x0
fcvt.s.wu f20, x14, dyn
csrrs x17, fflags, x0
fence.i
fcvt.d.l f17, x14, dyn
csrrs x18, fflags, x0
li x8, 2415919054
lb x15, 2(x8)
li x2, 2415919033
c.ldsp x18, 8(sp)
flt.s x18, f20, f17
csrrs x15, fflags, x0
li x14, -5594000659132040466
csrrw x18, mtval, x14
fmsub.s f15, f17, f14, f16, rtz
csrrs x20, fflags, x0
divu x17, x14, x19
fmul.s f16, f18, f16, rtz
csrrs x14, fflags, x0
slli x13, x15, 12
mulh x15, x17, x18
fleq.s x20, f16, f14
csrrs x13, fflags, x0
fmadd.s f19, f19, f20, f14, rmm
csrrs x17, fflags, x0
fsub.s f15, f18, f14, rdn
csrrs x20, fflags, x0
fcvt.w.d x19, f20, rtz
csrrs x16, fflags, x0
fmax.s f17, f13, f17
csrrs x17, fflags, x0
srli x19, x13, 31
fence.i
froundnx.d f13, f19, rne
csrrs x14, fflags, x0
li x9, 2415919070
sd x13, 1(x9)
divw x19, x18, x15
c.nop
c.addiw x19, -9
div x14, x13, x19
fence.i
slli x15, x19, 21
fmv.x.d x19, f13
csrrs x14, fflags, x0
c.srai x13, 57
fence.i
c.mv x19, x16
fmaxm.s f19, f13, f16
csrrs x19, fflags, x0
li x9, 2415919040
c.lw x13, 4(x9)
fence.i
fcvt.d.wu f20, x18
csrrs x15, fflags, x0
fmv.x.d x14, f13
csrrs x18, fflags, x0
c.li x13, -19
srai x13, x19, 24
fmin.d f17, f19, f18
csrrs x19, fflags, x0
remw x13, x15, x13
fnmadd.s f14, f13, f18, f17, rne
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
