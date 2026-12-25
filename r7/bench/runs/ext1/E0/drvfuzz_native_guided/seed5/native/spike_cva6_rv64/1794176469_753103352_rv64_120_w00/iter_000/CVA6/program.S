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
li x13, 0x6a44a9e18b4f2a0b
li x14, 0x6264dc9fa1cdb2cb
li x15, 0x8fec9cdd1aefdbfd
li x16, 0x9da955cd6ca2f55b
li x17, 0xccb13cdf7677225d
li x18, 0x83f157471c37f460
li x19, 0x4478913b450f9468
li x20, 0x3337634942c93a05
li x8, 0x7e1a18780e1ba22c
fmv.d.x f13, x8
li x8, 0xb06d112d63888fec
fmv.d.x f14, x8
li x8, 0xeb3d1c821e4252bd
fmv.d.x f15, x8
li x8, 0x910818e8a65b9b57
fmv.d.x f16, x8
li x8, 0x22ed92b20ad35bdb
fmv.d.x f17, x8
li x8, 0x948ccba7310113f4
fmv.d.x f18, x8
li x8, 0x5fce020aa260638b
fmv.d.x f19, x8
li x8, 0x798de571c4c06898
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ee55cfb125a4810
sd x10, 0(x9)
li x10, 0x6564d1d7e01898e8
sd x10, 8(x9)
li x10, 0xf3dca379474ad5
sd x10, 16(x9)
li x10, 0xdec7c079cd11e9fa
sd x10, 24(x9)
li x10, 0xd313bcd4f98dde2d
sd x10, 32(x9)
li x10, 0xd8bcc7617b6af8fd
sd x10, 40(x9)
li x10, 0xfbc321f1209f2630
sd x10, 48(x9)
li x10, 0x805d770c2910b6cf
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.d.x f20, x14
csrrs x13, fflags, x0
lui x15, 671744
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -57860438270680606
csrrc x15, mtval, x15
flt.d x20, f18, f20
csrrs x18, fflags, x0
fround.s f20, f16, rmm
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x18, x20, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
remw x16, x15, x16
slt x20, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x15, x14, x19
fmv.x.w x16, f20
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 51
li x8, 2415919064
c.lw x13, 12(x8)
li x10, 2415919046
lwu x14, 9(x10)
c.and x14, x15
fcvt.d.lu f18, x20, rup
csrrs x16, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x17, fflags, x0
remuw x15, x18, x20
fdiv.d f16, f13, f19, dyn
csrrs x17, fflags, x0
fround.s f20, f13, dyn
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -1737
divuw x17, x18, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x20, 30
fle.s x15, f19, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919034
c.sw x14, 16(x11)
c.nop
divu x19, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x12, 2415919042
sw x13, 6(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
c.slli x19, 53
fsgnj.s f20, f17, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x15, x18, x20
fmv.x.w x17, f15
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x14, x15, x13
srai x19, x19, 11
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x17, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
c.srli x14, 32
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x17, x18
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
and x18, x13, x16
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 12(x12)
csrrs x20, fflags, x0
fsgnj.s f18, f18, f18
csrrs x13, fflags, x0
li x16, -2672856125879424879
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x14, time, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x15, 31
fcvt.d.s f16, f20
csrrs x18, fflags, x0
feq.s x19, f18, f15
csrrs x19, fflags, x0
fence.tso
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x17
fcvt.lu.s x15, f16, rmm
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, 14
fmv.w.x f17, x14
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
fence.i
slliw x15, x20, 25
csrrci x19, instret, 13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 56
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rmm
csrrs x17, fflags, x0
rem x18, x20, x13
fround.d f19, f14, dyn
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slti x18, x15, 1071
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrsi x20, frm, 22
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x15
fcvtmod.w.d x15, f15, rtz
csrrs x20, fflags, x0
fmin.d f16, f17, f17
csrrs x17, fflags, x0
fleq.d x14, f14, f20
csrrs x16, fflags, x0
fmsub.s f17, f16, f13, f17, rup
csrrs x13, fflags, x0
fround.s f14, f19, rmm
csrrs x13, fflags, x0
fence.i
fminm.d f18, f20, f16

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
