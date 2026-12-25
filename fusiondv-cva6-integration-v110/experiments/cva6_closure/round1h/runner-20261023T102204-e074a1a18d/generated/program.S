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
li x13, 0x777f9f7b6f48b956
li x14, 0x16c57fd33bfbcb63
li x15, 0xbe92c729890f3011
li x16, 0xfbdd6f6966ba8681
li x17, 0x3a90deff7ab96825
li x18, 0x516d7b3c879faa5e
li x19, 0x912d0d4255f2c17f
li x20, 0x19392b12aa696d76
li x8, 0xcfb8923e1fa6ae72
fmv.d.x f13, x8
li x8, 0x24cd031e35766b3a
fmv.d.x f14, x8
li x8, 0x2b5485b09501e56d
fmv.d.x f15, x8
li x8, 0x7d31aa771066a59e
fmv.d.x f16, x8
li x8, 0x21ba9b614b31e8f4
fmv.d.x f17, x8
li x8, 0xa7182434fe107625
fmv.d.x f18, x8
li x8, 0x1082ce6acc8d2352
fmv.d.x f19, x8
li x8, 0x22b9a7859b98b41
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x780ea23fdc6660fa
sd x10, 0(x9)
li x10, 0x91690fafed43cc7f
sd x10, 8(x9)
li x10, 0x9521e5216f62549d
sd x10, 16(x9)
li x10, 0x18c023664650400d
sd x10, 24(x9)
li x10, 0xa5c50fc7b3478e2b
sd x10, 32(x9)
li x10, 0xe24be93f38625630
sd x10, 40(x9)
li x10, 0xb22ba81d01ecf3bf
sd x10, 48(x9)
li x10, 0x912e96b54927ab10
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919064
fld f15, 11(x9)
csrrs x15, fflags, x0
fleq.s x16, f14, f14
csrrs x18, fflags, x0
fcvt.s.lu f19, x19, rdn
csrrs x13, fflags, x0
li x8, 2415919059
lb x17, 9(x8)
fsub.s f18, f19, f16, rup
csrrs x15, fflags, x0
fmv.x.w x16, f13
csrrs x15, fflags, x0
fcvt.l.d x17, f13, dyn
csrrs x14, fflags, x0
fround.d f16, f18, dyn
csrrs x18, fflags, x0
slliw x14, x17, 3
fli.d f19, 0.375
csrrs x15, fflags, x0
fence.i
fmin.d f15, f18, f17
csrrs x14, fflags, x0
fcvt.d.w f19, x19
csrrs x20, fflags, x0
srl x16, x16, x20
li x9, 2415919065
c.sw x13, 8(x9)
fcvtmod.w.d x16, f14, rtz
csrrs x20, fflags, x0
fsqrt.d f17, f17, dyn
csrrs x15, fflags, x0
sub x14, x15, x13
c.addw x13, x14
flt.d x16, f14, f16
csrrs x14, fflags, x0
fence.i
li x9, 2415919038
c.sd x14, 8(x9)
fcvt.s.l f18, x15, dyn
csrrs x15, fflags, x0
fmaxm.s f20, f17, f20
csrrs x19, fflags, x0
li x11, 2415919065
fld f16, 3(x11)
csrrs x14, fflags, x0
srlw x20, x15, x19
li x2, 2415919040
c.lwsp x13, 0(sp)
fcvt.lu.d x14, f18, dyn
csrrs x20, fflags, x0
fround.s f18, f18, dyn
csrrs x14, fflags, x0
div x16, x17, x19
fleq.s x19, f17, f18
csrrs x14, fflags, x0
sraw x18, x14, x15
csrrci x14, mtval, 21
fence.i
fsgnj.d f17, f15, f16
csrrs x16, fflags, x0
fsqrt.s f20, f18, dyn
csrrs x13, fflags, x0
fcvt.d.l f19, x16, rne
csrrs x13, fflags, x0
div x20, x13, x14
li x10, 2415919061
c.ld x13, 0(x10)
csrrci x16, dcsr, 31
fsgnj.s f14, f15, f18
csrrs x18, fflags, x0
rem x19, x15, x13
fmax.s f19, f19, f17
csrrs x16, fflags, x0
li x2, 2415919039
c.ldsp x16, 8(sp)
fence.i
mulh x18, x18, x19
csrrwi x15, dscratch0, 14
fcvt.lu.d x19, f16, rdn
csrrs x14, fflags, x0
fence.i
li x10, 2415919048
sb x20, 4(x10)
fcvt.s.w f19, x18, rtz
csrrs x17, fflags, x0
c.add x17, x13
fmv.w.x f18, x15
csrrs x14, fflags, x0
ori x16, x16, -191
csrrci x18, mscratch, 23
divu x17, x15, x19
c.sub x13, x14
li x9, 2415919036
c.ld x15, 8(x9)
c.mv x17, x18
fence.i
remu x14, x19, x20
fcvt.s.wu f16, x16, rne
csrrs x14, fflags, x0
fltq.s x18, f20, f16
csrrs x19, fflags, x0
li x2, 2415919046
c.swsp x15, 16(sp)
c.slli x15, 53
csrrsi x15, frm, 18
li x9, 2415919070
lw x19, 0(x9)
fnmadd.s f20, f19, f20, f17, rup
csrrs x16, fflags, x0
fle.s x19, f16, f19
csrrs x13, fflags, x0
fsub.s f14, f18, f18, dyn
csrrs x15, fflags, x0
fcvt.s.l f19, x20, rne
csrrs x15, fflags, x0
mulhsu x13, x19, x13
mulhsu x16, x20, x14
divuw x13, x20, x13
c.nop
c.addi x15, -29
fsqrt.d f14, f13, dyn
csrrs x13, fflags, x0
fmv.x.d x17, f16
csrrs x13, fflags, x0
fmsub.d f13, f15, f14, f20, rup
csrrs x18, fflags, x0
c.addw x14, x13
mulw x16, x17, x17
fround.s f13, f13, rup
csrrs x17, fflags, x0
li x9, 2415919037
fld f17, 16(x9)
csrrs x14, fflags, x0
li x2, 2415919051
c.ldsp x16, 8(sp)
fence.i
remuw x14, x19, x19
sllw x14, x19, x20
andi x13, x15, -1031
fence.i
mul x15, x15, x16
c.slli x13, 63
lui x19, 790528
fence.i
fence.i
c.xor x13, x13
divuw x18, x14, x15
fcvtmod.w.d x13, f14, rtz
csrrs x13, fflags, x0
fnmsub.d f20, f17, f15, f19, rtz
csrrs x13, fflags, x0
fence irw, or
li x11, 2415919057
lw x20, 2(x11)
li x16, 2341278184792135231
csrrw x19, cycle, x16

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
