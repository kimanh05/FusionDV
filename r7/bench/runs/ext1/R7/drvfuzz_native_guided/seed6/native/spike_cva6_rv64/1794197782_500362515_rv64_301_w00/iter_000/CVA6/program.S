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
li x13, 0xa74caeac0fe4e83f
li x14, 0xdf94b4bab7dfa78f
li x15, 0xf8a01f1876fec6b9
li x16, 0xc38e7adba96ad4
li x17, 0xcf8932f0d2d05080
li x18, 0xce16f1747f5b6bd2
li x19, 0x1af8e166d381c6bb
li x20, 0xa28af47c6657f37c
li x8, 0xb3bfebbda1d6b2e4
fmv.d.x f13, x8
li x8, 0x974cc6c5e00c058a
fmv.d.x f14, x8
li x8, 0x8d697f299e1be8ca
fmv.d.x f15, x8
li x8, 0x1835738a64de9608
fmv.d.x f16, x8
li x8, 0x53ce0cc7c7f1195e
fmv.d.x f17, x8
li x8, 0x8d29611ff000a0da
fmv.d.x f18, x8
li x8, 0xdb143ead89c36f45
fmv.d.x f19, x8
li x8, 0x4bdb440c7099b1ec
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd2f3236edbd25e44
sd x10, 0(x9)
li x10, 0x913e9b3f67bb87f5
sd x10, 8(x9)
li x10, 0xe9986da2f1edd5ba
sd x10, 16(x9)
li x10, 0xc0166129bdc7f2b
sd x10, 24(x9)
li x10, 0x8bdf8bb3e0be316c
sd x10, 32(x9)
li x10, 0x67f722d7f1e3d075
sd x10, 40(x9)
li x10, 0x5205ecf9236a1c06
sd x10, 48(x9)
li x10, 0x54da26363f894c6a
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
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x20, x14
fmaxm.d f19, f16, f14
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrwi x16, fflags, 24
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x19
fmaxm.d f18, f18, f14
csrrs x18, fflags, x0
c.or x13, x14
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 33
add x17, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fmv.x.w x14, f14
csrrs x15, fflags, x0
fround.s f16, f14, dyn
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 27
addi x20, x20, 1022
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 2(x10)
froundnx.d f16, f18, rtz
csrrs x17, fflags, x0
sllw x20, x17, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x18
fli.d f19, 0x1.0p-3
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rdn
csrrs x17, fflags, x0
mulhsu x19, x18, x19
fround.s f15, f19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f20, x17, rne
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919058
c.swsp x14, 0(sp)
c.srli x15, 36
fcvt.wu.s x18, f16, rtz
csrrs x18, fflags, x0
fence.i
c.nop
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x17, x20
c.slli x18, 18
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, rdn
csrrs x19, fflags, x0
div x19, x16, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x16, 2
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 12(x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x18, x17, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
mulhu x17, x20, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f15, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f20, f14, f18, f17, dyn
csrrs x18, fflags, x0
fround.s f17, f20, dyn
csrrs x13, fflags, x0
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f17, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x15, fflags, x0
fmaxm.d f15, f13, f13
csrrs x17, fflags, x0
mulhu x19, x16, x15
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x13, f18, f15
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 11(x12)
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x14
fnmadd.d f17, f19, f19, f16, rmm
csrrs x18, fflags, x0
fcvt.d.l f14, x17, rne
csrrs x13, fflags, x0
divw x16, x16, x13
divuw x15, x17, x13
add x16, x16, x17
li x13, 1391567972258152453
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch1, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 27
fli.d f13, 0x1.0p-4
csrrs x15, fflags, x0
li x11, 2415919058
flw f15, 16(x11)
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.s f17, f14, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x20
fleq.s x18, f15, f17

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
