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
li x13, 0x2e875e1ea2fb3e80
li x14, 0x261adc83bf5ec3fd
li x15, 0x23d8a58a5690a55
li x16, 0xe9d351635c7ce6f3
li x17, 0x2d24185da6e96896
li x18, 0x3b92d991a6057316
li x19, 0x8b75dc51ed8938c3
li x20, 0xfde2f52f19b542b7
li x8, 0xdfb4a65a40a19516
fmv.d.x f13, x8
li x8, 0x83279bc2d0d58649
fmv.d.x f14, x8
li x8, 0x62d8666b122e8d95
fmv.d.x f15, x8
li x8, 0x251e431c71cd5588
fmv.d.x f16, x8
li x8, 0x7a5b80358adf5093
fmv.d.x f17, x8
li x8, 0x490307322ba3c3e4
fmv.d.x f18, x8
li x8, 0xf5353410797cc751
fmv.d.x f19, x8
li x8, 0x5e65b463df2f0b24
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x716bdcecafe9018a
sd x10, 0(x9)
li x10, 0xbe5e903c9088c4c1
sd x10, 8(x9)
li x10, 0xc98513f4e2cb8480
sd x10, 16(x9)
li x10, 0xb62689a2b91d405e
sd x10, 24(x9)
li x10, 0x534c1dd022ffbda2
sd x10, 32(x9)
li x10, 0xf2cc556bda0a9e2e
sd x10, 40(x9)
li x10, 0x33f11a3ca0ea23ad
sd x10, 48(x9)
li x10, 0xb1d9f6d471899d9d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f16, f13, rmm # Post data-sensitive cleanup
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
