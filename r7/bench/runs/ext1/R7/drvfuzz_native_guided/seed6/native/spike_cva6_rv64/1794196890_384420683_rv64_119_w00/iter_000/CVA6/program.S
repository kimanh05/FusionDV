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
li x13, 0xdef09a5b317be862
li x14, 0x2bf5312fc1ff59d2
li x15, 0x3f3e4bf0e0206567
li x16, 0xc2227caf50cd049a
li x17, 0x351c84899674ace8
li x18, 0x70d12feb5fadc95c
li x19, 0xa96d4ef07b10a74c
li x20, 0xa1d2d948099e352
li x8, 0x28e0d92798fb8e8f
fmv.d.x f13, x8
li x8, 0xe94c0cd3420d9317
fmv.d.x f14, x8
li x8, 0xe3569d4781ec5723
fmv.d.x f15, x8
li x8, 0xff43fde092af99ed
fmv.d.x f16, x8
li x8, 0x4c81204526194941
fmv.d.x f17, x8
li x8, 0x72e94b77212005bc
fmv.d.x f18, x8
li x8, 0x9862aa2c6c751f4b
fmv.d.x f19, x8
li x8, 0xb2a957652c566b73
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5139d37bd2bb347b
sd x10, 0(x9)
li x10, 0x97a1326c09474a5b
sd x10, 8(x9)
li x10, 0xb9dc6b84482cc4e
sd x10, 16(x9)
li x10, 0x85615e5735a78b55
sd x10, 24(x9)
li x10, 0x2cbefa22e1681a6e
sd x10, 32(x9)
li x10, 0x1e3ee6a7bb6d8d3b
sd x10, 40(x9)
li x10, 0x3682f4cbbd0ac147
sd x10, 48(x9)
li x10, 0x6766a3eb1e0f19a7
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
fcvt.lu.s x13, f15, dyn
csrrs x17, fflags, x0
mulhu x19, x14, x13
divuw x19, x19, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.wu f13, x17, rmm
csrrs x13, fflags, x0
slliw x14, x16, 21
li x8, 2415919061
fld f15, 3(x8)
csrrs x13, fflags, x0
remu x14, x15, x20
li x12, 2415919048
sw x20, 15(x12)
fadd.s f16, f18, f17, dyn
csrrs x20, fflags, x0
fence.i
fmv.w.x f20, x19
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x19
feq.s x18, f18, f19
csrrs x15, fflags, x0
fsqrt.s f16, f20, dyn
csrrs x13, fflags, x0
or x20, x17, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x17, x16
remu x19, x17, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x19
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 3(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x15
fence.i
slti x20, x16, 1006
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x9)
divw x15, x20, x20
c.li x13, 7
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fle.s x18, f18, f16
csrrs x15, fflags, x0
mulh x18, x16, x18
fcvt.w.s x14, f18, rtz
csrrs x14, fflags, x0
slliw x14, x18, 7
li x9, 2415919053
lw x14, 9(x9)
c.or x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
slti x13, x18, -1466
fcvtmod.w.d x19, f16, rtz
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.s f17, f15, rmm
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x14
fmin.d f15, f16, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x18, f16, f14
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 7
fmv.x.w x16, f14
csrrs x15, fflags, x0
csrrwi x14, dscratch1, 8
add x17, x17, x18
li x10, 2415919060
c.sd x13, 8(x10)
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x14, x13, 12
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x20, -9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
fclass.d x16, f17
csrrs x13, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x18
li x2, 2415919050
c.swsp x17, 16(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x15
ori x16, x16, 1253
fmsub.s f15, f16, f14, f14, rup
csrrs x13, fflags, x0
c.addiw x18, -8
fltq.s x15, f14, f14
csrrs x14, fflags, x0
fcvt.wu.s x20, f14, rtz
csrrs x13, fflags, x0
fmaxm.d f13, f20, f14
csrrs x20, fflags, x0
fence.i
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 7(x11)
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2420966045 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4198275891 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f13, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919060
sd x17, 16(x8)
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x16, x17
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
fmaxm.d f19, f17, f18
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x18
fcvt.d.w f19, x20
csrrs x19, fflags, x0
fsgnjn.s f15, f16, f18
csrrs x14, fflags, x0
c.addi16sp sp, 16
fcvt.w.d x16, f13, dyn
csrrs x19, fflags, x0
fcvt.w.d x18, f19, rtz
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 7
fence.i
feq.d x18, f18, f13
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x8)
rem x19, x14, x15
li x8, 2415919067
lhu x18, 13(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919059
fsd f17, 6(x9)
csrrs x20, fflags, x0
lui x18, 217088
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x19, rne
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
