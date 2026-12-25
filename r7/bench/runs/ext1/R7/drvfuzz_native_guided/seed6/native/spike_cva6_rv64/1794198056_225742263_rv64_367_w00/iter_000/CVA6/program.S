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
li x13, 0xe975c259781998fa
li x14, 0x778598b0a4912e02
li x15, 0xa5f2e305e190b6fc
li x16, 0xb79b7e4e1d0a5e5d
li x17, 0x95130760d85fa68b
li x18, 0x85a215b9c12a625d
li x19, 0x27fe68bd02194119
li x20, 0x2d99cae5328cedf7
li x8, 0x1388b846e2abbe55
fmv.d.x f13, x8
li x8, 0x6dda0d9f9da3c3aa
fmv.d.x f14, x8
li x8, 0x659a836866f6367e
fmv.d.x f15, x8
li x8, 0xc50021c6654b9f02
fmv.d.x f16, x8
li x8, 0x5963f43d73c33ba5
fmv.d.x f17, x8
li x8, 0xe96062182cc735d9
fmv.d.x f18, x8
li x8, 0xcbae977aaa9731c9
fmv.d.x f19, x8
li x8, 0xb970e9b9c1c4b620
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb9c67c9c15b4df75
sd x10, 0(x9)
li x10, 0x8606a6538aaa0b73
sd x10, 8(x9)
li x10, 0x84b4c0946a1b57b6
sd x10, 16(x9)
li x10, 0xeae838fd9c33dff5
sd x10, 24(x9)
li x10, 0x8eed913bcd916fd0
sd x10, 32(x9)
li x10, 0xf49ae962fdedf1b8
sd x10, 40(x9)
li x10, 0x7101348f8a968eac
sd x10, 48(x9)
li x10, 0xcf704047c5abf6b8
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
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x20, x20
fence.i
fle.d x19, f13, f17
csrrs x20, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x17, fflags, x0
froundnx.s f16, f15, dyn
csrrs x16, fflags, x0
fcvt.s.lu f17, x14, dyn
csrrs x17, fflags, x0
fleq.d x13, f18, f19
csrrs x19, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x20
fsgnjx.d f19, f18, f19
csrrs x16, fflags, x0
divu x13, x16, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 35
li x10, 2415919061
fsd f13, 0(x10)
csrrs x14, fflags, x0
slliw x17, x14, 1
c.lui x14, 0xc
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x13, mscratch, 18
li x9, 2415919051
sh x20, 14(x9)
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x14, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x16, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x15, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x20, f17, f17
csrrs x19, fflags, x0
c.ebreak
fence.i
fence.i
fli.s f19, 0.25
csrrs x17, fflags, x0
ori x17, x13, -1768
li x2, 2415919052
c.swsp x17, 12(sp)
fli.s f20, 0x1.0p-16
csrrs x19, fflags, x0
mulhu x16, x17, x15
li x9, 2415919062
c.sw x15, 8(x9)
fmin.d f15, f13, f20
csrrs x14, fflags, x0
fltq.s x19, f16, f20
csrrs x20, fflags, x0
fcvtmod.w.d x20, f18, rtz
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x18, x16, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fmin.s f17, f19, f13
csrrs x13, fflags, x0
fcvt.d.wu f14, x17
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, -3
fcvtmod.w.d x20, f19, rtz
csrrs x16, fflags, x0
fmaxm.d f17, f14, f17
csrrs x14, fflags, x0
li x9, 2415919037
lhu x19, 5(x9)
fleq.s x15, f20, f14
csrrs x20, fflags, x0
fence.i
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x15
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 1(x8)
csrrci x18, dscratch1, 7
mulw x16, x14, x15
fence.i
li x9, 2415919041
c.sw x15, 0(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f17, f20, f15, rtz
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x14
divw x19, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x13, f13, f17
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
c.andi x14, -13
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.subw x13, x15
divw x19, x18, x18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f17, f20, f20
csrrs x19, fflags, x0
li x8, 2415919035
lb x17, 2(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, -20
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 5(x8)
fmsub.s f15, f14, f14, f15, rmm
csrrs x17, fflags, x0
csrrsi x15, fflags, 1
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x16, 19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x10, 2415919058
lh x14, 13(x10)
fcvt.s.d f14, f13, rtz
csrrs x17, fflags, x0
flt.s x19, f20, f14
csrrs x18, fflags, x0
fdiv.d f20, f14, f20, rne
csrrs x20, fflags, x0
c.slli x20, 28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -19
lui x19, 892928
csrrci x20, time, 8
divu x20, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x13, f15, f15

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
