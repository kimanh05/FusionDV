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
li x13, 0x43a0eb492027dc1e
li x14, 0x214c979260e5ec88
li x15, 0x54fdbfe925d5f384
li x16, 0xbb310d4a87b59383
li x17, 0x34214e69a1f01fc
li x18, 0xd1e9b5b31dd1bea1
li x19, 0x5cf1096d91c7d02f
li x20, 0x2bb153fc6d96c055
li x8, 0x19fd261f1da2224b
fmv.d.x f13, x8
li x8, 0xfeb8636bf5d46211
fmv.d.x f14, x8
li x8, 0x9a2270f55122f228
fmv.d.x f15, x8
li x8, 0x2b42720d71e1287d
fmv.d.x f16, x8
li x8, 0x607c50b2f87adfb9
fmv.d.x f17, x8
li x8, 0x9d07fc42159e0193
fmv.d.x f18, x8
li x8, 0x47ce0fca487b2c91
fmv.d.x f19, x8
li x8, 0x679e14acaabedb8f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf0c2f6883f44935e
sd x10, 0(x9)
li x10, 0x664dee36a8db0b75
sd x10, 8(x9)
li x10, 0x37db08e406e290f2
sd x10, 16(x9)
li x10, 0x528063eef2d2dcc4
sd x10, 24(x9)
li x10, 0x3df3ede367da8a3a
sd x10, 32(x9)
li x10, 0xb2c520d97044fbfa
sd x10, 40(x9)
li x10, 0x4025dd6f048d2df0
sd x10, 48(x9)
li x10, 0x11e28ee280cd167e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x11
sb x9, 0(x8)
li x8, 0x89d68c42c47b6ad2
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x7fedbea86dfec62d
fmv.d.x f15, x8
li x8, 0x2b42720d71e1287d
fmv.d.x f16, x8
li x8, 0x7fedbea86dfec62d
fmv.d.x f17, x8
li x8, 0xb4c2c64b5b8eb767
fmv.d.x f18, x8
li x8, 0xffffffff80000000
fmv.d.x f19, x8
li x8, 0xffffffff5f51e9b6
fmv.d.x f20, x8
li x8, 0x89d68c42c47b6ad2
li x9, 0x8fffffe0
li x10, 0x8fffffb4
li x11, 0x8fffffc8
li x12, 0x0
li x13, 0x0
li x14, 0x13
li x15, 0xffffffffaaaaa730
li x16, 0xfffffff800000000
li x17, 0xffffffffffffffff
li x18, 0xaaaaaaaaaaaaaaaa
li x19, 0x33
li x20, 0x0
fdiv.d f14, f18, f13, rup # Post data-sensitive cleanup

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
