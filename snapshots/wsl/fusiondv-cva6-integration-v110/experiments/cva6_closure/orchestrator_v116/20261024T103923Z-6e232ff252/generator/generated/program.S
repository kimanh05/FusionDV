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
li x13, 0x3c98c86a499f27cc
li x14, 0x31406499e1396f45
li x15, 0x2456a0c34e933d28
li x16, 0x3c7507bbd86589e4
li x17, 0x261483c3f289f9cd
li x18, 0x37644ed386b9c57e
li x19, 0xe3a2b47d506e47a9
li x20, 0xdbe8df099ba6102b
li x8, 0x12ae3962b57e5a85
fmv.d.x f13, x8
li x8, 0x87be90f0642b14dd
fmv.d.x f14, x8
li x8, 0xa1875d50658ca554
fmv.d.x f15, x8
li x8, 0xb45ebbb5b0e241d6
fmv.d.x f16, x8
li x8, 0xe73e29b159fd61ff
fmv.d.x f17, x8
li x8, 0xbad06150911a8a09
fmv.d.x f18, x8
li x8, 0x9f480a54e9c88d1e
fmv.d.x f19, x8
li x8, 0xeec4f9be4117f85e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc51f56c0e9866c94
sd x10, 0(x9)
li x10, 0x4365fcd990bce8e2
sd x10, 8(x9)
li x10, 0x72f3c389fe9222
sd x10, 16(x9)
li x10, 0x4853915c71163179
sd x10, 24(x9)
li x10, 0x89a0ed9e9100ee46
sd x10, 32(x9)
li x10, 0x178a77d5c81c825a
sd x10, 40(x9)
li x10, 0xedf3b42c493d0498
sd x10, 48(x9)
li x10, 0xbd78b4adf32b3ead
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
srlw x13, x14, x15
fcvt.d.w f15, x15
csrrs x15, fflags, x0
li x2, 2415919066
c.swsp x16, 0(sp)
sllw x17, x19, x16
li x2, 2415919038
c.sdsp x20, 0(sp)
sraiw x15, x14, 30
fence.i
csrrwi x17, dscratch1, 5
fence.i
froundnx.s f19, f17, rtz
csrrs x15, fflags, x0
fmul.d f18, f19, f20, rup
csrrs x18, fflags, x0
fmv.x.w x13, f19
csrrs x16, fflags, x0
fround.s f14, f17, dyn
csrrs x16, fflags, x0
fcvt.s.w f17, x14, rtz
csrrs x19, fflags, x0
sraiw x13, x16, 2
li x12, 2415919055
c.lw x15, 16(x12)
li x10, 2415919068
lbu x18, 11(x10)
csrrci x18, frm, 22
fltq.s x20, f15, f15
csrrs x18, fflags, x0
fmin.s f13, f15, f18
csrrs x15, fflags, x0
fleq.d x18, f14, f14
csrrs x19, fflags, x0
c.srli x14, 6
slt x17, x19, x16
rem x15, x13, x14
c.or x15, x14
divu x16, x20, x19
fltq.d x16, f18, f16
csrrs x17, fflags, x0
li x9, 2415919046
ld x13, 3(x9)
li x11, 2415919056
c.ld x15, 8(x11)
mulhu x19, x19, x15
fsub.s f17, f17, f15, dyn
csrrs x14, fflags, x0
li x8, 2415919058
fsw f20, 15(x8)
csrrs x20, fflags, x0
fminm.s f18, f17, f17
csrrs x18, fflags, x0
rem x18, x16, x20
fle.d x16, f19, f13
csrrs x15, fflags, x0
li x10, 2415919043
c.sw x15, 16(x10)
c.addi16sp sp, 16
fence.i
fminm.d f19, f18, f18
csrrs x19, fflags, x0
remw x14, x18, x14
mulhsu x15, x17, x16
li x2, 2415919045
c.ldsp x14, 16(sp)
sltiu x15, x14, 472
c.add x19, x15
fcvt.s.lu f17, x17, rne
csrrs x16, fflags, x0
fence.i
fence.i
fence.i
li x2, 2415919071
c.swsp x13, 12(sp)
c.ebreak
fmsub.s f19, f17, f19, f16, rup
csrrs x16, fflags, x0
srliw x17, x19, 29
c.or x15, x13
fsgnjn.s f19, f14, f16
csrrs x20, fflags, x0
fcvt.s.d f15, f13, rtz
csrrs x20, fflags, x0
fcvt.w.d x14, f15, dyn
csrrs x19, fflags, x0
li x9, 2415919045
lh x19, 2(x9)
fleq.s x18, f13, f16
csrrs x18, fflags, x0
fround.d f15, f13, dyn
csrrs x17, fflags, x0
fsub.d f13, f20, f15, dyn
csrrs x17, fflags, x0
fence.i
fence.i
fcvt.w.s x16, f14, rmm
csrrs x13, fflags, x0
fcvt.s.l f14, x16, rne
csrrs x13, fflags, x0
c.srli x15, 27
fence.i
fence.i
fround.d f14, f15, rtz
csrrs x19, fflags, x0
fcvt.wu.s x15, f16, rne
csrrs x18, fflags, x0
mulhsu x15, x20, x16
srai x17, x14, 21
sll x14, x18, x20
fli.s f13, 0.625
csrrs x16, fflags, x0
remuw x20, x15, x17
c.andi x14, 21
fsub.d f14, f20, f13, rmm
csrrs x14, fflags, x0
li x15, -7554334512899466601
csrrw x14, dscratch1, x15
li x9, 2415919047
c.sd x15, 8(x9)
li x2, 2415919037
c.ldsp x14, 0(sp)
slliw x18, x15, 21
mulw x14, x20, x16
mulh x18, x20, x14
fadd.d f14, f15, f13, dyn
csrrs x14, fflags, x0
fnmsub.d f18, f15, f17, f18, rtz
csrrs x14, fflags, x0
andi x17, x18, -450
addiw x19, x20, 914
fcvt.w.d x14, f20, dyn
csrrs x14, fflags, x0
fcvt.s.wu f15, x14, rdn
csrrs x15, fflags, x0
c.li x13, 19
fnmadd.d f17, f13, f20, f14, dyn
csrrs x18, fflags, x0
li x9, 2415919049
sb x13, 4(x9)
divu x16, x17, x15
fnmadd.d f14, f16, f13, f17, dyn
csrrs x15, fflags, x0
fcvt.l.s x15, f17, dyn
csrrs x15, fflags, x0
fdiv.d f19, f14, f18, rdn
csrrs x20, fflags, x0
fli.d f13, 1.5
csrrs x17, fflags, x0
li x11, 2415919062
ld x19, 15(x11)
mulw x16, x14, x19
remw x17, x14, x13
fcvt.s.wu f17, x18, rdn
csrrs x15, fflags, x0
fclass.d x19, f20
csrrs x13, fflags, x0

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
