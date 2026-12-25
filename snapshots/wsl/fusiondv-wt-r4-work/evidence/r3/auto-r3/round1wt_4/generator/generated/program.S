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
li x13, 0x46a3342a7fcb9dfe
li x14, 0xdc5adeaad3a90949
li x15, 0x645b13318eacd949
li x16, 0x603bf2b16e8e0a61
li x17, 0x763c6567435a2067
li x18, 0x2369576f91c9d7e3
li x19, 0x706a240705fc4b20
li x20, 0x80b85441c390216
li x8, 0xdab6479c2134febc
fmv.d.x f13, x8
li x8, 0x9cad00ca16458b80
fmv.d.x f14, x8
li x8, 0x7de2e1f3e0043c8e
fmv.d.x f15, x8
li x8, 0xc3cd5f18e8d0a7f5
fmv.d.x f16, x8
li x8, 0xe0dd7ec303daca40
fmv.d.x f17, x8
li x8, 0xbefac2ad3aca6d04
fmv.d.x f18, x8
li x8, 0x99702634e29a82c9
fmv.d.x f19, x8
li x8, 0xdb5d545e6333b84c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5d041fb38f2a46f5
sd x10, 0(x9)
li x10, 0x56099e7af86ba21e
sd x10, 8(x9)
li x10, 0xf1d6221152ab59f
sd x10, 16(x9)
li x10, 0xf075b58f35f8de38
sd x10, 24(x9)
li x10, 0xd55d2a8f972b777c
sd x10, 32(x9)
li x10, 0x263cdfc17b52c3a7
sd x10, 40(x9)
li x10, 0x3d6c7eb8156796ee
sd x10, 48(x9)
li x10, 0x72e05a6a2fce1312
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919038
fsd f16, 2(x10)
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 31
fcvt.d.s f13, f13
csrrs x14, fflags, x0
mulhu x20, x18, x18
c.mv x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x16
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 16(x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x17, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
fminm.s f13, f14, f13
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x19, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x19, x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x13, f20, f19
csrrs x15, fflags, x0
c.nop
rem x18, x20, x18
c.xor x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x18
fence.i
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 6(x12)
csrrs x18, fflags, x0
andi x18, x13, 1224
fmv.w.x f14, x16
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x19, x16
mul x15, x18, x18
c.addi x13, 22
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x19, f18, f17
csrrs x13, fflags, x0
fmaxm.s f16, f18, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x18, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f18, f19, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.s x16, f18, rup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x16, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x18, x15
fmul.d f16, f20, f18, rne
csrrs x20, fflags, x0
fence.i
div x14, x17, x19
fcvt.s.d f15, f16, rup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -21
fmax.s f19, f15, f20
csrrs x19, fflags, x0
c.sub x13, x15
li x18, -4589190574114259411
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrs x16, instret, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x17
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x16, x14, x20
fround.d f15, f14, rtz
csrrs x19, fflags, x0
fadd.s f20, f14, f20, dyn
csrrs x15, fflags, x0
fnmadd.d f14, f20, f17, f20, dyn
csrrs x14, fflags, x0
fcvt.s.w f14, x20, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f17, f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
srlw x20, x15, x17
fsgnj.s f20, f17, f17
csrrs x16, fflags, x0
fsub.d f16, f15, f17, rne
csrrs x18, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
fli.s f15, 128.0
csrrs x18, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f17, f20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence rw, ior
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x13
fle.d x19, f19, f18
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x16, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4726429450597439275 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4028905653575031194 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f15, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
fcvt.s.wu f13, x15, dyn
csrrs x16, fflags, x0
li x9, 2415919036
sd x15, 7(x9)
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x19, x19, x20
fence.i
c.addw x14, x15
fminm.s f17, f20, f15
csrrs x19, fflags, x0
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x10)
sraiw x14, x15, 1
li x18, 1091110532
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x13, dcsr, x18
fcvt.d.l f20, x16, rdn
csrrs x14, fflags, x0
lui x20, 200704
csrrsi x19, dcsr, 1
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x18, fflags, x0
fmv.w.x f20, x19
csrrs x19, fflags, x0
fadd.s f16, f20, f20, dyn
csrrs x20, fflags, x0
fmin.s f18, f15, f19
csrrs x18, fflags, x0
slli x13, x14, 46
li x2, 2415919050
c.swsp x20, 12(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 23
divu x20, x18, x16
fmadd.s f14, f16, f18, f14, dyn
csrrs x17, fflags, x0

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
