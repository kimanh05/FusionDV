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
li x13, 0x6802f69cd3f4948e
li x14, 0xb90a95a8adf92223
li x15, 0x902c12b41aa76586
li x16, 0xbc23cad709ab8945
li x17, 0xf59e4551893b58
li x18, 0x6cccb8bf0b47be2f
li x19, 0xcde5941e618d21c9
li x20, 0x52b732f8442b79dc
li x8, 0x37bc094f4a9d23df
fmv.d.x f13, x8
li x8, 0x269c880a8fc64cbb
fmv.d.x f14, x8
li x8, 0xe48a9b2e21356bac
fmv.d.x f15, x8
li x8, 0xe498a7c35115cf71
fmv.d.x f16, x8
li x8, 0xe7d0a0ea26e262d1
fmv.d.x f17, x8
li x8, 0xf4b409082e1742eb
fmv.d.x f18, x8
li x8, 0x8798712619c83e8c
fmv.d.x f19, x8
li x8, 0xa4fd0f332db75a46
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x39bc4914706ec859
sd x10, 0(x9)
li x10, 0x8b6135382d1cabd3
sd x10, 8(x9)
li x10, 0x9ec706fa594347e0
sd x10, 16(x9)
li x10, 0xd55fd0bc4de8eb5c
sd x10, 24(x9)
li x10, 0xf888d17bd593076a
sd x10, 32(x9)
li x10, 0x8b085c57b71eff43
sd x10, 40(x9)
li x10, 0x96512bda81e77857
sd x10, 48(x9)
li x10, 0xf98743588244af9d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 6576657468646390135 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -8472073285611361743 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f16, dyn # Post data-sensitive cleanup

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
