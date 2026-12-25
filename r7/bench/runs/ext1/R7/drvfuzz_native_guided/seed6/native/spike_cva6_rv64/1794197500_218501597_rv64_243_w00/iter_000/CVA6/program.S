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
li x13, 0xf1fcc9c23d0a0fdd
li x14, 0x10fe467413e969d
li x15, 0x5dc2d1658b931b7b
li x16, 0x6c7a2783e4c998f6
li x17, 0x9040433e46c5085e
li x18, 0xd6230857f29856f3
li x19, 0xb97bc15d08d1b689
li x20, 0xb9d801043fa3e7b9
li x8, 0xb5b294e534e67d97
fmv.d.x f13, x8
li x8, 0x4252b75c7b7143a4
fmv.d.x f14, x8
li x8, 0x90cc8e9aa8357a15
fmv.d.x f15, x8
li x8, 0x7f414fdab8335c2d
fmv.d.x f16, x8
li x8, 0xee95794bf0a324e5
fmv.d.x f17, x8
li x8, 0x6f004d744bc33523
fmv.d.x f18, x8
li x8, 0x4289088a34978f04
fmv.d.x f19, x8
li x8, 0x96188b754bd08d2e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x68bd36d68ad86105
sd x10, 0(x9)
li x10, 0x26392c1f0bce5e97
sd x10, 8(x9)
li x10, 0x86224b0f49fa7d52
sd x10, 16(x9)
li x10, 0x44c2df3fb3f5e526
sd x10, 24(x9)
li x10, 0x8ba381776cb13b19
sd x10, 32(x9)
li x10, 0xbde2bd2944fae49f
sd x10, 40(x9)
li x10, 0x330305337e8d42f5
sd x10, 48(x9)
li x10, 0x744ac3a3e9811c04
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
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 1(x11)
fmax.d f17, f14, f14
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x20, x20
fcvt.d.s f13, f15
csrrs x15, fflags, x0
fcvt.lu.d x18, f19, rmm
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x20
fcvt.lu.s x20, f14, rup
csrrs x16, fflags, x0
li x19, 84
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, fcsr, x19
fminm.s f14, f15, f20
csrrs x16, fflags, x0
fence.i
flt.s x15, f14, f20
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x13
fleq.d x13, f20, f13
csrrs x19, fflags, x0
fence.i
sraw x14, x13, x17
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x13, 552
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, -7
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 14(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x19, x18
slliw x16, x14, 23
li x10, 2415919033
c.lw x13, 8(x10)
slliw x16, x16, 24
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.lu.d x18, f20, rmm
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 12(x11)
fence.i
c.addi x20, -13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x13, x16
li x10, 2415919049
lb x18, 5(x10)
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x13, x15
fsqrt.s f19, f16, rne
csrrs x19, fflags, x0
c.andi x13, 9
fcvt.w.d x17, f18, dyn
csrrs x20, fflags, x0
feq.s x14, f14, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f19, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x20, 16
remu x14, x13, x18
fsgnj.s f19, f15, f18
csrrs x17, fflags, x0
li x11, 2415919040
lwu x17, 5(x11)
c.ebreak
fli.s f13, 0x1.0p-15
csrrs x14, fflags, x0
feq.d x20, f13, f14
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 9(x10)
li x8, 2415919045
lh x14, 6(x8)
fdiv.s f17, f14, f17, dyn
csrrs x17, fflags, x0
fence.i
sub x17, x15, x17
li x11, 2415919033
fsd f17, 11(x11)
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x20, x13, x13
li x2, 2415919055
c.ldsp x17, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f16, f14, f19
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x17, -895
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f19, f19, f19, f20, dyn
csrrs x14, fflags, x0
fence.i
froundnx.d f16, f18, dyn
csrrs x20, fflags, x0
div x15, x13, x18
fence.i
li x8, 2415919048
lwu x13, 0(x8)
fsgnjn.s f20, f16, f13
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x13, rtz
csrrs x20, fflags, x0
fsqrt.s f16, f13, rtz
csrrs x15, fflags, x0
c.or x14, x14
fsgnj.d f16, f15, f15
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x20, x16
fminm.d f17, f17, f17
csrrs x18, fflags, x0
mulh x20, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x12, 2415919066
sd x17, 12(x12)
fdiv.d f20, f18, f14, rdn
csrrs x14, fflags, x0
fence.i
c.andi x14, 2
li x20, 6575458388797965661
csrrw x17, cycle, x20
fmv.x.d x13, f19
csrrs x18, fflags, x0
csrrsi x16, instret, 27
fmul.s f14, f20, f16, rup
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
