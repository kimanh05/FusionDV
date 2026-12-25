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
li x13, 0x9f05d20007fb352a
li x14, 0x3d33f947f3b4bc44
li x15, 0x85daece787f4d43d
li x16, 0xeb1405092cd2ee4e
li x17, 0x2e1de3e1aeb35083
li x18, 0x1eaa8375c265973
li x19, 0x69bd1d2c2c7f0098
li x20, 0x174f8f3526f8c799
li x8, 0xa061d209d06199de
fmv.d.x f13, x8
li x8, 0xf4d713816299acc3
fmv.d.x f14, x8
li x8, 0x5e8864ce8afac7f5
fmv.d.x f15, x8
li x8, 0x82f47d8a45e7ff22
fmv.d.x f16, x8
li x8, 0xdaeb23c11e0dce77
fmv.d.x f17, x8
li x8, 0x88d7afcf208364e9
fmv.d.x f18, x8
li x8, 0x851c74beebbdf90
fmv.d.x f19, x8
li x8, 0xf3c491021890fac7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8f1ff2dd3be376a9
sd x10, 0(x9)
li x10, 0x4f4e01d0f756283f
sd x10, 8(x9)
li x10, 0x1a981ccace82ebd7
sd x10, 16(x9)
li x10, 0x7e8c766d888d72c9
sd x10, 24(x9)
li x10, 0x7a85f55b9bef0057
sd x10, 32(x9)
li x10, 0x6d5f866ec698211c
sd x10, 40(x9)
li x10, 0x420f5d49cc533ef4
sd x10, 48(x9)
li x10, 0x6856b6023d6140aa
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4074408694 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3773215800 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f17, dyn # Post data-sensitive cleanup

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
