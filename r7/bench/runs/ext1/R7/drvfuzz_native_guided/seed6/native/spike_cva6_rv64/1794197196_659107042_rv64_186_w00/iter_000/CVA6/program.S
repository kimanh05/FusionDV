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
li x13, 0x5ae4e2fc4da14fac
li x14, 0x7adeea7438e2bdcd
li x15, 0xf7a07dc600e9a213
li x16, 0xdb137bb1fdf22c39
li x17, 0x8ad8cf67c2e77393
li x18, 0xa708a82370a13a42
li x19, 0xccce70697e9330f2
li x20, 0x6b5b5b49ba2ed961
li x8, 0xdf7fdeac337eec2
fmv.d.x f13, x8
li x8, 0xcd20be2398812cb1
fmv.d.x f14, x8
li x8, 0x73cf29bf26ddf1ff
fmv.d.x f15, x8
li x8, 0xd1b6e34cb6996884
fmv.d.x f16, x8
li x8, 0x9dbe80cf9ac213f6
fmv.d.x f17, x8
li x8, 0x77ac472a3b32f83e
fmv.d.x f18, x8
li x8, 0xfdf85966f8a5ba8b
fmv.d.x f19, x8
li x8, 0xbe884cdaff7c1272
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5805ce71afe56a75
sd x10, 0(x9)
li x10, 0x7b2c781e0371f84c
sd x10, 8(x9)
li x10, 0xb674db2e13d1eb02
sd x10, 16(x9)
li x10, 0x2af117ed64445fdc
sd x10, 24(x9)
li x10, 0x985d756c68ddfd9d
sd x10, 32(x9)
li x10, 0xaaf0aa77a1a5ad4e
sd x10, 40(x9)
li x10, 0x28c364a522e9bf59
sd x10, 48(x9)
li x10, 0x27439ee9092377fc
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
mulh x13, x16, x14
fminm.s f19, f15, f16
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x20, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x19, x16
fence.i
c.lui x16, 0xfffea
fsgnjn.d f19, f17, f16
csrrs x13, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
slli x18, x20, 52
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x13
fence.i
fence.i
fnmadd.s f18, f17, f20, f14, dyn
csrrs x13, fflags, x0
mulhsu x17, x19, x16
divu x20, x19, x19
li x19, 135
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrw x16, fcsr, x19
c.nop
addw x17, x16, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f15, f19, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x16, f15, f18
csrrs x16, fflags, x0
fmaxm.s f20, f17, f14
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x14, x18, x19
li x12, 2415919045
fsd f13, 1(x12)
csrrs x19, fflags, x0
fsgnjx.d f16, f15, f13
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x15, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
c.nop
fcvt.wu.s x14, f13, rup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, rtz
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 40
fmv.d.x f13, x14
csrrs x16, fflags, x0
li x2, 2415919047
c.swsp x16, 0(sp)
fmv.d.x f17, x16
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 3(x12)
csrrs x20, fflags, x0
fleq.d x18, f20, f19
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x16, x15, x14
fadd.s f17, f17, f18, dyn
csrrs x20, fflags, x0
fli.s f18, 0.75
csrrs x14, fflags, x0
xor x19, x19, x18
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 9(x12)
srli x18, x14, 34
c.slli x20, 28
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x14, fflags, x0
fcvt.d.w f18, x13
csrrs x19, fflags, x0
csrrwi x17, mcause, 30
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.add x17, x19
fsgnjx.d f17, f15, f19
csrrs x20, fflags, x0
li x20, -5529825349270141681
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, mscratch, x20
c.ebreak
fsgnjx.d f16, f14, f18
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x20, x13, x19
fcvt.s.lu f17, x18, dyn
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rne
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f15, f20, f15, rmm
csrrs x14, fflags, x0
c.addi16sp sp, 16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x20, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 16(x12)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 16(x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x16, x17
li x2, 2415919043
c.ldsp x19, 16(sp)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
c.mv x14, x20
fence.i
fence.i
fmaxm.d f16, f14, f16
csrrs x16, fflags, x0
feq.d x13, f19, f14
csrrs x18, fflags, x0
li x11, 2415919056
c.ld x14, 0(x11)
fsub.s f20, f14, f18, dyn
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
div x14, x18, x17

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
