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
li x13, 0x66cf188ad416bc65
li x14, 0x37e0a96660f43d5f
li x15, 0xb84ca52bf4edcbaf
li x16, 0x511fdb283e9608bb
li x17, 0xfda781d366df96b6
li x18, 0x9bb22085af9f54e7
li x19, 0xe73a121d87123c2b
li x20, 0xdc2c6365ca4e4d68
li x8, 0xf0427606a4f5bcd9
fmv.d.x f13, x8
li x8, 0x74b8300dcd181298
fmv.d.x f14, x8
li x8, 0x19bc4f00f340c6ab
fmv.d.x f15, x8
li x8, 0x2c1350a669556c2e
fmv.d.x f16, x8
li x8, 0x8b2c5aa95f0ef85e
fmv.d.x f17, x8
li x8, 0x914ec75dee4878f0
fmv.d.x f18, x8
li x8, 0x66ee7cffdf0211f5
fmv.d.x f19, x8
li x8, 0xc824c596161c792b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x41a351939181dba1
sd x10, 0(x9)
li x10, 0x5ef0e0e327f4cfc6
sd x10, 8(x9)
li x10, 0x3a5805fd4b0b4fd5
sd x10, 16(x9)
li x10, 0x6975384c7a06b659
sd x10, 24(x9)
li x10, 0x308e206067576d2f
sd x10, 32(x9)
li x10, 0x620499d5f9f77a2a
sd x10, 40(x9)
li x10, 0xf3500c199948e8ba
sd x10, 48(x9)
li x10, 0xa189483aa9b3429b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
fence.i
fmin.d f15, f18, f13
csrrs x13, fflags, x0
or x18, x16, x17
csrrsi x18, instret, 22
fmadd.d f16, f15, f18, f20, rdn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x14, x14
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x20
fence.i
c.addiw x13, 12
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -5888880972201447406
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x16, mscratch, x13
c.addi16sp sp, 16
divu x20, x17, x17
fence.i
mulw x17, x15, x14
li x11, 2415919036
flw f13, 0(x11)
csrrs x19, fflags, x0
slti x20, x19, 304
divuw x16, x14, x14
csrrwi x17, cycle, 6
fadd.d f16, f16, f15, rmm
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x14
csrrs x15, fflags, x0
mulhu x16, x17, x17
mul x17, x20, x15
c.nop
c.srli x15, 39
fcvt.d.w f18, x16
csrrs x20, fflags, x0
c.slli x17, 58
fli.d f17, 3.0
csrrs x20, fflags, x0
li x9, 2415919041
lwu x19, 4(x9)
mulw x16, x15, x13
fle.s x14, f16, f19
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x14
fence.i
c.addiw x14, 15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, -21
c.mv x16, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rtz
csrrs x13, fflags, x0
fmsub.d f18, f15, f15, f15, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rne
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x13, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.d.x f13, x18
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 25
fence.i
fcvt.wu.d x15, f15, rne
csrrs x20, fflags, x0
fsqrt.d f17, f18, dyn
csrrs x20, fflags, x0
fence.i
c.addi x13, -2
li x16, -2364377238784708831
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval, x16
fence.i
c.addiw x19, -22
c.add x16, x18
slti x14, x17, 760
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f20, f20, f16, dyn
csrrs x16, fflags, x0
mulhsu x18, x17, x20
fnmsub.s f16, f18, f14, f15, dyn
csrrs x18, fflags, x0
fclass.d x14, f20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x13, 950272
divw x14, x19, x20
fcvt.s.lu f20, x14, rtz
csrrs x18, fflags, x0
fmul.s f20, f15, f14, dyn
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fcvt.d.l f20, x19, rup
csrrs x16, fflags, x0
li x10, 2415919070
fsw f16, 12(x10)
csrrs x19, fflags, x0
divu x18, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -7849439128877095647
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x16, mtval, x19
fmax.d f14, f20, f19
csrrs x14, fflags, x0
divuw x19, x16, x19
fleq.s x13, f15, f16
csrrs x16, fflags, x0
srai x14, x16, 24
li x2, 2415919059
c.lwsp x14, 12(sp)
li x8, 2415919062
fsd f20, 13(x8)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x15, fflags, x0
fleq.s x17, f20, f16
csrrs x20, fflags, x0
csrrwi x18, mscratch, 17
li x9, 2415919041
lwu x14, 15(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x19, dyn
csrrs x14, fflags, x0
srliw x15, x20, 19
and x20, x20, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x19
fence.i
c.nop
fclass.s x20, f18
csrrs x20, fflags, x0
fmsub.s f19, f14, f19, f14, rdn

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
