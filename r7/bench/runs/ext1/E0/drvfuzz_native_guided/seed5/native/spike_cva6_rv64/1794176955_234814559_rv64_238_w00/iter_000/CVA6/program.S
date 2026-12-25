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
li x13, 0x715c668a3707376e
li x14, 0x61fd82e8346596e4
li x15, 0x69efe6dafbc57741
li x16, 0x77a62cfd824c67db
li x17, 0x5ca19a0e5c35e41d
li x18, 0xcef7a8fd0146a4ec
li x19, 0x2b05a80f4904834d
li x20, 0x5419e39cc557d71a
li x8, 0x77c39b47ab3922
fmv.d.x f13, x8
li x8, 0xcad16d7bf965ba49
fmv.d.x f14, x8
li x8, 0x89ce19196ec13b9f
fmv.d.x f15, x8
li x8, 0x2588a8b6c06d6b38
fmv.d.x f16, x8
li x8, 0x236fa9b4bd11a885
fmv.d.x f17, x8
li x8, 0xc55e81022e5cce35
fmv.d.x f18, x8
li x8, 0x899a8fe81dd674f4
fmv.d.x f19, x8
li x8, 0x34103f49ee4f20ba
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3c6fe9a3e85bb070
sd x10, 0(x9)
li x10, 0x601bf42bd83e59
sd x10, 8(x9)
li x10, 0x960d984380457c84
sd x10, 16(x9)
li x10, 0x584873a8804f537c
sd x10, 24(x9)
li x10, 0x520fe82ddc31ad92
sd x10, 32(x9)
li x10, 0x1a1ea098ca492fa5
sd x10, 40(x9)
li x10, 0xfe646cee5423dc91
sd x10, 48(x9)
li x10, 0x3498acea538f6f38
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
fdiv.s f18, f20, f13, rmm
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f17, f20, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 3
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrw x18, frm, x17
c.and x13, x14
or x17, x20, x19
divuw x18, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
fmv.x.d x15, f15
csrrs x14, fflags, x0
fence.i
fli.s f17, 0.875
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x18, x17
flt.s x19, f20, f20
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x19, -705
c.and x14, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x18
fence.i
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, 1378
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f14, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fleq.s x19, f15, f16
csrrs x15, fflags, x0
csrrsi x16, mcause, 14
mul x19, x18, x19
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 4(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x18, f14, rmm
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x15
fleq.d x14, f15, f13
csrrs x13, fflags, x0
fli.d f18, 1.0
csrrs x18, fflags, x0
divw x19, x13, x16
fleq.d x19, f19, f16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addiw x15, -31
fcvt.lu.s x13, f17, rdn
csrrs x14, fflags, x0
fence.i
sraw x13, x20, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f13, f18, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x20, x20, x13
fcvtmod.w.d x14, f17, rtz
csrrs x13, fflags, x0
fsqrt.d f20, f14, rup
csrrs x19, fflags, x0
li x14, 27
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, fflags, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 509968306 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 637286516 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f13, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f20, f19, f19, dyn
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x17, -518
fcvt.l.d x19, f18, rne
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x20, x16
c.addi x13, 12
rem x16, x17, x18
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 9(x9)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 16(x11)
csrrs x18, fflags, x0
li x9, 2415919043
fsw f17, 11(x9)
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x14, x15
fminm.s f15, f16, f16
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 0(x12)
csrrs x16, fflags, x0
fence.i
fnmadd.d f15, f20, f13, f17, rtz
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f16, f17, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x18, x16, x20
c.lui x19, 0x12
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x15, x16, x19
mulhsu x19, x17, x13
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 5(x9)
li x2, 2415919061
c.sdsp x18, 16(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x17
feq.s x19, f17, f17
csrrs x20, fflags, x0
c.lui x20, 0x16
remuw x16, x20, x18
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 14(x8)
li x2, 2415919046
c.sdsp x15, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rne
csrrs x15, fflags, x0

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
