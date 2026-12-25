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
li x13, 0x85e6bfe44957689a
li x14, 0x149f9856ffdb931f
li x15, 0x99949925f9c4d68c
li x16, 0xc59f1aca01777272
li x17, 0x28bc08d4a0c0600f
li x18, 0xc3e653c532d8e172
li x19, 0x84320422a24809a7
li x20, 0x4c51d481607b7476
li x8, 0x38717100b9581a78
fmv.d.x f13, x8
li x8, 0x2c53236e49175f12
fmv.d.x f14, x8
li x8, 0xf3a8a67cd6e4309
fmv.d.x f15, x8
li x8, 0x3e1f72a14902f20c
fmv.d.x f16, x8
li x8, 0x2969606102c3d212
fmv.d.x f17, x8
li x8, 0x91aa897c6df6d64a
fmv.d.x f18, x8
li x8, 0x6869937dab1d1299
fmv.d.x f19, x8
li x8, 0x9172ff72bd1ca898
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6230eb176bc95613
sd x10, 0(x9)
li x10, 0x6b42882034b2f8a1
sd x10, 8(x9)
li x10, 0xaa5157de5d8459c8
sd x10, 16(x9)
li x10, 0xbe2dab2f991d5814
sd x10, 24(x9)
li x10, 0x2fef386a6251f57c
sd x10, 32(x9)
li x10, 0x61ecd3edd7495f7c
sd x10, 40(x9)
li x10, 0x3a8566ff1ec1ec87
sd x10, 48(x9)
li x10, 0xc76364cc8d76f285
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x38717100b9581a78
fmv.d.x f13, x8
li x8, 0x2c53236e49175f12
fmv.d.x f14, x8
li x8, 0xffffffff4f79c4d7
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x2969606102c3d212
fmv.d.x f17, x8
li x8, 0x91aa897c6df6d64a
fmv.d.x f18, x8
li x8, 0x6869937dab1d1299
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x80000014
li x14, 0xffffffff80000000
li x15, 0x14
li x16, 0x0
li x17, 0x2c3d212
li x18, 0x0
li x19, 0x1
li x20, 0xffffffffffffffff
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
