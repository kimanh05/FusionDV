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
li x13, 0x87e17a4128d74bee
li x14, 0x9fea33b9faeaa7f5
li x15, 0x720a21a6b638ef
li x16, 0x85410b4b4e20f97e
li x17, 0xa5c814425212bc40
li x18, 0x6ae48f54b7b01c43
li x19, 0x3369e94cf712c787
li x20, 0xbc8a8b7388522c5
li x8, 0xb461020437d68f7b
fmv.d.x f13, x8
li x8, 0xa3eded21f4b7803d
fmv.d.x f14, x8
li x8, 0x7f887e73b22381fc
fmv.d.x f15, x8
li x8, 0x8c2e4efb25e9c102
fmv.d.x f16, x8
li x8, 0x316c714ccbd3a5c7
fmv.d.x f17, x8
li x8, 0x5c08da1095734416
fmv.d.x f18, x8
li x8, 0xedc92cfdecdaa08a
fmv.d.x f19, x8
li x8, 0x778e64dcc55afda9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x11a913590e64bc71
sd x10, 0(x9)
li x10, 0xcc72aeed170534b7
sd x10, 8(x9)
li x10, 0x496e639b06ebadb7
sd x10, 16(x9)
li x10, 0x54f21307ce53b0a
sd x10, 24(x9)
li x10, 0x192c87c79f138a7a
sd x10, 32(x9)
li x10, 0xf7db3b102613594b
sd x10, 40(x9)
li x10, 0x7b031c97af1175c8
sd x10, 48(x9)
li x10, 0xf7e37b9355c15b3e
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
fcvt.d.l f17, x13, dyn
csrrs x16, fflags, x0
mul x14, x18, x19
c.and x15, x15
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x14
flt.d x18, f17, f15
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 9(x8)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 7(x8)
csrrs x16, fflags, x0
flt.s x20, f18, f17
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulw x14, x16, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x18
fnmsub.s f15, f20, f13, f15, rdn
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 9(x8)
csrrs x18, fflags, x0
fence.i
fsub.d f19, f13, f20, rdn
csrrs x13, fflags, x0
fmaxm.s f20, f20, f19
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fdiv.s f15, f13, f13, rtz
csrrs x15, fflags, x0
fltq.d x19, f17, f15
csrrs x19, fflags, x0
c.addi x14, -13
fmax.d f18, f17, f17
csrrs x19, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 11(x12)
fence.i
fmax.s f13, f18, f16
csrrs x19, fflags, x0
fcvtmod.w.d x18, f17, rtz
csrrs x17, fflags, x0
fmaxm.d f18, f18, f17
csrrs x17, fflags, x0
fcvt.d.s f18, f14
csrrs x15, fflags, x0
sllw x18, x13, x13
c.addi x13, -27
mul x18, x15, x19
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
fminm.d f14, f18, f19
csrrs x16, fflags, x0
c.or x15, x13
fcvtmod.w.d x13, f18, rtz
csrrs x19, fflags, x0
c.and x13, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
addi x17, x20, 118
fence.i
csrrsi x17, dpc, 15
fmv.x.w x14, f18
csrrs x20, fflags, x0
fence.i
fence.i
fle.s x15, f19, f18
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rmm
csrrs x14, fflags, x0
li x11, 2415919059
lw x14, 5(x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x16, x19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x18
c.addi16sp sp, 16
slliw x13, x19, 13
li x17, 0 # SDModel boundary_value: integer boundary operand
ori x14, x17, -821
srli x13, x17, 52
fle.s x19, f16, f20
csrrs x18, fflags, x0
c.nop
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
mulhsu x17, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
divw x19, x19, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
divuw x14, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x17, f16, f13
csrrs x17, fflags, x0
csrrsi x14, dscratch1, 11
sll x19, x19, x14
divw x14, x15, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x19
fmv.x.d x20, f16
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fclass.d x17, f15
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
or x17, x18, x17
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
and x20, x16, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x10)
li x10, 2415919070
lhu x15, 12(x10)
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 9(x12)
fsgnjx.s f19, f18, f18
csrrs x16, fflags, x0
fmin.s f18, f18, f17
csrrs x14, fflags, x0
fleq.s x15, f16, f19
csrrs x18, fflags, x0
li x10, 2415919060
fld f20, 0(x10)
csrrs x16, fflags, x0
fnmadd.s f16, f13, f14, f19, dyn
csrrs x15, fflags, x0
c.addw x13, x15
srai x19, x20, 47
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand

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
