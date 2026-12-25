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
li x13, 0x6b0b793eba09a24a
li x14, 0x6de2320962455021
li x15, 0xd3ea53c49d10c67c
li x16, 0xe8a2953e2d3b1ed8
li x17, 0x7902e72a0c4fe5fb
li x18, 0x7d1da0dabb6e31f1
li x19, 0x20ff0ee25f50478f
li x20, 0x5579423ca0bc453c
li x8, 0xe57b4a97c6363b1e
fmv.d.x f13, x8
li x8, 0x9d056d18f424d3d6
fmv.d.x f14, x8
li x8, 0xc242b629643c19f5
fmv.d.x f15, x8
li x8, 0x8ce64e57d591bd24
fmv.d.x f16, x8
li x8, 0x4aae5da0b825d56e
fmv.d.x f17, x8
li x8, 0x809c490099a140e6
fmv.d.x f18, x8
li x8, 0x72ac88ca1d17264a
fmv.d.x f19, x8
li x8, 0x29be0ba1c0adf8ab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x895e7da4bdb76e9d
sd x10, 0(x9)
li x10, 0xb3c69a759eb0e40b
sd x10, 8(x9)
li x10, 0xfe47b12ae0efb1a4
sd x10, 16(x9)
li x10, 0xdd5a9e5042963393
sd x10, 24(x9)
li x10, 0xf60e982f1eb7afc1
sd x10, 32(x9)
li x10, 0x3e863c95ccffcc8c
sd x10, 40(x9)
li x10, 0xf250c405eb87cd92
sd x10, 48(x9)
li x10, 0xed3429f1721bd824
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
sraw x16, x20, x18
srai x14, x19, 50
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x15, 47
rem x20, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2801572301 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1686802181 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f14, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fsqrt.d f16, f20, rdn
csrrs x17, fflags, x0
c.addiw x19, -28
fmaxm.d f16, f13, f17
csrrs x13, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fdiv.s f16, f20, f13, rne
csrrs x14, fflags, x0
slti x14, x14, -1612
li x11, 2415919062
fld f14, 8(x11)
csrrs x13, fflags, x0
fnmadd.s f14, f19, f16, f13, rup
csrrs x16, fflags, x0
remu x16, x16, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x18, x13, 1452
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x13, rmm
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
li x9, 2415919071
flw f13, 5(x9)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 9(x12)
remu x16, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.lu f16, x14, rmm
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, rne
csrrs x13, fflags, x0
li x15, -9223372036854775792
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x20, mcause, x15
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x13, 20
divu x18, x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, -13
fnmadd.s f13, f15, f14, f18, rtz
csrrs x13, fflags, x0
li x9, 2415919042
sw x14, 8(x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x18, x17, 331
fence.i
fcvt.wu.s x17, f18, rmm
csrrs x20, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 1(x11)
csrrs x20, fflags, x0
fcvtmod.w.d x20, f20, rtz
csrrs x18, fflags, x0
fnmsub.d f16, f17, f20, f15, dyn
csrrs x20, fflags, x0
li x11, 2415919054
fsw f14, 5(x11)
csrrs x15, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
fmadd.d f16, f19, f13, f14, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x13, x14
c.addiw x16, 13
csrrci x18, fflags, 13
c.srli x14, 61
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2415919061
lb x15, 11(x8)
fmin.d f13, f20, f16
csrrs x17, fflags, x0
c.lui x17, 0xffff0
csrrci x20, mscratch, 31
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 2(x8)
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 14(x12)
fence.i
fence.i
divw x14, x16, x13
fminm.d f17, f14, f20
csrrs x19, fflags, x0
feq.s x17, f20, f14
csrrs x18, fflags, x0
lui x19, 438272
fmadd.s f16, f14, f14, f19, rup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x15, x16, -328
mulhsu x19, x14, x16
fmv.x.d x18, f19
csrrs x15, fflags, x0
fminm.d f16, f15, f19
csrrs x16, fflags, x0
sltu x18, x13, x15
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, dyn
csrrs x20, fflags, x0
remuw x15, x16, x18
srai x19, x18, 34
fleq.s x15, f17, f18
csrrs x13, fflags, x0
fclass.d x20, f20
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x18, x18
c.li x17, -8
mulw x16, x20, x15
fdiv.d f20, f13, f15, dyn
csrrs x20, fflags, x0
div x17, x19, x13
fence.i
fence.i
fadd.d f14, f18, f18, rtz
csrrs x13, fflags, x0
fence.i
c.li x13, -23
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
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
