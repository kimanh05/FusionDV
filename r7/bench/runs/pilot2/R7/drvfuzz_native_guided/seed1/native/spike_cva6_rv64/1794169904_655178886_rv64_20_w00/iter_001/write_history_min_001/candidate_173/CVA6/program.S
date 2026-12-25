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
li x13, 0x5f425ca08074236a
li x14, 0x544649249afd3f7c
li x15, 0xd6ab5ad8a28253bc
li x16, 0x9519fc380eac2e7f
li x17, 0x726511ab21722c09
li x18, 0x71529fa7e106e2ad
li x19, 0x556db997f31ece30
li x20, 0xeeb1431af5261465
li x8, 0x3ca2fef4db5a1bfb
fmv.d.x f13, x8
li x8, 0x895f951edbf3da73
fmv.d.x f14, x8
li x8, 0xafeae2fe62de351c
fmv.d.x f15, x8
li x8, 0xd9832bd5da402217
fmv.d.x f16, x8
li x8, 0xcb042c82b6ddbf3e
fmv.d.x f17, x8
li x8, 0xf6d01f178ad74a8c
fmv.d.x f18, x8
li x8, 0xdd5fdc64af5dc376
fmv.d.x f19, x8
li x8, 0xb9fda78f77fdb718
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe3c4b7d819c045dd
sd x10, 0(x9)
li x10, 0x9bdeaac5be9fbe31
sd x10, 8(x9)
li x10, 0x800ec10e2954df1f
sd x10, 16(x9)
li x10, 0x78314920d248b2d0
sd x10, 24(x9)
li x10, 0x3805696d5256bd54
sd x10, 32(x9)
li x10, 0xa19727990df0a7c9
sd x10, 40(x9)
li x10, 0x87ba564483c433d1
sd x10, 48(x9)
li x10, 0xbaaa710d99ed0d1e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.d f13, f14, f19, dyn
csrrs x19, fflags, x0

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
