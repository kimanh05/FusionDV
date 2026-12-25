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
li x13, 0x50bfb30db3baf05e
li x14, 0xa5c834a75f450b59
li x15, 0x1f90abbc40211fa
li x16, 0xcbdb5e5e810fd1f9
li x17, 0x2c71d64ad3944f2e
li x18, 0x6dd21178e7e30aac
li x19, 0x73b5802955131fe8
li x20, 0x91433e347698c0b7
li x8, 0xcb4351062a0a074c
fmv.d.x f13, x8
li x8, 0x8fed65bd1527de25
fmv.d.x f14, x8
li x8, 0x76c211d0fba648f6
fmv.d.x f15, x8
li x8, 0x55abb3204071f125
fmv.d.x f16, x8
li x8, 0x56a62e75afd7f5b9
fmv.d.x f17, x8
li x8, 0xfb1d1bbae9124ca8
fmv.d.x f18, x8
li x8, 0xa101eb3fe895340
fmv.d.x f19, x8
li x8, 0xb5f020cacddcae4c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x22788bda9f64c76f
sd x10, 0(x9)
li x10, 0xd2ddaf1157c6e027
sd x10, 8(x9)
li x10, 0xbdb4fac7fa960557
sd x10, 16(x9)
li x10, 0x1bbd5d1f9f73cfeb
sd x10, 24(x9)
li x10, 0x34c9b238a2fb9854
sd x10, 32(x9)
li x10, 0xf391ac8d7c4d1857
sd x10, 40(x9)
li x10, 0x88259472fbc1e920
sd x10, 48(x9)
li x10, 0x28b04824f44625a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, -9077444381969541183 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0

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
