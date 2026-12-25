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
li x13, 0x27fe5bf632f69129
li x14, 0xe9e8a7afe4113889
li x15, 0xd49f8a22d273f96
li x16, 0x6e2ef4c22fe83298
li x17, 0x3ee3af695a1f191b
li x18, 0xbc87b27642e73071
li x19, 0xb0d178c6087cdfe3
li x20, 0xd0bb972534b7930a
li x8, 0x53c0f451be5c5356
fmv.d.x f13, x8
li x8, 0xf1c9b978e9597db7
fmv.d.x f14, x8
li x8, 0x8c82d0147cf78b3f
fmv.d.x f15, x8
li x8, 0x61881ffc3120b0af
fmv.d.x f16, x8
li x8, 0x38788f8812535b21
fmv.d.x f17, x8
li x8, 0xdb2c30218a4655cf
fmv.d.x f18, x8
li x8, 0x5227f86aa89ebaf3
fmv.d.x f19, x8
li x8, 0xe199b1810a3d7a77
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf7fa51a0ed8ddc44
sd x10, 0(x9)
li x10, 0x638a73e38dd33e70
sd x10, 8(x9)
li x10, 0x271ede07509d5fd1
sd x10, 16(x9)
li x10, 0xa180d9f5e30e74ae
sd x10, 24(x9)
li x10, 0x90e9b7488d8db9c4
sd x10, 32(x9)
li x10, 0x7107ed2c65f3f1dc
sd x10, 40(x9)
li x10, 0xc0b2f95f33b30b3f
sd x10, 48(x9)
li x10, 0x954db85d4626daf7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7f800000
fmv.d.x f14, x8
li x8, 0xfffffffff17b9ca4
fmv.d.x f15, x8
li x8, 0xffffffff771fb5a6
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff7f800000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0xf17b9ca4
li x9, 0x8fffffcd
li x10, 0x0
li x11, 0x8fffffdb
li x12, 0x0
li x13, 0x143
li x14, 0x13
li x15, 0x130
li x16, 0x0
li x17, 0x13
li x18, 0x7fc00000
li x19, 0x13
li x20, 0x11
fdiv.s f20, f16, f15, rdn # Post data-sensitive cleanup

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
