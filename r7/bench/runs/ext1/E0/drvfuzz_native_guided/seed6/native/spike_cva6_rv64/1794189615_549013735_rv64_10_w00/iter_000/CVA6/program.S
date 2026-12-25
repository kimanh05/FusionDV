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
li x13, 0xcb194320ac974140
li x14, 0x8768afffb0ce3654
li x15, 0x8643b9bf99825e35
li x16, 0x4ca96e4d98dbee4a
li x17, 0x17d448844d85f6d7
li x18, 0x5a4a8cffe271acb4
li x19, 0x45fdbee3207e0d1a
li x20, 0xe99c19bc8b4e4662
li x8, 0x7c9e9fbe9c7d189b
fmv.d.x f13, x8
li x8, 0xd565d8a457e21032
fmv.d.x f14, x8
li x8, 0xd7317951d83defd5
fmv.d.x f15, x8
li x8, 0xce14fac114ec00fd
fmv.d.x f16, x8
li x8, 0x174e49f56b9f758
fmv.d.x f17, x8
li x8, 0x6eaca842b6e5892b
fmv.d.x f18, x8
li x8, 0x472e45d90d61e317
fmv.d.x f19, x8
li x8, 0x47bc7a997e51e9f6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6edba699e181e76
sd x10, 0(x9)
li x10, 0x9ce368f3005efbf8
sd x10, 8(x9)
li x10, 0x2d2981418c074d56
sd x10, 16(x9)
li x10, 0xcc33c29938250ec1
sd x10, 24(x9)
li x10, 0x694806bc085f089d
sd x10, 32(x9)
li x10, 0xde64aa9b59c956e5
sd x10, 40(x9)
li x10, 0x1348eb8b783f26b0
sd x10, 48(x9)
li x10, 0x14ab3ff5dd438800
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
c.srli x14, 39
fcvt.s.wu f19, x17, rup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addw x19, x18, x20
fcvt.w.d x18, f15, rdn
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x20, x16
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3098235104038612372 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1282104536383998367 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x19, x13, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x19, x15, x20
fcvt.d.w f20, x20
csrrs x14, fflags, x0
li x10, 2415919048
sh x13, 13(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -6559376498682971751 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2063734884585091486 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.s f20, f17, f16, dyn
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x18, f18, f17
csrrs x13, fflags, x0
c.andi x13, -28
fmadd.s f16, f17, f14, f15, rtz
csrrs x16, fflags, x0
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 8(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, rup
csrrs x18, fflags, x0
li x2, 2415919045
c.ldsp x18, 0(sp)
c.or x13, x15
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 15(x11)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f14, 0.3125
csrrs x19, fflags, x0
fmsub.s f20, f17, f20, f20, dyn
csrrs x14, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x14, x16
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x19
li x10, 2415919071
ld x13, 16(x10)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919070
lwu x17, 14(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, dyn
csrrs x16, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 6(x12)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x18, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 27
divuw x14, x19, x14
fleq.s x14, f15, f15
csrrs x20, fflags, x0
li x14, 0
csrrc x14, frm, x14
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x8)
fcvt.s.lu f14, x19, dyn
csrrs x18, fflags, x0
slliw x17, x19, 12
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 9(x10)
csrrs x19, fflags, x0
fsgnjn.d f15, f16, f14
csrrs x18, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 5(x12)
li x2, 2415919041
c.sdsp x17, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
slti x14, x19, -797
c.nop
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x16, x16, x19
c.add x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x18
c.ebreak
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
c.slli x15, 27
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, dyn
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fsqrt.s f17, f18, rmm
csrrs x15, fflags, x0
fence.i
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 15(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x13
fence.i
fmin.d f18, f17, f14
csrrs x16, fflags, x0
c.mv x16, x16
fcvt.lu.d x17, f19, rup
csrrs x16, fflags, x0
fence.i
mulhsu x16, x16, x17
csrrwi x18, dpc, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f18, f16, f14, rdn # Post data-sensitive cleanup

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
