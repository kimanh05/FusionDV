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
li x13, 0x34e8ec7d1f0c938a
li x14, 0x76bf9829dd7dded4
li x15, 0x14d9dd159f27f28f
li x16, 0xfd88f739d53b4768
li x17, 0x5f6f48735bad6925
li x18, 0xe85a6b3c5434a089
li x19, 0x1bdc33ff5e7f8611
li x20, 0xd233b9398ab74b8a
li x8, 0x538cdc894d85f2a8
fmv.d.x f13, x8
li x8, 0x6783e4daabb97ea9
fmv.d.x f14, x8
li x8, 0xa95de529f3bba410
fmv.d.x f15, x8
li x8, 0x7929a57fcd90ff
fmv.d.x f16, x8
li x8, 0x5b3023a4e015d038
fmv.d.x f17, x8
li x8, 0x8740e03458d2a5bb
fmv.d.x f18, x8
li x8, 0xb74a96f943f0acea
fmv.d.x f19, x8
li x8, 0x5bcfc79595446a94
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc9179fc05f6c941f
sd x10, 0(x9)
li x10, 0xbbae1abbb9487478
sd x10, 8(x9)
li x10, 0xbc4ffb622810430c
sd x10, 16(x9)
li x10, 0x8662b2cfd1fc9ede
sd x10, 24(x9)
li x10, 0x6ecb63a5a1658c4a
sd x10, 32(x9)
li x10, 0x945a35cfdd821615
sd x10, 40(x9)
li x10, 0x10712f54960a903f
sd x10, 48(x9)
li x10, 0xae195c5c4d7361e2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4134114198 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2984984385 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f19, dyn # Post data-sensitive cleanup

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
