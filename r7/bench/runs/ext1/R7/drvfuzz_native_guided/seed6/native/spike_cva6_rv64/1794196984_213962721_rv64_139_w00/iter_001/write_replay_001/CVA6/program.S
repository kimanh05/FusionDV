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
li x13, 0x2f3c6bc98ee58335
li x14, 0x217b28cfc3892f2c
li x15, 0x916884d2a704cb0c
li x16, 0xa7e9ad42d4dc647f
li x17, 0xb81e339b84680c2
li x18, 0xc7f00fc04563e2a1
li x19, 0xcbd3ce1c564fe897
li x20, 0x65c7b2f745204b74
li x8, 0xc4cba5b4e9bb26b
fmv.d.x f13, x8
li x8, 0xb022cdd78eeb6974
fmv.d.x f14, x8
li x8, 0xb10a808a0d8258b9
fmv.d.x f15, x8
li x8, 0x63939cb34b425e08
fmv.d.x f16, x8
li x8, 0xbea10556cc2e6383
fmv.d.x f17, x8
li x8, 0x565f5458c19e1d9f
fmv.d.x f18, x8
li x8, 0xc59bab61e84f2bf9
fmv.d.x f19, x8
li x8, 0x2caafa6bdb2fba0f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x711a5deb7f426964
sd x10, 0(x9)
li x10, 0xcdc6a6910c3865d1
sd x10, 8(x9)
li x10, 0xbdc0f6030aa2c738
sd x10, 16(x9)
li x10, 0x47288c70812b737a
sd x10, 24(x9)
li x10, 0x5cfef117334d6def
sd x10, 32(x9)
li x10, 0xd35c75a8fd680ae2
sd x10, 40(x9)
li x10, 0x781f4fdce5b149de
sd x10, 48(x9)
li x10, 0x7cbe7362e4ff1938
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x764fe82013652ef2
fmv.d.x f13, x8
li x8, 0x7f1e60e8cc434a90
fmv.d.x f14, x8
li x8, 0xffffffffffffffff
fmv.d.x f15, x8
li x8, 0xffffffff7f800001
fmv.d.x f16, x8
li x8, 0xffffffff80000000
fmv.d.x f17, x8
li x8, 0x4067a00000000000
fmv.d.x f18, x8
li x8, 0x41efffffffe00000
fmv.d.x f19, x8
li x8, 0xffffffff7f800000
fmv.d.x f20, x8
li x8, 0x764fe82013652ef2
li x9, 0x8fffffbf
li x10, 0x8fffffbc
li x11, 0x8fffffc3
li x12, 0x8fffffc9
li x13, 0x11
li x14, 0xfffffffffffffd77
li x15, 0xffffffffffffffff
li x16, 0x11
li x17, 0xc000000000000000
li x18, 0x11
li x19, 0x8000000000000000
li x20, 0x11
fdiv.d f18, f14, f13, rdn # Post data-sensitive cleanup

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
