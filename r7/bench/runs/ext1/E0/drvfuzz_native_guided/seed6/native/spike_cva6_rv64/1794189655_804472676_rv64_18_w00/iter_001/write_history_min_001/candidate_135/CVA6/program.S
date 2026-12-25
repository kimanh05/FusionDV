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
li x13, 0x75721f8ef1dc65a5
li x14, 0x953a855768653f5
li x15, 0x51a8f5a7f7719fd8
li x16, 0x439e9012e7b3554a
li x17, 0xca96b06b4bcd68f3
li x18, 0xe7d572c24bf80c38
li x19, 0xca0813deeea6e7bc
li x20, 0x3d37df146eb80e85
li x8, 0xdeaaff7e048723b6
fmv.d.x f13, x8
li x8, 0x686d2f69b8e1a084
fmv.d.x f14, x8
li x8, 0x361f515528172fa4
fmv.d.x f15, x8
li x8, 0xd95a1281e0d14eb5
fmv.d.x f16, x8
li x8, 0x3af980b4bff64f1c
fmv.d.x f17, x8
li x8, 0x7d1edd3434d66343
fmv.d.x f18, x8
li x8, 0x14984e80fb5682c1
fmv.d.x f19, x8
li x8, 0x91ec78848d48b0fd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3b5d6cda6ce0428a
sd x10, 0(x9)
li x10, 0x8929b3404659b39f
sd x10, 8(x9)
li x10, 0xc62f23daa0cb6e67
sd x10, 16(x9)
li x10, 0xf79f226094687923
sd x10, 24(x9)
li x10, 0xa4aff3a1fd12e430
sd x10, 32(x9)
li x10, 0xb875f5046b0d254
sd x10, 40(x9)
li x10, 0x186dbbb181b4a29c
sd x10, 48(x9)
li x10, 0xa523b5005001f4c5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 497851249 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3564328701 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f17, dyn # Post data-sensitive cleanup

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
