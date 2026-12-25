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
li x13, 0x9735dc026ca48050
li x14, 0xe3e3c78da05e1c55
li x15, 0x8145397aac93332a
li x16, 0x820f19cb4c0ff821
li x17, 0xf61c78a69fa91281
li x18, 0xd33e8923369c33f5
li x19, 0x55c2c6db8adc0dd0
li x20, 0x3222a646a8f3a547
li x8, 0x5a1108e6fa42d940
fmv.d.x f13, x8
li x8, 0xceac84dae761dc89
fmv.d.x f14, x8
li x8, 0x11bcb45b12cd99bf
fmv.d.x f15, x8
li x8, 0xb470f471854e02f1
fmv.d.x f16, x8
li x8, 0x6ef862f8f80a997c
fmv.d.x f17, x8
li x8, 0x4df9537af7485d9d
fmv.d.x f18, x8
li x8, 0x5c94900d1ca6a0c1
fmv.d.x f19, x8
li x8, 0x2ff8d91ecdd9a4a8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7968a774754b7d61
sd x10, 0(x9)
li x10, 0xc40594972bee175b
sd x10, 8(x9)
li x10, 0xddebe1ee95f955cb
sd x10, 16(x9)
li x10, 0xf774ba15a76e19db
sd x10, 24(x9)
li x10, 0x6cb2b3e2c2a2e5e3
sd x10, 32(x9)
li x10, 0x6100edc2ea9bc47e
sd x10, 40(x9)
li x10, 0x3fdf638c76848bc6
sd x10, 48(x9)
li x10, 0x282a6cf17f9cbc75
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f15, f16, rmm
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
