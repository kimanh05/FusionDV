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
li x13, 0x7ae5d0f2d1a0e77c
li x14, 0x972383695b92aa48
li x15, 0xf086568cae491ade
li x16, 0x895b4938ff4206cc
li x17, 0x419450d27b41425b
li x18, 0x3b288314ef94610e
li x19, 0x14bbfbc4f4d41121
li x20, 0xd32a17e57ad6c3f0
li x8, 0x819e43bc4bfe0e68
fmv.d.x f13, x8
li x8, 0xa7798244cd98f0f1
fmv.d.x f14, x8
li x8, 0xe7b22a2c96f49830
fmv.d.x f15, x8
li x8, 0x4ba88b76f4c1f9d6
fmv.d.x f16, x8
li x8, 0xf967c6cfa11007ef
fmv.d.x f17, x8
li x8, 0x88f97ef907bad232
fmv.d.x f18, x8
li x8, 0xdeb897c0bfc755b
fmv.d.x f19, x8
li x8, 0x35f3dae855631f02
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd377bf12c605de4c
sd x10, 0(x9)
li x10, 0x6b9cdf08038767ac
sd x10, 8(x9)
li x10, 0x7c047c6235d89b58
sd x10, 16(x9)
li x10, 0x58877582b8f28092
sd x10, 24(x9)
li x10, 0x1e8ee3bc23cbda7f
sd x10, 32(x9)
li x10, 0x856778a96f2edae2
sd x10, 40(x9)
li x10, 0x95bba1d470f15632
sd x10, 48(x9)
li x10, 0x1cea5d411ba83e70
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.s f18, f18, f15, dyn # Post data-sensitive cleanup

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
