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
li x13, 0x2b1e4b93560040aa
li x14, 0x2411365cc4878c46
li x15, 0x2a24186d17d80349
li x16, 0x51bc160432486d3b
li x17, 0xee8e163e5f6962ce
li x18, 0xf1522dd0e7e81c9d
li x19, 0x37c11dcc2f334a00
li x20, 0xfe601182dcd64271
li x8, 0xcaae7413a98794a2
fmv.d.x f13, x8
li x8, 0x8b5b216a58147d92
fmv.d.x f14, x8
li x8, 0x336cbc99026fa15c
fmv.d.x f15, x8
li x8, 0x1b761dc8d1d2d134
fmv.d.x f16, x8
li x8, 0x64271ec6379155a6
fmv.d.x f17, x8
li x8, 0x8634cf422dc3ea1
fmv.d.x f18, x8
li x8, 0x8b7a4b77ff0320a2
fmv.d.x f19, x8
li x8, 0xe98a3fdf95203da4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x553439edd7079184
sd x10, 0(x9)
li x10, 0xb2f6464f4b68b6cf
sd x10, 8(x9)
li x10, 0x7f7e6901e8731699
sd x10, 16(x9)
li x10, 0xba4ce23a34089bd7
sd x10, 24(x9)
li x10, 0x30deb7fcdb2ee572
sd x10, 32(x9)
li x10, 0xaafa3591883a3429
sd x10, 40(x9)
li x10, 0x7e1a91e49ac3f96
sd x10, 48(x9)
li x10, 0x9730da9361090fc9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0x1
fmv.d.x f16, x8
li x8, 0xfff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x1
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffce
li x10, 0x8fffffd0
li x11, 0x8fffffad
li x12, 0x8fffffd9
li x13, 0xffffffffffffffff
li x14, 0x555555555555553f
li x15, 0x0
li x16, 0x11
li x17, 0x7fffffffffffffff
li x18, 0x11
li x19, 0x0
li x20, 0x11
fsqrt.s f14, f15, rtz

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
