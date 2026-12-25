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
li x13, 0x29e575721c33378a
li x14, 0xc8bcff8c10e8b085
li x15, 0xaaadf538ef1b01
li x16, 0x6576a062644e212a
li x17, 0xe5b816a7efdc9a1
li x18, 0xcd0c58ae75bd24d0
li x19, 0x479a18674efd3adf
li x20, 0xbb42841c3484120c
li x8, 0x56c56c83db6cfe49
fmv.d.x f13, x8
li x8, 0xf5d935e7e3e76a2
fmv.d.x f14, x8
li x8, 0x4bc8065b3b25398a
fmv.d.x f15, x8
li x8, 0x1ef3218673361d9e
fmv.d.x f16, x8
li x8, 0x9b9eaced5da299ec
fmv.d.x f17, x8
li x8, 0x964bfe5d96307fe6
fmv.d.x f18, x8
li x8, 0x9a163a09557f2033
fmv.d.x f19, x8
li x8, 0x5066ab3f48a811db
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x681978e17727a436
sd x10, 0(x9)
li x10, 0xc175499bfa5dd3c8
sd x10, 8(x9)
li x10, 0xad1582f8a0a34300
sd x10, 16(x9)
li x10, 0xe2ca5495af5388ee
sd x10, 24(x9)
li x10, 0x9921453aebe91d1f
sd x10, 32(x9)
li x10, 0xd621df34adb32fa9
sd x10, 40(x9)
li x10, 0xd6d771c9479b8a38
sd x10, 48(x9)
li x10, 0x63569698567a380f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1359226769106992950 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2976795766606749520 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f18, f14, dyn # Post data-sensitive cleanup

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
