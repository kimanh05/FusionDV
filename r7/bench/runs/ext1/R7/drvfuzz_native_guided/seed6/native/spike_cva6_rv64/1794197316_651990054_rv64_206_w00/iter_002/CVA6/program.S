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
li x13, 0x30c91643b6567170
li x14, 0xf61fe54c734cfff4
li x15, 0x911578fe8aca0c4a
li x16, 0x12abcb943914c81f
li x17, 0xd72c76c193336f16
li x18, 0x356a6edf9c2b4c49
li x19, 0xf1bd2fd96c9fe8fe
li x20, 0x5d5055e6a8972392
li x8, 0x60429cec54907618
fmv.d.x f13, x8
li x8, 0xbe210a6934c09c87
fmv.d.x f14, x8
li x8, 0xaa74a3ed0d83dc85
fmv.d.x f15, x8
li x8, 0xbbb457ac1b6731cf
fmv.d.x f16, x8
li x8, 0x1e24a1e063d0fdc5
fmv.d.x f17, x8
li x8, 0xc7ce8cb00e686378
fmv.d.x f18, x8
li x8, 0xc560f372edec3075
fmv.d.x f19, x8
li x8, 0x8f61b0487a80d4dc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1722591a0b5ce18
sd x10, 0(x9)
li x10, 0xa69f588cac9b059a
sd x10, 8(x9)
li x10, 0x66f7fd4e4fcf2c56
sd x10, 16(x9)
li x10, 0xc4df3f8048110dfe
sd x10, 24(x9)
li x10, 0xbf5a7f00c0be81e4
sd x10, 32(x9)
li x10, 0xe4a5682f4b5339f2
sd x10, 40(x9)
li x10, 0xa4d4312db5a4c84b
sd x10, 48(x9)
li x10, 0x328ecfd857d4e5d2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
divu x15, x13, x18
fsqrt.s f16, f13, dyn
csrrs x18, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x16, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, 13
li x11, 2415919056
lb x14, 6(x11)
feq.s x14, f18, f18
csrrs x15, fflags, x0
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand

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
