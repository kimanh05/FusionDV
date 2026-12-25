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
li x13, 0xf287f4262a88c965
li x14, 0xb05095ba34cb8f3c
li x15, 0xcd0eb8e306bc1fb9
li x16, 0xc311f0b06f69ed22
li x17, 0xf1a7875378dd36a3
li x18, 0x8529396d3ab6883c
li x19, 0x12f42485a8ad7c96
li x20, 0x5a356878e8a0e5a2
li x8, 0x4ddcd7a0bf2c0095
fmv.d.x f13, x8
li x8, 0xe6f483129b372012
fmv.d.x f14, x8
li x8, 0x3ec707bc5c1b0b20
fmv.d.x f15, x8
li x8, 0xb66d1d974a9a78cc
fmv.d.x f16, x8
li x8, 0x80a7a1af86100c63
fmv.d.x f17, x8
li x8, 0x60f4d06d5e310054
fmv.d.x f18, x8
li x8, 0xd2707d026562aa61
fmv.d.x f19, x8
li x8, 0x855609944b088222
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9bcdd307cdba4067
sd x10, 0(x9)
li x10, 0x5881c4ba4689f3e
sd x10, 8(x9)
li x10, 0x9fa0228a41529448
sd x10, 16(x9)
li x10, 0x6d3f4a589d38322a
sd x10, 24(x9)
li x10, 0xaded172a8cff1c9e
sd x10, 32(x9)
li x10, 0x8e434330ac13604f
sd x10, 40(x9)
li x10, 0x13e98442cbe8f637
sd x10, 48(x9)
li x10, 0x8f1b7e8c78522dad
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
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, rup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x14, fflags, x0
fsub.d f17, f20, f18, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x19, x16, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x14, x15
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
lui x13, 913408
sltiu x20, x20, 1281
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x18
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -17
csrrs x16, fflags, x0
c.xor x15, x15
fdiv.s f19, f20, f16, dyn
csrrs x18, fflags, x0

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
