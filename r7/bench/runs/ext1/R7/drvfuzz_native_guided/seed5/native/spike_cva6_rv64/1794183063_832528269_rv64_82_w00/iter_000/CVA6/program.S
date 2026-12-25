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
li x13, 0x88d763c0a84d5f86
li x14, 0xd6204f404a337c5b
li x15, 0xddeca7d91e5f425a
li x16, 0x3e6eee02aa5a48e1
li x17, 0x1173164c57a00a7c
li x18, 0xb359728e11ce6829
li x19, 0x2354c5eb94cc744
li x20, 0xb27fa4ff778b644d
li x8, 0xc55e9a183ec3da9a
fmv.d.x f13, x8
li x8, 0xa75b62ff9adf636b
fmv.d.x f14, x8
li x8, 0x1ec6d5769e1bacfb
fmv.d.x f15, x8
li x8, 0x195ddc11025d6f
fmv.d.x f16, x8
li x8, 0xdb41047f7016f61
fmv.d.x f17, x8
li x8, 0xda0fe0ebe3abfe33
fmv.d.x f18, x8
li x8, 0x8cc6f38b87b37b0a
fmv.d.x f19, x8
li x8, 0x657ad3128bbf2b83
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9d77162bf4a3f45f
sd x10, 0(x9)
li x10, 0x3230464952cd6ef6
sd x10, 8(x9)
li x10, 0x1355464bebf3c359
sd x10, 16(x9)
li x10, 0x29f21e591d7f8b80
sd x10, 24(x9)
li x10, 0x3deceb043900c31f
sd x10, 32(x9)
li x10, 0x48ed91b1d3acedf1
sd x10, 40(x9)
li x10, 0xd91266b0c82a32b5
sd x10, 48(x9)
li x10, 0x5c7f71cecdb34bd6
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
fleq.d x19, f14, f20
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x13, -1233
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x13, x15, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fcvt.wu.d x18, f17, dyn
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x17, x16, x14
fence.i
lui x14, 614400
slliw x17, x13, 12
sllw x14, x16, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, dyn
csrrs x18, fflags, x0
fdiv.d f15, f17, f20, rup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4151894544 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x15, f14, f19
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x14, x15, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4467380774617837206 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8431769175033473068 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f14, f16, f19, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x20
mul x18, x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fence.i
c.xor x15, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x16, x13
li x2, 2415919069
c.lwsp x19, 8(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x13
c.addiw x17, -15
fdiv.s f15, f19, f17, dyn
csrrs x20, fflags, x0
froundnx.s f19, f15, rne
csrrs x17, fflags, x0
fli.s f18, 0x1.0p-16
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x20, x17, x20
fcvt.s.d f13, f15, dyn
csrrs x20, fflags, x0
fmin.d f19, f17, f18
csrrs x15, fflags, x0
fcvt.wu.d x15, f14, dyn
csrrs x20, fflags, x0
fence.i
fli.s f17, 1.75
csrrs x13, fflags, x0
slti x17, x15, 705
fcvt.d.wu f13, x19
csrrs x20, fflags, x0
csrrsi x19, dscratch1, 10
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x13
fclass.s x14, f16
csrrs x20, fflags, x0
fence.i
fle.s x20, f17, f15
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x16
fleq.d x14, f15, f14
csrrs x18, fflags, x0
fence.i
sraw x14, x15, x19
c.addi x17, -7
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x20
fli.s f19, 0.4375
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remu x14, x17, x17
c.srai x13, 23
fnmadd.s f17, f13, f15, f15, rne
csrrs x19, fflags, x0
fmaxm.s f17, f20, f16
csrrs x19, fflags, x0
fence.i
li x2, 2415919032
c.ldsp x20, 0(sp)
c.or x13, x13
fminm.s f17, f13, f18
csrrs x19, fflags, x0
xor x18, x19, x19
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f14, f13, f14, f14, rmm
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 9(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 49
fmv.w.x f16, x20
csrrs x14, fflags, x0
fminm.d f19, f18, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.d x16, f20, dyn
csrrs x15, fflags, x0
fence.i
li x10, 2415919035
sw x16, 4(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup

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
