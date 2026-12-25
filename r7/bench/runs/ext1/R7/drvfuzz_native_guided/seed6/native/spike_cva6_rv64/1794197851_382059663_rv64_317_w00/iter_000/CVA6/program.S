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
li x13, 0x37e47a7160e91e62
li x14, 0xe4ad1e17c578e1ce
li x15, 0x2e6d7172718b3302
li x16, 0xa839d1d36bed6995
li x17, 0xaa8bd745ce35f789
li x18, 0xea9de926ba1eb0c5
li x19, 0x7de8b91b2078e972
li x20, 0x6bac86f0d81b1cba
li x8, 0xe28fd40ca270e3af
fmv.d.x f13, x8
li x8, 0xcbae9d4c208f5c54
fmv.d.x f14, x8
li x8, 0x996d9119e9f387cd
fmv.d.x f15, x8
li x8, 0x44a5d2a0de4ea9e9
fmv.d.x f16, x8
li x8, 0x168b48836a805a33
fmv.d.x f17, x8
li x8, 0xd4ebea1a40e2df20
fmv.d.x f18, x8
li x8, 0x6358608936a2c203
fmv.d.x f19, x8
li x8, 0xccf7cf141322dbf5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa00b8a8672be36fa
sd x10, 0(x9)
li x10, 0x5f23dfc3803ed086
sd x10, 8(x9)
li x10, 0x136bae1080fc4705
sd x10, 16(x9)
li x10, 0xd0543c8425c2aafe
sd x10, 24(x9)
li x10, 0x38d54cad3098abd7
sd x10, 32(x9)
li x10, 0xa8b3b8f6204404f8
sd x10, 40(x9)
li x10, 0xcd18468992b5f681
sd x10, 48(x9)
li x10, 0x1af3c702b8fd9ec8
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
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
c.li x18, 9
li x9, 2415919053
lb x20, 6(x9)
li x9, 2415919040
c.sd x15, 0(x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x18, x15, x13
fsgnjx.s f14, f14, f13
csrrs x14, fflags, x0
remw x14, x18, x17
fli.d f18, 0.625
csrrs x15, fflags, x0
fence.i
remuw x17, x13, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x13, 157
fmin.s f13, f18, f18
csrrs x14, fflags, x0
fmv.w.x f16, x20
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x16, f18, f14
csrrs x18, fflags, x0
fmul.s f15, f18, f16, rtz
csrrs x18, fflags, x0
fmv.w.x f14, x13
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x18
li x19, -6003641102629590659
csrrs x19, time, x19
slti x17, x19, -895
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.d f18, f19, f17, f14, rtz
csrrs x16, fflags, x0
fltq.s x16, f19, f17
csrrs x16, fflags, x0
fcvt.d.l f19, x13, rtz
csrrs x20, fflags, x0
fence.i
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 11(x11)
fminm.s f16, f15, f16
csrrs x20, fflags, x0
fcvt.s.d f19, f17, dyn
csrrs x20, fflags, x0
csrrsi x14, frm, 17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 12(x11)
csrrs x19, fflags, x0
fcvt.d.w f13, x14
csrrs x13, fflags, x0
fclass.s x18, f20
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrci x15, dpc, 9
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
divu x17, x16, x17
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x18
and x17, x15, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 12
mulh x19, x14, x18
fmax.s f17, f18, f17
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
fnmadd.s f17, f15, f15, f15, dyn
csrrs x16, fflags, x0
xor x18, x17, x18
fclass.s x15, f16
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 12
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x14
c.srli x13, 58
fnmsub.d f18, f16, f19, f15, rne
csrrs x19, fflags, x0
fence.i
divu x18, x13, x20
addw x14, x14, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 41
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x18, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x16, x14
csrrsi x16, time, 30
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1930930065 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2393599745 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x18, x17, x14
fsgnj.s f14, f17, f18
csrrs x16, fflags, x0
li x10, 2415919047
flw f16, 15(x10)
csrrs x20, fflags, x0
fleq.d x15, f13, f18
csrrs x14, fflags, x0
addi x19, x18, 1789
fence.i
fmv.d.x f16, x18
csrrs x18, fflags, x0
fround.d f14, f14, rmm
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slti x17, x16, 1992
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919050
c.lw x13, 12(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x15, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.lu f18, x18, rmm
csrrs x15, fflags, x0
remw x20, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 21
sltiu x20, x20, 1738
sltu x19, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup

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
