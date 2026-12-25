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
li x13, 0xddb2a1145753f0f5
li x14, 0xe6fef264d853fe32
li x15, 0xce4a4e06ff9ff01
li x16, 0x45d6f5a053dce979
li x17, 0xbf5fb6de4020e2a2
li x18, 0x568e87129fecd64e
li x19, 0xf00a37e72ddf3d0
li x20, 0x44cf0d4d9efc7e58
li x8, 0xa070be8fbbeadf08
fmv.d.x f13, x8
li x8, 0xf880bcb1753d7adb
fmv.d.x f14, x8
li x8, 0xf802a4b3a8845de7
fmv.d.x f15, x8
li x8, 0x75c6a115f6f6df9f
fmv.d.x f16, x8
li x8, 0x629cd7788d7731c5
fmv.d.x f17, x8
li x8, 0xcd90c9fcb66e29f6
fmv.d.x f18, x8
li x8, 0x837872d73bc4108d
fmv.d.x f19, x8
li x8, 0x9e5959998965951d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe2bf1039de177303
sd x10, 0(x9)
li x10, 0x67c8b842dddc5335
sd x10, 8(x9)
li x10, 0x5b2c3e48424ed19f
sd x10, 16(x9)
li x10, 0xbace526291506a0b
sd x10, 24(x9)
li x10, 0x47ca506287e76ce6
sd x10, 32(x9)
li x10, 0xcadc0e1e8e38ae74
sd x10, 40(x9)
li x10, 0x880cb7cd1d02b224
sd x10, 48(x9)
li x10, 0x2248872c223ff768
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
fsqrt.s f17, f20, dyn
csrrs x14, fflags, x0
li x16, 1140929112
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x13, dcsr, x16
c.andi x13, -22
subw x18, x16, x17
slti x16, x18, 267
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, rup
csrrs x20, fflags, x0
mulh x16, x19, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x13, x13, 269
c.addw x15, x14
fnmadd.s f18, f20, f17, f14, rmm
csrrs x16, fflags, x0
froundnx.d f17, f14, dyn
csrrs x20, fflags, x0
fadd.d f16, f16, f16, rtz
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x13
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x16, x15
fence.i
li x2, 2415919062
c.sdsp x18, 16(sp)
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x15, x15
fence.i
remu x18, x13, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x15, x20, x13
c.ebreak
csrrsi x20, frm, 31
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 31
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
remuw x18, x17, x15
li x10, 2415919063
flw f18, 11(x10)
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, -26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.d f18, f16, f13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x17, 63
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, rne
csrrs x20, fflags, x0
addi x18, x18, -1038
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x15, -196
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x9)
c.nop
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x20, 1315
fmadd.s f15, f15, f20, f15, rup
csrrs x14, fflags, x0
li x9, 2415919034
flw f17, 10(x9)
csrrs x13, fflags, x0
li x2, 2415919035
c.swsp x18, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 72
csrrc x13, fcsr, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x14
fence.i
li x2, 2415919053
c.lwsp x18, 0(sp)
fsgnjn.s f17, f18, f14
csrrs x13, fflags, x0
fmaxm.s f18, f17, f14
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x14, x18, x13
li x10, 2415919050
sb x14, 12(x10)
li x12, 2415919052
flw f16, 1(x12)
csrrs x15, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f14, f16, f19
csrrs x20, fflags, x0
csrrsi x19, fcsr, 21
li x19, 5177358343239294924
csrrc x17, dpc, x19
fltq.d x16, f19, f13
csrrs x20, fflags, x0
mulw x15, x16, x16
srlw x17, x18, x18
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x14
fence.i
fminm.s f14, f16, f15
csrrs x17, fflags, x0
fli.s f13, 0x1.0p-16
csrrs x19, fflags, x0
fcvt.d.lu f16, x17, rne
csrrs x18, fflags, x0
or x14, x13, x16
fsub.s f17, f17, f18, dyn
csrrs x19, fflags, x0
fnmadd.s f18, f19, f19, f19, rne
csrrs x17, fflags, x0
fltq.s x16, f14, f13
csrrs x15, fflags, x0
fmin.d f19, f14, f20
csrrs x13, fflags, x0
li x12, 2415919046
c.lw x13, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 9(x12)
sll x14, x19, x13
fli.d f14, inf
csrrs x14, fflags, x0
fsqrt.d f15, f13, rtz
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x14, -1016
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x16
li x10, 2415919059
lw x20, 0(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x17, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9159667372160514332 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2832236454898435256 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f17, x18, rmm
csrrs x16, fflags, x0
c.lui x17, 0xfffe6
remuw x18, x17, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x18, x17, x15
fadd.d f16, f17, f17, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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
