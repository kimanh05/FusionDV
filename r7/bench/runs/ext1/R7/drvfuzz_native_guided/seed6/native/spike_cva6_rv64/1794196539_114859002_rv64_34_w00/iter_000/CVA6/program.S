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
li x13, 0x9a16a9afce3951f8
li x14, 0xda72c4e6ec8d49ad
li x15, 0xa4d9d8c2f9b9efdc
li x16, 0x73fe473f41047116
li x17, 0x2a7daff412973e72
li x18, 0x17d2204b238a5744
li x19, 0x8901d89deee91e26
li x20, 0x2c5672fee76af5b4
li x8, 0x5c5a1d0d209faef2
fmv.d.x f13, x8
li x8, 0x2e01eae1747dc715
fmv.d.x f14, x8
li x8, 0x82054707330a5d5c
fmv.d.x f15, x8
li x8, 0x58a0ae65629df575
fmv.d.x f16, x8
li x8, 0x14dfd6daf1fe6839
fmv.d.x f17, x8
li x8, 0x5133839b1efd2a84
fmv.d.x f18, x8
li x8, 0x6b7372e6a14abf31
fmv.d.x f19, x8
li x8, 0x272a973a289adef6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8ef78e0eb13a279a
sd x10, 0(x9)
li x10, 0x7e5a626c85b2d134
sd x10, 8(x9)
li x10, 0x64007ea062f8e671
sd x10, 16(x9)
li x10, 0x9ac34d8deea4a9ba
sd x10, 24(x9)
li x10, 0x8f1203d8f1a71e49
sd x10, 32(x9)
li x10, 0x31fe5e17f67cf0fd
sd x10, 40(x9)
li x10, 0x6a679be7bb34d7c6
sd x10, 48(x9)
li x10, 0x31665635a4adaf00
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
fli.s f13, 2.5
csrrs x16, fflags, x0
fence.i
divu x15, x17, x19
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x14, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f15, f14, f16, dyn
csrrs x15, fflags, x0
fence.i
fle.s x20, f14, f17
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
divw x13, x13, x19
fcvt.d.w f18, x16
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x15, x18
li x17, 6348854151602766873
csrrc x15, instret, x17
xor x13, x20, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
fleq.s x14, f13, f15
csrrs x17, fflags, x0
fcvtmod.w.d x16, f20, rtz
csrrs x14, fflags, x0
sraw x15, x14, x16
li x12, 2415919034
sh x15, 10(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x13, fflags, x0
fcvt.l.d x18, f13, rmm
csrrs x20, fflags, x0
li x16, -1773333638236201896
csrrs x19, dscratch1, x16
and x15, x18, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.s x19, f14, rmm
csrrs x15, fflags, x0
remw x13, x19, x16
srl x15, x15, x14
c.ebreak
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x18, x18, x18
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f14, x16, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -901321305376216411 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4523415155683089541 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 56
li x14, 3
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrc x17, frm, x14
fmsub.d f20, f19, f18, f18, rtz
csrrs x18, fflags, x0
fence.i
remuw x18, x18, x18
fcvt.d.lu f16, x17, dyn
csrrs x17, fflags, x0
c.mv x19, x13
fsgnjn.s f19, f20, f16
csrrs x17, fflags, x0
sub x17, x19, x14
li x9, 2415919036
flw f18, 12(x9)
csrrs x17, fflags, x0
mulh x19, x20, x15
fence.i
rem x15, x19, x16
fence.i
fcvt.d.s f16, f13
csrrs x14, fflags, x0
fli.d f17, 65536.0
csrrs x14, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.ebreak
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x14, x13
fence.i
c.and x14, x14
fsqrt.s f17, f19, dyn
csrrs x14, fflags, x0
slt x14, x14, x17
li x10, 2415919060
sh x14, 6(x10)
fnmadd.s f15, f13, f17, f15, rtz
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x19, x20, x15
sub x16, x15, x20
fmv.x.d x16, f14
csrrs x14, fflags, x0
xori x17, x14, -1627
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x16
csrrwi x18, dscratch1, 18
feq.s x16, f19, f13
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, dyn
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 49
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x14, x15, -1764
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x20, fflags, x0
mulhsu x13, x20, x15
li x11, 2415919048
flw f17, 16(x11)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence irw, o
c.nop
fminm.s f14, f16, f19
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x19, fflags, x0
c.lui x18, 0x6
fmv.x.w x16, f19
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rtz
csrrs x19, fflags, x0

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
