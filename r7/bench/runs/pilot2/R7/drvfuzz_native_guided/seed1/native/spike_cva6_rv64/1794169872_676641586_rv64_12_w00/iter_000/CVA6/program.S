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
li x13, 0xc9ca72b6993b375f
li x14, 0xdab165b18a60c0fb
li x15, 0x54c5f08f09e504c3
li x16, 0xe8400e3f0995b43
li x17, 0x4f0ae29f5b8b246b
li x18, 0xe2608d519d7dc259
li x19, 0xb3680ef05f90f452
li x20, 0x33b4877215e07ebd
li x8, 0x5578a6f74a58b0b1
fmv.d.x f13, x8
li x8, 0xfc9ffaacb5e71e51
fmv.d.x f14, x8
li x8, 0xae803bf3e25e97d8
fmv.d.x f15, x8
li x8, 0xbffc629c6326e4b9
fmv.d.x f16, x8
li x8, 0x536fabc4b7ac833
fmv.d.x f17, x8
li x8, 0x169bdde510cf9802
fmv.d.x f18, x8
li x8, 0xcb7cd230f07c2a0e
fmv.d.x f19, x8
li x8, 0xdfd9d0c1e061b0b4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc5289d9c14935137
sd x10, 0(x9)
li x10, 0xcb804760c566bb87
sd x10, 8(x9)
li x10, 0xdf3d5e3496c0fce5
sd x10, 16(x9)
li x10, 0xf74be6dae37016a7
sd x10, 24(x9)
li x10, 0x8ba3debe6e61c30b
sd x10, 32(x9)
li x10, 0x5ef1260f4e606a26
sd x10, 40(x9)
li x10, 0x6aa6c318687620e2
sd x10, 48(x9)
li x10, 0x25853f26e56eeef3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x17, x14
feq.s x18, f14, f14
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x20, x18
fmsub.d f13, f13, f13, f18, rup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f14, f17, f17
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x17, x14
fsgnj.s f20, f20, f17
csrrs x16, fflags, x0
remu x14, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 1(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsqrt.d f15, f13, dyn
csrrs x16, fflags, x0
fence.i
fmv.d.x f13, x18
csrrs x19, fflags, x0
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x18, 658
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x20, x20
fsgnjn.s f17, f13, f13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919050
lh x18, 7(x11)
fsub.s f16, f18, f16, rup
csrrs x14, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 18
remw x14, x20, x16
lui x15, 724992
sltu x16, x16, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 6
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, 706
fsgnjn.s f19, f15, f19
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 0(x10)
csrrs x15, fflags, x0
c.addw x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f13, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f17, x15, dyn
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 8
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x15, x19, x17
fle.d x13, f17, f14
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, dyn
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 8(x12)
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f13, f17, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
sra x16, x13, x17
fence.i
fence.i
fcvtmod.w.d x18, f20, rtz
csrrs x15, fflags, x0
li x8, 2415919044
c.ld x14, 0(x8)
flt.d x15, f20, f16
csrrs x13, fflags, x0
fcvtmod.w.d x17, f19, rtz
csrrs x14, fflags, x0
li x9, 2415919048
lwu x17, 3(x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
fmv.w.x f13, x14
csrrs x14, fflags, x0
fle.s x13, f13, f17
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x18, fflags, x0
fmaxm.d f15, f15, f17
csrrs x13, fflags, x0
fence ir, io
fnmsub.s f20, f17, f20, f20, rtz
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x13, rne
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 19
fence.i
li x12, 2415919052
c.sw x15, 8(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x17, x15, 28
remuw x15, x15, x20
li x14, -511726377576762903
csrrw x13, instret, x14
fcvt.d.wu f15, x16
csrrs x13, fflags, x0
div x16, x16, x20
fence.i
li x17, 98
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x16, fcsr, x17
li x12, 2415919053
sw x20, 6(x12)
fence.i
fence.i
slti x15, x16, 1285
fence.i
feq.d x16, f14, f16
csrrs x19, fflags, x0
fnmadd.s f13, f19, f14, f16, dyn
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 2415919034
sw x20, 9(x8)
divw x15, x20, x20
fnmadd.d f13, f18, f18, f20, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1032125551 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3420793972 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x15, 13
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 5(x9)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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
