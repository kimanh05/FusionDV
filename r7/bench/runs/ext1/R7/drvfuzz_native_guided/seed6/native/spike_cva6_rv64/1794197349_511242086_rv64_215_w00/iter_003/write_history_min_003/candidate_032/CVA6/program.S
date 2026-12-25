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
li x13, 0xd49603c6bfbd826
li x14, 0xef407d0e679e5c23
li x15, 0x58bb58de95027ce9
li x16, 0xaa97c17fb8800c0
li x17, 0x97f32596bed725b2
li x18, 0x70f47222ff7f2ea
li x19, 0xc76737645f8c6d59
li x20, 0x37c6872490ff98c4
li x8, 0x7566dc36b57582aa
fmv.d.x f13, x8
li x8, 0xfb439855e5751805
fmv.d.x f14, x8
li x8, 0x675d56dffb6bdb68
fmv.d.x f15, x8
li x8, 0x50d941155ddf593b
fmv.d.x f16, x8
li x8, 0x7a5fc1d7f2f15fc7
fmv.d.x f17, x8
li x8, 0x15ecac5c9a722bd
fmv.d.x f18, x8
li x8, 0x2c5dda2ddd0a0c50
fmv.d.x f19, x8
li x8, 0xb33128742f22b1e1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf20ee1ce3ecb1c58
sd x10, 0(x9)
li x10, 0xbafba92606a8818b
sd x10, 8(x9)
li x10, 0x339a9e8b735ecdd4
sd x10, 16(x9)
li x10, 0x8b6522c9ad6db07b
sd x10, 24(x9)
li x10, 0x974eb90bc850e06
sd x10, 32(x9)
li x10, 0xb0401f910a46ef7f
sd x10, 40(x9)
li x10, 0x12705d06f725d5a6
sd x10, 48(x9)
li x10, 0xba4da8d450893685
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2552530754778573376 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2325775493589491338 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f20, dyn # Post data-sensitive cleanup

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
