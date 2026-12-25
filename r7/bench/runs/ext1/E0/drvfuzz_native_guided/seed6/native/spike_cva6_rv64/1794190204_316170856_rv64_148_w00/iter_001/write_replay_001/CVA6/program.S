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
li x13, 0xb025e925957806fc
li x14, 0x566082a041e82601
li x15, 0x96038804d59d05ad
li x16, 0x11495414d8c4aa0a
li x17, 0xc7d439b1bbcebf0d
li x18, 0x2ba374129949a0e1
li x19, 0x8236ae8855b4f6f4
li x20, 0x374d5d9c2d746dc6
li x8, 0xc0db4a569f2577ee
fmv.d.x f13, x8
li x8, 0xc310389d879717fd
fmv.d.x f14, x8
li x8, 0xa989b64cf917649
fmv.d.x f15, x8
li x8, 0xc1d504e34a966894
fmv.d.x f16, x8
li x8, 0xf6e9697ede33d23e
fmv.d.x f17, x8
li x8, 0xd7fd006e03236fa2
fmv.d.x f18, x8
li x8, 0x8f670719bbf033a3
fmv.d.x f19, x8
li x8, 0x77d7c1eaef55e220
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xde7104eba0d62ff3
sd x10, 0(x9)
li x10, 0xbbdb16ac78d1e8d6
sd x10, 8(x9)
li x10, 0xa09dd6ef3dc2e71a
sd x10, 16(x9)
li x10, 0xdad552fc55d5b94b
sd x10, 24(x9)
li x10, 0xecf4de4ed4c6d3c8
sd x10, 32(x9)
li x10, 0x275ed84a6b2c24e7
sd x10, 40(x9)
li x10, 0xce381cbac6fde81e
sd x10, 48(x9)
li x10, 0xf7bef6319db6dd04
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x7ff0000000000001
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x55555555
li x15, 0xffffffffffffffff
li x16, 0x0
li x17, 0x13
li x18, 0x7fffffffaaaaaaab
li x19, 0x8000000000000000
li x20, 0xc00000002aaaaaaa
fsqrt.s f16, f16, rmm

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
