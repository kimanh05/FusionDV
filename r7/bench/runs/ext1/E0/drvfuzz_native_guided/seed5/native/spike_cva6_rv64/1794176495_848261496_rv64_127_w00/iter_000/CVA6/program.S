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
li x13, 0x52f3cf4212f1cbb4
li x14, 0x2a3109e5314a8894
li x15, 0x6eba25e96ebe9241
li x16, 0xeae2f7df4c7150aa
li x17, 0xf056b6f8f4640b84
li x18, 0x1f594dc4ecc7837b
li x19, 0xccd78239ee750845
li x20, 0x8fabfcae5c1c6c7
li x8, 0x6ce75c7ea6485f8
fmv.d.x f13, x8
li x8, 0xd013c43de8f0c5c8
fmv.d.x f14, x8
li x8, 0x164f1132d3632dd4
fmv.d.x f15, x8
li x8, 0x476e80d71d349888
fmv.d.x f16, x8
li x8, 0x7136dab325323b2a
fmv.d.x f17, x8
li x8, 0xd0cf988203f14c19
fmv.d.x f18, x8
li x8, 0x2735277638708cca
fmv.d.x f19, x8
li x8, 0xa38f04a1b859bf76
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x333e8675fd1330aa
sd x10, 0(x9)
li x10, 0x1d5b5b3a604f8144
sd x10, 8(x9)
li x10, 0xad54c342ee52fb2b
sd x10, 16(x9)
li x10, 0xac9988a8d9c09298
sd x10, 24(x9)
li x10, 0xba61c84a72cf141e
sd x10, 32(x9)
li x10, 0xfc21310a084a904c
sd x10, 40(x9)
li x10, 0xd0f67ea88b25894d
sd x10, 48(x9)
li x10, 0xd06a27cb117932e4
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
c.li x16, 22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f19, f16, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x19, x19
fleq.s x16, f14, f13
csrrs x15, fflags, x0
li x10, 2415919045
lhu x14, 5(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, rtz
csrrs x19, fflags, x0
fle.d x15, f20, f16
csrrs x15, fflags, x0
srlw x15, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x14
fence.i
fmul.s f20, f17, f19, rmm
csrrs x13, fflags, x0
fmax.s f15, f17, f14
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f15, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence iorw, io
li x16, -1 # SDModel boundary_value: integer boundary operand
addw x19, x16, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
fcvt.w.s x19, f15, rtz
csrrs x13, fflags, x0
xor x15, x20, x14
fcvt.lu.d x18, f18, dyn
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x16
fmul.d f14, f19, f17, dyn
csrrs x15, fflags, x0
divu x13, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
slliw x20, x16, 15
c.subw x15, x14
fence.tso
mul x13, x16, x16
fsgnj.s f18, f19, f20
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x16, x14, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 8
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x14, x20
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x12)
li x11, 2415919068
c.lw x15, 12(x11)
divu x13, x19, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x20, x20
fsgnjx.s f16, f18, f18
csrrs x18, fflags, x0
fnmsub.d f19, f14, f15, f15, dyn
csrrs x18, fflags, x0
fcvt.l.d x18, f13, dyn
csrrs x19, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x13, f15
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x20, x16
slt x13, x18, x17
li x12, 2415919059
fsw f18, 3(x12)
csrrs x18, fflags, x0
fence.i
c.nop
fnmadd.s f17, f16, f16, f19, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x15, f18, f13
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 3
mulh x17, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.d f16, f17, rdn
csrrs x15, fflags, x0
csrrci x15, mcause, 5
csrrsi x14, mcause, 17
li x16, 0 # SDModel boundary_value: integer boundary operand
and x14, x16, x14
li x17, 8838851184668681857
csrrw x14, time, x17
fmadd.d f18, f20, f15, f20, rne
csrrs x17, fflags, x0
remuw x14, x16, x17
fence.i
fmv.d.x f14, x15
csrrs x20, fflags, x0
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x18, fcsr, 3
li x10, 2415919070
sh x15, 7(x10)
fcvt.s.d f13, f17, dyn
csrrs x13, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 13(x9)
c.add x14, x14
fround.s f13, f18, rdn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rne
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 4(x12)
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, rne
csrrs x13, fflags, x0
li x10, 2415919069
flw f16, 14(x10)
csrrs x18, fflags, x0
fence.i
fnmsub.s f18, f16, f16, f18, rup
csrrs x18, fflags, x0
li x18, 4794309031864896419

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
