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
li x13, 0x7b4780de6e0eb60a
li x14, 0x422b6cf69a0cba7e
li x15, 0x66af1de4608792ad
li x16, 0x2952a1b4faef565d
li x17, 0x891ea94124c0dba7
li x18, 0xa9728d4378d6694a
li x19, 0xc81f96668a5b352a
li x20, 0x71f0b0fc5164857f
li x8, 0x7324c7fbc559e117
fmv.d.x f13, x8
li x8, 0xbe8681340024868d
fmv.d.x f14, x8
li x8, 0xa2aac848116886d6
fmv.d.x f15, x8
li x8, 0xf1753e597f3f7af7
fmv.d.x f16, x8
li x8, 0x6c5d35e3cef4d2f3
fmv.d.x f17, x8
li x8, 0xfb6c4b57acd7492c
fmv.d.x f18, x8
li x8, 0xf883b1a2fceeb2ef
fmv.d.x f19, x8
li x8, 0x5acd7c78c99210d7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd53e4cc6d9f698c3
sd x10, 0(x9)
li x10, 0x7a2cb0c84911df9f
sd x10, 8(x9)
li x10, 0x3cc1ad6a90ddbc6f
sd x10, 16(x9)
li x10, 0x56e01d99bf09b275
sd x10, 24(x9)
li x10, 0xfac5cabc5e346b02
sd x10, 32(x9)
li x10, 0x79973bd3a80a9836
sd x10, 40(x9)
li x10, 0x98b20606e4b2f9b6
sd x10, 48(x9)
li x10, 0x7ca8cc92678866b8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7126273451753810463 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2302278024084287824 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f17, f13, dyn # Post data-sensitive cleanup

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
