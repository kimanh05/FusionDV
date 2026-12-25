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
li x13, 0xf59b3b20ff1e4fbe
li x14, 0x357055b56eb3585
li x15, 0xc7b7ac8e54cc1b4a
li x16, 0x1ed07586d1940c11
li x17, 0xf472911369b67368
li x18, 0x863bdd2074e199e3
li x19, 0x4b62aa59d7bf4a0c
li x20, 0xe2ac22d653f1c619
li x8, 0xbddd1f19f3ce517b
fmv.d.x f13, x8
li x8, 0x4819f5d7025ea6a3
fmv.d.x f14, x8
li x8, 0xf643cb21f8f96f31
fmv.d.x f15, x8
li x8, 0x7d053c16ac2fdfa0
fmv.d.x f16, x8
li x8, 0x3ce2a23ec284a50d
fmv.d.x f17, x8
li x8, 0x6fa6f4dbb08baff0
fmv.d.x f18, x8
li x8, 0x20fa461828fc8e98
fmv.d.x f19, x8
li x8, 0xbdac2791bc00651d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x51e90834b6700fd7
sd x10, 0(x9)
li x10, 0xb14fd311499a0f56
sd x10, 8(x9)
li x10, 0xf6fa34cd3c7cdf8b
sd x10, 16(x9)
li x10, 0xa1db5d97a9018ade
sd x10, 24(x9)
li x10, 0xd293f90d51b61e48
sd x10, 32(x9)
li x10, 0x916e2b8c8751018e
sd x10, 40(x9)
li x10, 0x6c0d434067838d7e
sd x10, 48(x9)
li x10, 0x84ab51a09a2bcad
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f17, f17, rne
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
