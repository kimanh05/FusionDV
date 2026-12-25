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
li x13, 0xfbc5c2c8399f099f
li x14, 0x790617e26f3b280
li x15, 0x11ca03a71c3bfb4f
li x16, 0x438b558804691e1
li x17, 0xea598ba2e5db89c1
li x18, 0x206fc8e694e836eb
li x19, 0xf11ec3a1e7ec6794
li x20, 0x982c3016ddd4c6e6
li x8, 0xf2e662d3611b7c0
fmv.d.x f13, x8
li x8, 0x661c2d7803b1d2ad
fmv.d.x f14, x8
li x8, 0x4aad8f577237c273
fmv.d.x f15, x8
li x8, 0xb4329f9c00c45066
fmv.d.x f16, x8
li x8, 0x68e13e3adeeddc20
fmv.d.x f17, x8
li x8, 0xc4a230641dbacb5d
fmv.d.x f18, x8
li x8, 0x5bb0abdbdda7a3c7
fmv.d.x f19, x8
li x8, 0xf033020d6736ead9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbc7a4aa8f1a1cb11
sd x10, 0(x9)
li x10, 0x4380034a56d5699e
sd x10, 8(x9)
li x10, 0x42a6b2b302a1b212
sd x10, 16(x9)
li x10, 0x13a8ead1ee97a881
sd x10, 24(x9)
li x10, 0x3df634685c3b465d
sd x10, 32(x9)
li x10, 0x4981e578851ebb0e
sd x10, 40(x9)
li x10, 0x99919e4d40f9ca5e
sd x10, 48(x9)
li x10, 0xa2f2732f34d9f397
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8332919467357712873 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -1875066598086796894 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f19, dyn # Post data-sensitive cleanup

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
