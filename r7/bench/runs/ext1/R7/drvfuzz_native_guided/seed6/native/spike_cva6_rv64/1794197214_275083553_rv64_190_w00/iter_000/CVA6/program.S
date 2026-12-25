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
li x13, 0xd511f854fcfac39c
li x14, 0xa77582a0a702e180
li x15, 0xbcd7e6b50715cc6c
li x16, 0x849fc6068d03d2b5
li x17, 0x7dada10294306564
li x18, 0xa4b09d91e49dd9b3
li x19, 0x6d61c717dd49f134
li x20, 0x997e52e72a936e9e
li x8, 0x727b8839d4270449
fmv.d.x f13, x8
li x8, 0xf5da69b569cf4740
fmv.d.x f14, x8
li x8, 0xa5531ba769c1ee3b
fmv.d.x f15, x8
li x8, 0xe0471a1e91e2c4ae
fmv.d.x f16, x8
li x8, 0xcf98899b562be82c
fmv.d.x f17, x8
li x8, 0x548e92e2baebf55d
fmv.d.x f18, x8
li x8, 0xcb383c91bd96a18e
fmv.d.x f19, x8
li x8, 0x8d86f261fd1963a7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb2399aaa4f8c3597
sd x10, 0(x9)
li x10, 0x3f8a18f2b82cb654
sd x10, 8(x9)
li x10, 0x4c7b73c1e001207b
sd x10, 16(x9)
li x10, 0xcc2d58f8abac9f2f
sd x10, 24(x9)
li x10, 0xc206676d777e511a
sd x10, 32(x9)
li x10, 0xe1b60afac20311ee
sd x10, 40(x9)
li x10, 0x2cc5e6c37271b9f5
sd x10, 48(x9)
li x10, 0xe5f3cda6941e9b18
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
ori x19, x17, 1517
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x16, x17
mul x19, x16, x20
flt.d x20, f15, f17
csrrs x20, fflags, x0
ori x18, x15, -1526
c.nop
feq.d x14, f17, f15
csrrs x16, fflags, x0
fdiv.s f13, f16, f18, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x17, f14, f14
csrrs x14, fflags, x0
xor x14, x13, x15
fence.i
sltiu x17, x13, -942
csrrwi x18, fcsr, 3
mulhsu x17, x15, x14
remu x19, x13, x16
fli.d f18, 0x1.0p-3
csrrs x20, fflags, x0
li x19, -6466741524313669553
csrrs x13, mtval2, x19
fmin.s f13, f17, f16
csrrs x19, fflags, x0
li x2, 2415919042
c.lwsp x15, 0(sp)
fsgnjn.s f14, f13, f13
csrrs x16, fflags, x0
c.mv x18, x18
fence.i
fcvt.d.lu f19, x16, rne
csrrs x17, fflags, x0
li x17, 37
csrrc x15, fcsr, x17
fmv.d.x f14, x16
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1596165379 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2270398196 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x13, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x13, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
fltq.s x13, f13, f18
csrrs x15, fflags, x0
fcvt.l.d x13, f19, rup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sub x20, x14, x17
fence.i
c.subw x13, x15
fmaxm.s f15, f15, f20
csrrs x14, fflags, x0
c.srli x13, 15
c.sub x15, x14
fmv.d.x f18, x18
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x19, f18, rmm
csrrs x16, fflags, x0
fence.i
mulw x19, x16, x17
fnmadd.d f19, f13, f15, f13, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f15, f16, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919055
flw f20, 4(x10)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x15, x15
slti x18, x20, 981
fminm.d f14, f20, f20
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x20
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x18, x15
fmaxm.s f14, f16, f15
csrrs x14, fflags, x0
fence.i
addi x14, x14, 1118
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f20, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x17
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fleq.s x17, f14, f15
csrrs x17, fflags, x0
mul x17, x18, x13
fsgnjn.d f19, f16, f13
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srli x20, x13, 2
fence.i
remuw x16, x13, x19
fminm.s f17, f14, f19
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, rne
csrrs x13, fflags, x0
c.lui x16, 0xfffe8
srai x13, x19, 46
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x15
c.srai x15, 10
fleq.s x19, f15, f17
csrrs x20, fflags, x0
mul x13, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f19, x17, dyn
csrrs x17, fflags, x0
li x8, 2415919034
flw f15, 7(x8)
csrrs x13, fflags, x0
fcvt.lu.s x13, f19, dyn
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x16, x19
froundnx.d f19, f14, dyn
csrrs x16, fflags, x0
c.addi16sp sp, 16
c.lui x13, 0x1
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 952641001 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1881968467 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x19, x20, 19
mulhu x15, x17, x13
csrrwi x19, dscratch1, 2
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access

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
