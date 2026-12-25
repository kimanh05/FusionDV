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
li x13, 0xaa44b5f95c5d77ff
li x14, 0x7768c6de80bcd065
li x15, 0xb7acc0f77325effc
li x16, 0x6b02e5e6f7b513b3
li x17, 0xd937e87efd2be091
li x18, 0x782914db29e86823
li x19, 0x2042057a446a60d
li x20, 0xefbc48c59c56f69a
li x8, 0x420d0e2eedc570de
fmv.d.x f13, x8
li x8, 0x786715191da2fb3
fmv.d.x f14, x8
li x8, 0x84be94a42e393d06
fmv.d.x f15, x8
li x8, 0xe85358b100e333cf
fmv.d.x f16, x8
li x8, 0xc23213672ea2ed21
fmv.d.x f17, x8
li x8, 0x3570743930bff56b
fmv.d.x f18, x8
li x8, 0xc4e91dd24403cb31
fmv.d.x f19, x8
li x8, 0x9219977206b6c43e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa66b820728421f53
sd x10, 0(x9)
li x10, 0x11cbed8973b4d8ba
sd x10, 8(x9)
li x10, 0x3e3e36857286364c
sd x10, 16(x9)
li x10, 0xd576fc7c0ff40a1c
sd x10, 24(x9)
li x10, 0x291e8f28272327ed
sd x10, 32(x9)
li x10, 0x501f18f905a188e3
sd x10, 40(x9)
li x10, 0xdd920e16576bcf8f
sd x10, 48(x9)
li x10, 0x44658ce5719a7713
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
fnmsub.d f18, f18, f18, f19, rtz
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x20
li x17, -8422165565522607049
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch1, x17
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x10)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 7(x11)
fence.i
li x15, 7080756429377327411
csrrw x20, mtval2, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
c.andi x14, -12
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addi x20, x17, -373
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x13, x14
fclass.d x14, f20
csrrs x14, fflags, x0
fence.i
fmaxm.s f15, f14, f14
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x14, x18, 88
fle.s x13, f18, f20
csrrs x17, fflags, x0
fadd.d f19, f19, f14, dyn
csrrs x13, fflags, x0
fcvt.s.w f18, x17, dyn
csrrs x19, fflags, x0
li x2, 2415919062
c.swsp x13, 4(sp)
fltq.s x18, f19, f17
csrrs x13, fflags, x0
fmaxm.d f15, f13, f14
csrrs x16, fflags, x0
c.or x13, x14
fence.i
fence.i
mulw x18, x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 756137334 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1052307035 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f18, x14, rup
csrrs x13, fflags, x0
divuw x17, x14, x17
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 12(x9)
csrrs x20, fflags, x0
c.mv x16, x16
mulhsu x18, x19, x14
c.mv x16, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x19, 29
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x15
remuw x17, x20, x18
fleq.s x19, f14, f20
csrrs x16, fflags, x0
fmin.d f14, f19, f19
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x16
c.sub x14, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x18, -1270
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x19, frm, 20
fcvt.s.wu f16, x18, dyn
csrrs x13, fflags, x0
fcvt.s.wu f14, x13, rdn
csrrs x13, fflags, x0
fence.i
fence.i
fmv.d.x f13, x18
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 26
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x14, x18, x16
csrrci x20, dpc, 30
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x18
fmv.d.x f19, x16
csrrs x13, fflags, x0
fmaxm.d f20, f13, f18
csrrs x19, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 11(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmadd.s f18, f13, f15, f17, rup
csrrs x17, fflags, x0
fence.i
fmv.w.x f20, x17
csrrs x19, fflags, x0
xor x14, x20, x18
divu x14, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x15, fflags, x0
fence r, r
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 5(x11)
csrrs x16, fflags, x0
fmaxm.d f15, f20, f20
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 31
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
slli x20, x18, 49
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 5(x10)
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x14, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
sra x14, x14, x17
fmv.x.w x13, f14
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x19, x19, 14
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 4(x10)
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x14
fcvt.d.wu f19, x16
csrrs x18, fflags, x0
fcvt.s.d f13, f16, rdn
csrrs x16, fflags, x0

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
