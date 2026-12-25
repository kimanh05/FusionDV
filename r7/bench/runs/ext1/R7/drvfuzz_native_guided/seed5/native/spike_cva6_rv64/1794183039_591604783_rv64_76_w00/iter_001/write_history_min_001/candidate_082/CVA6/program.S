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
li x13, 0x53a636f26e9bd9e8
li x14, 0xa74532e0ca6d4a1
li x15, 0x30c84b53cd50f704
li x16, 0xbd9a5d2bc60fe33e
li x17, 0xb51061b9106f4927
li x18, 0x3de1fedfaf68a8ca
li x19, 0x9cbbec64a1320dc1
li x20, 0xae3ebcff36d53c8e
li x8, 0x83dae1942291d369
fmv.d.x f13, x8
li x8, 0x10af2afcbe8ee1fe
fmv.d.x f14, x8
li x8, 0x4079c36f50cc5ffe
fmv.d.x f15, x8
li x8, 0xa77f381123a5edb2
fmv.d.x f16, x8
li x8, 0xba99d262c2828a8d
fmv.d.x f17, x8
li x8, 0xfb3a1d1da803ff6
fmv.d.x f18, x8
li x8, 0x69aaaa03686db2b3
fmv.d.x f19, x8
li x8, 0x981eb77635b74393
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbfe08b38f996318d
sd x10, 0(x9)
li x10, 0x2396b263bb5e4405
sd x10, 8(x9)
li x10, 0x8c09595d426d94b9
sd x10, 16(x9)
li x10, 0x614e027cc0411615
sd x10, 24(x9)
li x10, 0xf6e967230517169f
sd x10, 32(x9)
li x10, 0x5f8c3d65968ba54c
sd x10, 40(x9)
li x10, 0x86208a9a2fab2798
sd x10, 48(x9)
li x10, 0x9f0ef4870c405650
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x19
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x13
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 16(x11)
fence.i
fence.i
fsgnjx.s f14, f14, f17
csrrs x20, fflags, x0
fsqrt.s f16, f15, dyn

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
