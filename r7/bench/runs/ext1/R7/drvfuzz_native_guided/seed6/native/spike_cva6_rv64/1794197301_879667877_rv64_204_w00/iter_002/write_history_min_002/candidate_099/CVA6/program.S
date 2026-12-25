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
li x13, 0x990475dc6265e067
li x14, 0x50ffca7ce965b953
li x15, 0x81b6ccd48150d1b5
li x16, 0x2181686e1b7f14e
li x17, 0xa081814b97164f4b
li x18, 0xc6a2947f58faabb4
li x19, 0xffcbb813d0d1c7ed
li x20, 0xdeeb52f3e65dae68
li x8, 0x1c83a3a59fdc9ec7
fmv.d.x f13, x8
li x8, 0xe418250b5b745b3c
fmv.d.x f14, x8
li x8, 0x9b38c309d0e5babe
fmv.d.x f15, x8
li x8, 0x56913a9a8c7d420f
fmv.d.x f16, x8
li x8, 0xb947c97da1560d10
fmv.d.x f17, x8
li x8, 0xe754dbde790f74a2
fmv.d.x f18, x8
li x8, 0x9dd296976dc5664b
fmv.d.x f19, x8
li x8, 0xd9fa28d3fa885f17
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xab5aae02fafbd93f
sd x10, 0(x9)
li x10, 0xa432c621e04d7029
sd x10, 8(x9)
li x10, 0x5dca503e524fa6fc
sd x10, 16(x9)
li x10, 0x1aea4a818158d2
sd x10, 24(x9)
li x10, 0x2bc8a935a7b6a957
sd x10, 32(x9)
li x10, 0xbc6c7833f03dbe57
sd x10, 40(x9)
li x10, 0xde80bcdff1f42c3f
sd x10, 48(x9)
li x10, 0x7bca4f2d17a39342
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f14, f17, f17, rup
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
