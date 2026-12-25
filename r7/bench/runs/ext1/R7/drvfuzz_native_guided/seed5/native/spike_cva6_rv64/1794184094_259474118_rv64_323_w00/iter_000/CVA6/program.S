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
li x13, 0xb5f3e3a65f809cc5
li x14, 0xb67460b41fec8c6b
li x15, 0xa24191168b42fdbd
li x16, 0x1527b5576ee46e36
li x17, 0x916d08b2ee525ef8
li x18, 0x6f95d917d3211721
li x19, 0x6fdc4e9858793a03
li x20, 0x5eafb0580a919107
li x8, 0x1eac564bc3f0dcd8
fmv.d.x f13, x8
li x8, 0xddfb4b28b0bfb0e7
fmv.d.x f14, x8
li x8, 0x6eb8420249039bdd
fmv.d.x f15, x8
li x8, 0x23b67533235d1076
fmv.d.x f16, x8
li x8, 0xcc70812da3df9a78
fmv.d.x f17, x8
li x8, 0x567dfd461c3d30e3
fmv.d.x f18, x8
li x8, 0x54e7215a0b81678a
fmv.d.x f19, x8
li x8, 0x37d38ae6412867a4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x97ee75d2390afa37
sd x10, 0(x9)
li x10, 0xf3f4196a17678531
sd x10, 8(x9)
li x10, 0xdd62a4fc11ff253e
sd x10, 16(x9)
li x10, 0xd80321ed5fca385e
sd x10, 24(x9)
li x10, 0x6e8d00da8441e715
sd x10, 32(x9)
li x10, 0xa2a30f7beae433df
sd x10, 40(x9)
li x10, 0x2a6fbfe1da323bb5
sd x10, 48(x9)
li x10, 0xca2005ef763bb4fe
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fence.i
fence.i
fminm.s f18, f19, f13
csrrs x19, fflags, x0
mulw x18, x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x16, f17, dyn
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x13
fminm.d f20, f19, f14
csrrs x18, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 2(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.subw x15, x13
mul x18, x13, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x17, x19
fence.i
divu x16, x20, x14
sra x20, x18, x14
fnmadd.s f19, f16, f20, f13, rup
csrrs x14, fflags, x0
addw x13, x14, x14
c.addi x19, -25
fcvt.w.d x13, f20, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srai x13, 41
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x15, x15
fence.i
fence.i
c.li x17, -27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f13, f18, f16, f15, rne
csrrs x13, fflags, x0
csrrci x20, instret, 14
c.lui x14, 0x9
fminm.s f20, f17, f15
csrrs x20, fflags, x0
fclass.s x16, f13
csrrs x14, fflags, x0
fle.s x14, f20, f20
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x17, x16
li x2, 2415919042
c.ldsp x19, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, rne
csrrs x20, fflags, x0
fmv.x.d x15, f14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.d f20, f15, f19
csrrs x15, fflags, x0
fence.i
fcvt.d.s f18, f19
csrrs x19, fflags, x0
fmadd.d f15, f13, f14, f15, rdn
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x17, x13
c.addw x13, x15
fcvt.s.lu f19, x18, dyn
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f15, f17, f15
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x16
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 3(x9)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 15(x10)
csrrs x19, fflags, x0
li x2, 2415919043
c.ldsp x19, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f17, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.d.x f16, x13
csrrs x18, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 5(x10)
fmaxm.d f20, f13, f16
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x20, x16
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x17, x16, 57
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2235198021 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 131279887 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.or x15, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5675798007184096253 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -7470733918426757516 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 14(x9)
csrrs x20, fflags, x0
fsgnj.s f14, f16, f17
csrrs x13, fflags, x0
fmadd.d f16, f18, f19, f15, rdn
csrrs x19, fflags, x0
c.sub x14, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x17
li x8, 2415919051
sb x18, 1(x8)
fminm.d f17, f15, f13
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x14, x18, x19
fmul.d f17, f19, f13, dyn
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x14
c.or x14, x13
froundnx.d f13, f20, rne
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x15
c.srai x13, 25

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
