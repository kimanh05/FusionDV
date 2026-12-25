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
li x13, 0x6f4f10d10d5d02e3
li x14, 0x6a8cb8309d687272
li x15, 0x57614a9031424ddb
li x16, 0x4ccdee1e5a7e6641
li x17, 0x635eb7b5ee9067b
li x18, 0x21006fd71f300e9d
li x19, 0xc930e0ffcf7bc9ba
li x20, 0xe84fbd26c2807bd5
li x8, 0x10f1eace078a757d
fmv.d.x f13, x8
li x8, 0x8abe7272d32f724b
fmv.d.x f14, x8
li x8, 0x9a64f5cc2b89bd40
fmv.d.x f15, x8
li x8, 0xaa1b90c1bbd392c3
fmv.d.x f16, x8
li x8, 0x37ea34c9a2fa9269
fmv.d.x f17, x8
li x8, 0xd1df006a4bc9bccd
fmv.d.x f18, x8
li x8, 0xcfe6bb668929b2a4
fmv.d.x f19, x8
li x8, 0xa075cc1a321da588
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x97dcaa206e8c2777
sd x10, 0(x9)
li x10, 0x78508d0425050804
sd x10, 8(x9)
li x10, 0x811e4d91b858f33b
sd x10, 16(x9)
li x10, 0x933633fd2383f427
sd x10, 24(x9)
li x10, 0x33f4f6388551a126
sd x10, 32(x9)
li x10, 0x81b61fd09aa3107d
sd x10, 40(x9)
li x10, 0x5d1466f303881d66
sd x10, 48(x9)
li x10, 0x22d6df36d34edc7b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, dyn # Post data-sensitive cleanup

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
