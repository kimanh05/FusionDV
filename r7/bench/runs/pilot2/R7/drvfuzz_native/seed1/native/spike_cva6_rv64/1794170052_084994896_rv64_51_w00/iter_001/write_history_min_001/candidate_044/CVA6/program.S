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
li x13, 0xd925b4058ad23187
li x14, 0xcd36e9752571646a
li x15, 0xd21e56ed1cd13529
li x16, 0x9c80e574ab17afb1
li x17, 0x5f73a42fd151e42
li x18, 0xbed4610731e8f1bc
li x19, 0xed73cf2ce200941a
li x20, 0x744a2e6239223226
li x8, 0x89a7f85347aef27c
fmv.d.x f13, x8
li x8, 0x3e0b19ff727070b0
fmv.d.x f14, x8
li x8, 0x411a441799bc2530
fmv.d.x f15, x8
li x8, 0x2ba1615f3ad0b3c2
fmv.d.x f16, x8
li x8, 0x55722f192199b4e4
fmv.d.x f17, x8
li x8, 0xa6ac43bc75881810
fmv.d.x f18, x8
li x8, 0x1f56ed9139d2b27e
fmv.d.x f19, x8
li x8, 0x392cd0e4b61b59df
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x370242857a4ea1b5
sd x10, 0(x9)
li x10, 0xfaf5c422141668ed
sd x10, 8(x9)
li x10, 0xc30814809b1df2ac
sd x10, 16(x9)
li x10, 0x99b6e45f3dc6d9cf
sd x10, 24(x9)
li x10, 0xcbc88f0619b8d306
sd x10, 32(x9)
li x10, 0x5c0e20f6ed58bbd0
sd x10, 40(x9)
li x10, 0xda6036b194768d31
sd x10, 48(x9)
li x10, 0xe6544cd21426de86
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.d f17, f15, rdn
csrrs x15, fflags, x0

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
