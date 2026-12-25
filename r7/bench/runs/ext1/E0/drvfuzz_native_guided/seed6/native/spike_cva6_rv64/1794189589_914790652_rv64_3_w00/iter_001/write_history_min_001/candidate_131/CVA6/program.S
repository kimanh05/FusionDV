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
li x13, 0xaa6a717a157ed85c
li x14, 0xe0d55b2c1a325664
li x15, 0x84f4804dabfa214c
li x16, 0x4b60cfbb85106f5
li x17, 0x99c11c4639d70276
li x18, 0x4feef9e19ea5d35d
li x19, 0x16fe51b933eaf019
li x20, 0x90d041467bbd532c
li x8, 0xfc5a740ce1ae8fd2
fmv.d.x f13, x8
li x8, 0x9b9f63ef676d3e07
fmv.d.x f14, x8
li x8, 0x9000c5c23ea37a2
fmv.d.x f15, x8
li x8, 0x7bbc583eafd90537
fmv.d.x f16, x8
li x8, 0x8d70b79a5a22f76c
fmv.d.x f17, x8
li x8, 0xec2b7b03ffe1c2a4
fmv.d.x f18, x8
li x8, 0xe72e71d432cae4b2
fmv.d.x f19, x8
li x8, 0xb851efd1b9f33f5e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x64e17a955223c4a8
sd x10, 0(x9)
li x10, 0xaefb0317c43b0064
sd x10, 8(x9)
li x10, 0x5b46ef2d29f6feab
sd x10, 16(x9)
li x10, 0xd9ed1c4131ba201d
sd x10, 24(x9)
li x10, 0xbe0fc41e7a16921c
sd x10, 32(x9)
li x10, 0xa9119b83efa0b79e
sd x10, 40(x9)
li x10, 0xc171496270bc5707
sd x10, 48(x9)
li x10, 0x1aa1f67e4ac037e8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0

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
