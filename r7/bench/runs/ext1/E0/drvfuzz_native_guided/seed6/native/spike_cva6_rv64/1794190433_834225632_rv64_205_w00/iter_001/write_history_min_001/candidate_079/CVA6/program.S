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
li x13, 0xa2733f8ae1fa6657
li x14, 0xe6b5ebd16ce62c4e
li x15, 0xeeff9ca3ac236ca3
li x16, 0xac3f866c0d00a352
li x17, 0xd2abbf9963f09c65
li x18, 0x9ae026347639b97
li x19, 0x3ed738011f8be2ce
li x20, 0x30f20737013c963e
li x8, 0xb1b59d6ce8c51e86
fmv.d.x f13, x8
li x8, 0xf476ca1d19d772cc
fmv.d.x f14, x8
li x8, 0xf24e0c6b6b0ae909
fmv.d.x f15, x8
li x8, 0x3381de076cbdb935
fmv.d.x f16, x8
li x8, 0x45d74d6ae6c2af1f
fmv.d.x f17, x8
li x8, 0x53b6ecd6751b2ac
fmv.d.x f18, x8
li x8, 0x2cc901ece1f5ba30
fmv.d.x f19, x8
li x8, 0x31f8bc0399ec3652
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc7262b86a99042ca
sd x10, 0(x9)
li x10, 0x8acbb2df5fb722d4
sd x10, 8(x9)
li x10, 0xc5b764297b8eabc2
sd x10, 16(x9)
li x10, 0xb771e8a7a069db43
sd x10, 24(x9)
li x10, 0xfe400734cd25cfba
sd x10, 32(x9)
li x10, 0xc80b1d00a9f4e683
sd x10, 40(x9)
li x10, 0x542bcc22a2320863
sd x10, 48(x9)
li x10, 0xa5282ff555590488
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0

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
