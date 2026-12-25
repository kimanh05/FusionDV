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
li x13, 0x4500a00f11eb3abe
li x14, 0x19cb317fc863163d
li x15, 0x808d152a0b1c7f18
li x16, 0x260a6f99ec512119
li x17, 0xa670c0d5aec62e3
li x18, 0x323a2375a186fc5c
li x19, 0x776a4d6f7b89d795
li x20, 0x175b3b8c76134ca3
li x8, 0x37acc6f8afb10197
fmv.d.x f13, x8
li x8, 0x5652b97764caa190
fmv.d.x f14, x8
li x8, 0xad863112cb1f1f63
fmv.d.x f15, x8
li x8, 0xf11ee26e6c23428a
fmv.d.x f16, x8
li x8, 0xfab49633cd2d2c9a
fmv.d.x f17, x8
li x8, 0xa8737096e64fee55
fmv.d.x f18, x8
li x8, 0x5c0b09d9bc99cd85
fmv.d.x f19, x8
li x8, 0x76c411ab6b0750d4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe5c56236bd1d6d0c
sd x10, 0(x9)
li x10, 0x880f48e6cfff6418
sd x10, 8(x9)
li x10, 0xbace5aad4aa32af9
sd x10, 16(x9)
li x10, 0x9c86b63112198c38
sd x10, 24(x9)
li x10, 0x94604851aa0d0e7d
sd x10, 32(x9)
li x10, 0xaa079d4a839c84ef
sd x10, 40(x9)
li x10, 0x1bbc7c1ea0a74e9
sd x10, 48(x9)
li x10, 0x66890d3198afd81c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x66
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x8000000000000000
fmv.d.x f14, x8
li x8, 0xffffffff00000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff7f800001
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x8fffffaf
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x8000000000000000
li x14, 0xffffffff80000000
li x15, 0xffffffff80000011
li x16, 0x7fffffffffffffee
li x17, 0x7fffffffffffffff
li x18, 0x0
li x19, 0x11
li x20, 0x11
fsqrt.s f19, f13, dyn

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
