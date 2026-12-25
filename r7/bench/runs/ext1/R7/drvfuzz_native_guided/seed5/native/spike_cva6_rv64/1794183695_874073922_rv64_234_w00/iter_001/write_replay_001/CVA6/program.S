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
li x13, 0xd49fd1c77516a97f
li x14, 0xc8490963ba96b279
li x15, 0xfd7fb40ae94ef926
li x16, 0xb8c60120860863a2
li x17, 0x6f65983a6c61c914
li x18, 0x123b1c37a92a4b2f
li x19, 0x6e4c2cccc8c02523
li x20, 0x72e64b4cea8d032b
li x8, 0x6eb76fd6db9f13a8
fmv.d.x f13, x8
li x8, 0x654fbc8c173a43e2
fmv.d.x f14, x8
li x8, 0x8ef223885a223190
fmv.d.x f15, x8
li x8, 0xbd7ae65489995430
fmv.d.x f16, x8
li x8, 0xfbc3674398a524d
fmv.d.x f17, x8
li x8, 0x11b134a0cf65da4c
fmv.d.x f18, x8
li x8, 0x5d6c7a9ba1303b8d
fmv.d.x f19, x8
li x8, 0x8a6239e6f2e5630a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95e071ef5d6d6582
sd x10, 0(x9)
li x10, 0x9581849e91cd9415
sd x10, 8(x9)
li x10, 0x1155197654266ac0
sd x10, 16(x9)
li x10, 0x3b28e3f3bc9b287f
sd x10, 24(x9)
li x10, 0xa4e3adaa14b5f664
sd x10, 32(x9)
li x10, 0x3164965dbc3ed62c
sd x10, 40(x9)
li x10, 0x50db7c6d2b7b58ef
sd x10, 48(x9)
li x10, 0x5efbe6abdac1d9f8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x19e0a81309700ce0
fmv.d.x f13, x8
li x8, 0x43e0000000000000
fmv.d.x f14, x8
li x8, 0xffffffff00000001
fmv.d.x f15, x8
li x8, 0x4014000000000000
fmv.d.x f16, x8
li x8, 0x43e0000000000000
fmv.d.x f17, x8
li x8, 0x4e15be7f0cd47b1a
fmv.d.x f18, x8
li x8, 0x7f7b317e660127a5
fmv.d.x f19, x8
li x8, 0x4242afb2ec496821
fmv.d.x f20, x8
li x8, 0x7f7b317e660127a5
li x9, 0x8fffffb2
li x10, 0x8fffffab
li x11, 0x0
li x12, 0x0
li x13, 0x15
li x14, 0x15
li x15, 0xffffffff80000000
li x16, 0xffffffff80000000
li x17, 0x6800000000000000
li x18, 0x10
li x19, 0xffffffff80000000
li x20, 0x5
fdiv.d f19, f20, f19, rup # Post data-sensitive cleanup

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
