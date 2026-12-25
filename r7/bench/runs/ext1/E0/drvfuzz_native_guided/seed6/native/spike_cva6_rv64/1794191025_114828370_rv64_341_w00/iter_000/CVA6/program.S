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
li x13, 0xd8a631482212de29
li x14, 0x1372303139c32bf3
li x15, 0x8268a903eda336ad
li x16, 0xe6d48054dc055dae
li x17, 0x69aa093165f65c2c
li x18, 0xdcd5116be1b9a897
li x19, 0xb30a1053af6353b9
li x20, 0x8983825220cc35a0
li x8, 0x4b57842765e49cab
fmv.d.x f13, x8
li x8, 0xafef68d5a8afe96a
fmv.d.x f14, x8
li x8, 0x365aa56ebc9d7846
fmv.d.x f15, x8
li x8, 0xf55995619bcf0aa3
fmv.d.x f16, x8
li x8, 0x25b719bdc20d434f
fmv.d.x f17, x8
li x8, 0xdbfe515a3b8ebadb
fmv.d.x f18, x8
li x8, 0x8f942b400dac6ebb
fmv.d.x f19, x8
li x8, 0xeb0bb22ae28f2580
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc63e7a9631e9f27a
sd x10, 0(x9)
li x10, 0xacb542a80037b88d
sd x10, 8(x9)
li x10, 0xbb639d32515eeaae
sd x10, 16(x9)
li x10, 0x38d6fef3469bc509
sd x10, 24(x9)
li x10, 0xe54c15f2ceb63f77
sd x10, 32(x9)
li x10, 0xb43541bd7ee5bad8
sd x10, 40(x9)
li x10, 0x2f7b3464c2c7f530
sd x10, 48(x9)
li x10, 0xea4f7f974edf913
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
fcvt.d.wu f19, x18
csrrs x15, fflags, x0
remu x14, x15, x14
c.and x13, x15
fmaxm.d f17, f18, f20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x20, 1144
slti x14, x15, 122
fcvt.d.l f16, x13, dyn
csrrs x19, fflags, x0
srli x17, x15, 10
fence.i
c.lui x17, 0x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x17, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
fnmadd.s f18, f16, f16, f18, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.add x13, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
fence.i
c.li x13, 17
div x19, x15, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x16, 0xffff9
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x13
fmv.d.x f17, x18
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, rmm
csrrs x18, fflags, x0
fround.s f18, f13, rup
csrrs x18, fflags, x0
fltq.s x15, f14, f13
csrrs x19, fflags, x0
fence.i
li x8, 2415919049
fsw f13, 7(x8)
csrrs x13, fflags, x0
li x9, 2415919070
fld f16, 15(x9)
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2017065035 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 21533827 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x16, f15
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x18, x16, x16
mul x15, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x18
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x18
fmadd.s f19, f20, f15, f15, dyn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fmv.x.d x18, f16
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x19, x14
fence.i
divw x20, x13, x16
mulh x20, x14, x14
sllw x16, x19, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x13, x17
srli x18, x13, 23
fcvt.s.lu f18, x15, dyn
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fmul.d f17, f19, f20, dyn
csrrs x19, fflags, x0
remu x16, x15, x20
fsqrt.s f17, f14, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f20, f18, f20, f17, dyn
csrrs x14, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x9)
fltq.s x18, f17, f18
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
div x18, x14, x15
fmaxm.d f20, f17, f17
csrrs x15, fflags, x0
fence.tso
fsgnjn.s f20, f18, f19
csrrs x16, fflags, x0
flt.s x14, f17, f18
csrrs x13, fflags, x0
li x9, 2415919045
sw x16, 12(x9)
fsub.d f18, f20, f16, rtz
csrrs x13, fflags, x0
c.or x14, x13
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 6(x11)
c.lui x17, 0xfffe4
c.lui x15, 0x8
slti x16, x13, 1579
addiw x16, x20, 537
c.add x20, x18
sra x19, x14, x20
lui x19, 1024000
srli x15, x14, 37
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x18, -951
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f17, f20, f18
csrrs x17, fflags, x0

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
