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
li x13, 0xced421072e61259
li x14, 0x73c81c179749ed12
li x15, 0xc63d7e16cdfa9e55
li x16, 0xae467c526078a91f
li x17, 0x456f3601cf4382dc
li x18, 0x67ddb324a6a6e732
li x19, 0x27cdc1773f4b2bc1
li x20, 0xa6430402ec245ad9
li x8, 0xe0710c76b6bee37f
fmv.d.x f13, x8
li x8, 0xcec91d6eaba0ab7b
fmv.d.x f14, x8
li x8, 0x5ecef74db1d6c7f
fmv.d.x f15, x8
li x8, 0x59f7fe4aa0fcb844
fmv.d.x f16, x8
li x8, 0xaf50deb5279fc5ba
fmv.d.x f17, x8
li x8, 0x7f0bb8ae6194d5d5
fmv.d.x f18, x8
li x8, 0x8cddd3b104a09971
fmv.d.x f19, x8
li x8, 0xcb8a57beaf6846ff
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5bac35d7b21f1374
sd x10, 0(x9)
li x10, 0xad315593e88de7d0
sd x10, 8(x9)
li x10, 0x29a7ca6e10fbf784
sd x10, 16(x9)
li x10, 0xc3d9561476a9a888
sd x10, 24(x9)
li x10, 0x13f6c3eda40af748
sd x10, 32(x9)
li x10, 0xb992225d1ca80cbf
sd x10, 40(x9)
li x10, 0xe0f7b5b88cbc8314
sd x10, 48(x9)
li x10, 0x77c50774a5d59108
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f16, f15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.d x17, f18, f17
csrrs x17, fflags, x0
csrrs x16, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 11(x8)
fence.i
c.ebreak
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x19, x18, 1
fdiv.s f16, f15, f15, rne
csrrs x16, fflags, x0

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
