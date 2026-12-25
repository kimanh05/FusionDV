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
li x13, 0xbecf95d17a4628cf
li x14, 0x6bf406793986f201
li x15, 0xb798d04be0b532ff
li x16, 0x98e698c0fae4b20e
li x17, 0x57161c1cc04e6c91
li x18, 0x442517c4510da93a
li x19, 0x92faec983e4353e1
li x20, 0x5e749cd1240d46c9
li x8, 0xf5106491bfafeab9
fmv.d.x f13, x8
li x8, 0xd699ba4e8b157cd3
fmv.d.x f14, x8
li x8, 0xea283cd3f635652e
fmv.d.x f15, x8
li x8, 0x48070d5b70e598a6
fmv.d.x f16, x8
li x8, 0xc73935edd15dc93
fmv.d.x f17, x8
li x8, 0xdbe1aff076ce827f
fmv.d.x f18, x8
li x8, 0x13cbd01d2044847
fmv.d.x f19, x8
li x8, 0x32089924fd49f5f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd620d61034e8b693
sd x10, 0(x9)
li x10, 0xd562f25d075eff7e
sd x10, 8(x9)
li x10, 0x1534c7fc45639dca
sd x10, 16(x9)
li x10, 0x22b0f2bdc3dac94e
sd x10, 24(x9)
li x10, 0xbee48e8531384fdd
sd x10, 32(x9)
li x10, 0x60d2a71d48d9fe7b
sd x10, 40(x9)
li x10, 0x1f256b554032158d
sd x10, 48(x9)
li x10, 0xa7f774ed3eead19c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0xf5106491bfafeab9
fmv.d.x f13, x8
li x8, 0xd699ba4e8b157cd3
fmv.d.x f14, x8
li x8, 0xffffffff4f60b533
fmv.d.x f15, x8
li x8, 0x48070d5b70e598a6
fmv.d.x f16, x8
li x8, 0xc73935edd15dc93
fmv.d.x f17, x8
li x8, 0xdbe1aff076ce827f
fmv.d.x f18, x8
li x8, 0x13cbd01d2044847
fmv.d.x f19, x8
li x8, 0x0
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x0
li x10, 0x8fffffda
li x11, 0x0
li x12, 0x0
li x13, 0x1
li x14, 0x1
li x15, 0xb798d04be0b532ff
li x16, 0x0
li x17, 0xffffffffdd15dc93
li x18, 0x0
li x19, 0x1
li x20, 0x0
fdiv.d f17, f16, f14, rdn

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
