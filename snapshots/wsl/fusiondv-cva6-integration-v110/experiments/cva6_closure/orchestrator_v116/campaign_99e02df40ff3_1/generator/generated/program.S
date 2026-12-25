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
li x13, 0x41d78f6d6f0f9c72
li x14, 0x51e051c4b4da4ada
li x15, 0xd7f740b07c1ad8e1
li x16, 0x95d81d63e1fc6f73
li x17, 0xa9ca021a55cd09e3
li x18, 0x6363f62625ef37cd
li x19, 0x3a7f14a50a7a991b
li x20, 0x7a03457a7fab3035
li x8, 0xda2dba233efdad5d
fmv.d.x f13, x8
li x8, 0xf6173290d31366ba
fmv.d.x f14, x8
li x8, 0x3f777de1e1eda91f
fmv.d.x f15, x8
li x8, 0xf67625de22d938f3
fmv.d.x f16, x8
li x8, 0x45a277a43a4a01a0
fmv.d.x f17, x8
li x8, 0xac01a8785ea7f5a8
fmv.d.x f18, x8
li x8, 0xd8a00fec513fcd27
fmv.d.x f19, x8
li x8, 0x9c4695d4aee0d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9fb4da4f2ce948d0
sd x10, 0(x9)
li x10, 0x32c7b8535af38c50
sd x10, 8(x9)
li x10, 0x5453b21717692b2b
sd x10, 16(x9)
li x10, 0x23b62787a7ec0fb9
sd x10, 24(x9)
li x10, 0x1754be0860de5e10
sd x10, 32(x9)
li x10, 0x6ad2c1cdee54d828
sd x10, 40(x9)
li x10, 0x9bae28572a8237ae
sd x10, 48(x9)
li x10, 0xe8bf8c79d83c981a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x8, 2415919038
fld f13, 8(x8)
csrrs x20, fflags, x0
fmv.x.w x17, f20
csrrs x20, fflags, x0
mul x17, x14, x17
fli.d f18, 128.0
csrrs x14, fflags, x0
fleq.s x17, f15, f14
csrrs x15, fflags, x0
fence.i
mulhsu x14, x20, x16
fcvt.d.wu f17, x18
csrrs x15, fflags, x0
c.lui x20, 0xfffff
fcvt.lu.s x19, f19, rtz
csrrs x20, fflags, x0
li x8, 2415919045
sh x20, 4(x8)
fcvt.wu.d x18, f16, rdn
csrrs x18, fflags, x0
fence.i
fence.i
div x13, x19, x20
fmax.d f13, f18, f15
csrrs x17, fflags, x0
fcvt.lu.s x16, f14, rup
csrrs x15, fflags, x0
sub x17, x13, x14
li x12, 2415919039
lw x19, 5(x12)
fle.s x14, f19, f14
csrrs x15, fflags, x0
fence.i
divuw x18, x19, x19
fle.d x18, f16, f16
csrrs x19, fflags, x0
fcvtmod.w.d x15, f15, rtz
csrrs x18, fflags, x0
fcvt.s.d f20, f18, dyn
csrrs x14, fflags, x0
mulhsu x15, x16, x16
li x10, 2415919052
lb x19, 9(x10)
li x8, 2415919046
lw x16, 1(x8)
fcvt.w.s x14, f17, rdn
csrrs x19, fflags, x0
fdiv.s f17, f17, f15, dyn
csrrs x13, fflags, x0
sraiw x15, x16, 25
c.lui x18, 0xfffec
mulhsu x19, x19, x15
c.addiw x15, 5
mulh x15, x17, x19
c.slli x13, 5
fsgnj.d f17, f15, f16
csrrs x14, fflags, x0
sraw x18, x18, x13
fnmadd.s f17, f16, f14, f18, rdn
csrrs x17, fflags, x0
c.mv x19, x20
li x12, 2415919049
lhu x18, 2(x12)
li x9, 2415919066
c.sd x13, 8(x9)
fmv.d.x f16, x16
csrrs x16, fflags, x0
fdiv.s f20, f14, f13, dyn
csrrs x18, fflags, x0
fence irw, w
mulhu x19, x18, x18
fsub.d f13, f16, f20, rdn
csrrs x16, fflags, x0
fclass.s x14, f18
csrrs x19, fflags, x0
c.mv x19, x17
c.sub x14, x14
fence.i
li x2, 2415919038
c.ldsp x13, 0(sp)
fence.i
csrrwi x13, dscratch0, 3
feq.d x18, f18, f20
csrrs x17, fflags, x0
fcvt.d.lu f14, x17, rne
csrrs x20, fflags, x0
srli x13, x17, 1
sllw x17, x18, x16
c.add x15, x17
feq.d x14, f15, f19
csrrs x19, fflags, x0
remuw x19, x16, x13
fsgnj.s f19, f16, f20
csrrs x20, fflags, x0
fcvt.s.d f14, f13, rdn
csrrs x14, fflags, x0
divw x14, x19, x17
fmul.s f17, f16, f17, dyn
csrrs x15, fflags, x0
fcvt.s.w f16, x17, rne
csrrs x15, fflags, x0
divu x16, x14, x20
fle.s x19, f17, f19
csrrs x17, fflags, x0
c.addw x14, x13
fence.i
fcvt.l.s x17, f19, dyn
csrrs x15, fflags, x0
remw x20, x14, x14
c.srli x14, 53
c.addi x19, 1
fcvt.s.lu f14, x16, dyn
csrrs x14, fflags, x0
fcvt.s.lu f18, x17, rup
csrrs x15, fflags, x0
fence.i
fence.i
fcvt.lu.d x19, f20, rtz
csrrs x15, fflags, x0
fcvt.s.l f17, x18, dyn
csrrs x13, fflags, x0
fsub.s f18, f19, f16, dyn
csrrs x15, fflags, x0
c.lui x16, 0x5
fcvt.d.l f16, x16, rne
csrrs x14, fflags, x0
fadd.d f13, f16, f16, rdn
csrrs x13, fflags, x0
divw x19, x16, x13
c.lui x18, 0xffffc
slliw x18, x18, 15
fcvt.w.d x14, f17, dyn
csrrs x15, fflags, x0
li x8, 2415919040
lb x17, 2(x8)
fcvt.s.l f16, x17, rtz
csrrs x16, fflags, x0
c.andi x14, -21
fcvt.d.w f14, x14
csrrs x13, fflags, x0
c.mv x18, x13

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
