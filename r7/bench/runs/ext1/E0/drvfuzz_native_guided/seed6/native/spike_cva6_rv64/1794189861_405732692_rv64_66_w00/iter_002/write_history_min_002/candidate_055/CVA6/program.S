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
li x13, 0xd4f451615a6ddc80
li x14, 0xeea42c25117dec24
li x15, 0x6cf19382f3be88fb
li x16, 0x7a50982227f7e354
li x17, 0x83b1273b4c9d20fd
li x18, 0x65386f50ebdf373e
li x19, 0xdfe9b766debc3362
li x20, 0x3560d7f6174a0469
li x8, 0x514182bac6622e18
fmv.d.x f13, x8
li x8, 0x4ffb43fe803c78c3
fmv.d.x f14, x8
li x8, 0x698dc3742b75075a
fmv.d.x f15, x8
li x8, 0x7d8ff0bb113a0b3d
fmv.d.x f16, x8
li x8, 0x5443b427e4a3151a
fmv.d.x f17, x8
li x8, 0x95d0967f8e7d4b6b
fmv.d.x f18, x8
li x8, 0xe7759696e30586c3
fmv.d.x f19, x8
li x8, 0x88c1dfea20768790
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2bcb4dc3ccf89371
sd x10, 0(x9)
li x10, 0xc6f0c86c23dc079a
sd x10, 8(x9)
li x10, 0xa9d501f5849d46cd
sd x10, 16(x9)
li x10, 0x447444a26e392b57
sd x10, 24(x9)
li x10, 0xce84f8244aeb83d9
sd x10, 32(x9)
li x10, 0xcb07e19ca58d449
sd x10, 40(x9)
li x10, 0x5fc7ead12f939259
sd x10, 48(x9)
li x10, 0xec8c6e591264040f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3441008951 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 116868361 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f14, dyn # Post data-sensitive cleanup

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
