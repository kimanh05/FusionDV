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
li x13, 0x9c790d9abd502de2
li x14, 0x2126be1ed7eb0835
li x15, 0x222f74bd5ad87ee
li x16, 0x8ee4a8abca98469e
li x17, 0x90a5089118525dc4
li x18, 0x978e60d6e2ec03b8
li x19, 0xaad7efc2123c3a4d
li x20, 0x7ceefca6fa8e2837
li x8, 0x7977a4a0d2a676c8
fmv.d.x f13, x8
li x8, 0xceaeb3da6cdea69b
fmv.d.x f14, x8
li x8, 0x931880c54230565c
fmv.d.x f15, x8
li x8, 0x6e21a9449616c611
fmv.d.x f16, x8
li x8, 0x2830b0e3fcc394a2
fmv.d.x f17, x8
li x8, 0x6518b50b8a17a2a
fmv.d.x f18, x8
li x8, 0x243f4e9baa876c6b
fmv.d.x f19, x8
li x8, 0xa21c7ca674b50a84
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9a3e75fd7e81871e
sd x10, 0(x9)
li x10, 0xb68af5f63ccdb226
sd x10, 8(x9)
li x10, 0x89e39d365e01b71b
sd x10, 16(x9)
li x10, 0x1e8d95566bf78a99
sd x10, 24(x9)
li x10, 0x9214b3aba85244a3
sd x10, 32(x9)
li x10, 0x2523114fde3a477f
sd x10, 40(x9)
li x10, 0x2987ee17448a00c9
sd x10, 48(x9)
li x10, 0xef73dd4946cf3367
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x17, x16, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x14, fflags, x0
fle.s x14, f17, f15
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x14
c.mv x20, x17
csrrsi x19, instret, 23
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x20
li x10, 2415919038
c.ld x13, 8(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.d x13, f18, rtz
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x20
li x2, 2415919062
c.sdsp x19, 0(sp)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 6(x9)
csrrs x19, fflags, x0
fcvt.lu.s x14, f14, dyn
csrrs x17, fflags, x0
fadd.d f13, f15, f18, dyn
csrrs x15, fflags, x0
c.ebreak
fmul.d f18, f13, f15, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x15, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x17, fflags, x0
fle.s x20, f19, f20
csrrs x14, fflags, x0
c.li x16, -17
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x15
flt.s x13, f14, f14
csrrs x17, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 12(sp)
fence.i
fmsub.d f19, f19, f16, f14, rup
csrrs x13, fflags, x0
li x8, 2415919044
lwu x17, 10(x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
fence.i
li x11, 2415919049
flw f18, 11(x11)
csrrs x14, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f14, f19, f15
csrrs x20, fflags, x0
fnmadd.s f14, f16, f20, f18, dyn
csrrs x18, fflags, x0
mul x15, x13, x15
c.xor x15, x13
c.nop
fltq.s x15, f14, f19
csrrs x18, fflags, x0
remw x14, x18, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x18, x20
srli x18, x13, 61
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x17
c.subw x15, x13
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x16, x17
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x14
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x17, x16, -1386
fleq.s x20, f17, f14
csrrs x18, fflags, x0
li x20, -2544831255498730617
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x20, time, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 52
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
andi x17, x17, 1024
fcvt.l.d x18, f19, rtz
csrrs x14, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srlw x19, x14, x15
fence.i
fcvt.lu.s x19, f15, dyn
csrrs x17, fflags, x0
c.sub x15, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rne
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
c.sub x14, x13
remw x14, x15, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
fle.d x17, f13, f19
csrrs x20, fflags, x0
c.lui x15, 0xd
ori x13, x13, -917
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rtz
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x16
csrrs x20, fflags, x0
fence.i
li x9, 2415919041
lh x17, 0(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fleq.d x13, f16, f19
csrrs x19, fflags, x0
froundnx.s f19, f19, rup
csrrs x13, fflags, x0
srlw x16, x19, x14
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 7(x8)
csrrs x18, fflags, x0
li x11, 2415919037
flw f13, 7(x11)
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x13, x13, 23
csrrwi x19, dscratch0, 12
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x16, x15
li x16, 1058949526498732765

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
