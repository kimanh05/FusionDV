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
li x13, 0x9c5f2cb7e50aefd0
li x14, 0x4157accbbcb5c119
li x15, 0x6a3a29df8b227a0a
li x16, 0xb9bc7729e3e72bcc
li x17, 0x14b770d56955bd
li x18, 0x661bd39c7509a026
li x19, 0xe3dbdc8615ba5fa5
li x20, 0x65665bff16c6230e
li x8, 0x49343d9cc5908026
fmv.d.x f13, x8
li x8, 0xf540fc2b33ba1e3a
fmv.d.x f14, x8
li x8, 0xd753012fcc90275a
fmv.d.x f15, x8
li x8, 0x4e3492bbb433b587
fmv.d.x f16, x8
li x8, 0x922647aabb363a6a
fmv.d.x f17, x8
li x8, 0x196c31676b911a3e
fmv.d.x f18, x8
li x8, 0x67fe3d1d2c84e9a0
fmv.d.x f19, x8
li x8, 0x103fe898f85ae457
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa77362cac8ce5413
sd x10, 0(x9)
li x10, 0x73c1e2dea3b27d8b
sd x10, 8(x9)
li x10, 0xffdc77b2fbfb91de
sd x10, 16(x9)
li x10, 0xa17810e8333d4288
sd x10, 24(x9)
li x10, 0x8e49525b55ff3b58
sd x10, 32(x9)
li x10, 0x88b9935fa5ca22aa
sd x10, 40(x9)
li x10, 0xa5b4d921935aae4c
sd x10, 48(x9)
li x10, 0x89ff290e4266173a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
c.ebreak
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
divu x18, x20, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x18
c.ebreak
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 5(x8)
csrrs x13, fflags, x0
csrrsi x15, mtval2, 25
li x9, 2415919065
lh x19, 15(x9)
c.nop
remuw x16, x20, x18
feq.s x15, f15, f13
csrrs x20, fflags, x0
fsub.s f18, f20, f17, dyn
csrrs x18, fflags, x0
li x9, 2415919064
c.lw x14, 12(x9)
fence.i
fmv.x.d x13, f13
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 11(x8)
divw x14, x19, x15
c.ebreak
addw x15, x19, x17
fnmsub.d f13, f14, f18, f16, rdn
csrrs x17, fflags, x0
c.addiw x19, -19
fcvt.s.wu f15, x17, rmm
csrrs x20, fflags, x0
fcvt.s.l f16, x17, rne
csrrs x20, fflags, x0
addiw x20, x15, -992
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x13, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 16(sp)
sraiw x14, x15, 4
fleq.s x13, f19, f17
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f17, f15, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
mul x16, x17, x14
fltq.s x18, f14, f16
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x18, x16, x19
fmax.d f13, f18, f18
csrrs x14, fflags, x0
fltq.d x15, f20, f14
csrrs x15, fflags, x0
fmaxm.d f14, f17, f17
csrrs x17, fflags, x0
c.addi x16, -19
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x16, x20
fli.d f17, 1.0
csrrs x18, fflags, x0
fleq.s x20, f20, f16
csrrs x16, fflags, x0
mul x16, x15, x19
fence.i
fmaxm.s f15, f14, f20
csrrs x19, fflags, x0
rem x18, x20, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x19, x13, -940
fsgnjx.d f13, f15, f16
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f20, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x20, 20
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x10)
fcvt.l.d x17, f16, dyn
csrrs x14, fflags, x0
li x10, 2415919057
lh x14, 9(x10)
csrrsi x15, mscratch, 26
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x11)
divu x20, x19, x17
li x12, 2415919035
fsd f15, 10(x12)
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f13, f14, f20
csrrs x18, fflags, x0
mulw x13, x15, x13
fleq.s x15, f13, f13
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 15(x10)
fence.i
sra x16, x20, x20
divuw x15, x20, x13
fcvt.l.s x17, f18, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, rtz
csrrs x19, fflags, x0
fence.i
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x14, x13, x14
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x14
fence.i
fcvt.d.lu f18, x14, rdn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f15, f16, f18
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x15, x17
li x17, 2
csrrc x19, frm, x17
fmv.x.d x20, f15
csrrs x19, fflags, x0
fcvtmod.w.d x17, f16, rtz
csrrs x15, fflags, x0
lui x13, 786432
li x8, 2415919052
c.sw x14, 4(x8)
fleq.s x17, f15, f20
csrrs x15, fflags, x0
c.addi16sp sp, 16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f20, rmm # Post data-sensitive cleanup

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
