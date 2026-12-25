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
li x13, 0x6843f3baaa223b23
li x14, 0x1b1d93b576c263d3
li x15, 0xe03c3e292e25dcfc
li x16, 0xa050fb2a86e401fb
li x17, 0x8ae1a64728289829
li x18, 0xd78a46845891c038
li x19, 0x338efd36c6021e94
li x20, 0xb4e3a4260ddde053
li x8, 0x67015fe739e8bab7
fmv.d.x f13, x8
li x8, 0xa667014b613358a2
fmv.d.x f14, x8
li x8, 0xef148e9b79b0d72e
fmv.d.x f15, x8
li x8, 0x48c30b7e972047c
fmv.d.x f16, x8
li x8, 0x7c2d844941164fb8
fmv.d.x f17, x8
li x8, 0x44441eb54d6b714d
fmv.d.x f18, x8
li x8, 0x2ee41b30c687400e
fmv.d.x f19, x8
li x8, 0xdc50edfa25df360c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x35b2b4de5391a07e
sd x10, 0(x9)
li x10, 0x3fbfe341640a3761
sd x10, 8(x9)
li x10, 0x4acbe768b01060e9
sd x10, 16(x9)
li x10, 0x5052730c6eb39547
sd x10, 24(x9)
li x10, 0x471a07c2291c3696
sd x10, 32(x9)
li x10, 0xc2952f9323b8ad6d
sd x10, 40(x9)
li x10, 0xd6fb8a8c8712070d
sd x10, 48(x9)
li x10, 0x4ff841eea0cb0c0a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1004599687 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 238377268 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f16, f20, dyn # Post data-sensitive cleanup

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
