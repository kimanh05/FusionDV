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
li x13, 0x9b120bac80f47a2e
li x14, 0x9a4775f096b9a381
li x15, 0x5952d1bded1c668b
li x16, 0x4c9c548cbd40e68b
li x17, 0x71f1c6da9a38577
li x18, 0xef97d0e6ac53311c
li x19, 0xa680c07fc93bf8c5
li x20, 0x9be0b1f0bc8969c9
li x8, 0xa9d7fcf265bb8fb4
fmv.d.x f13, x8
li x8, 0x1e5647588d79fb5d
fmv.d.x f14, x8
li x8, 0x8439d77cd6f5b44
fmv.d.x f15, x8
li x8, 0xc5cd1993d449eda3
fmv.d.x f16, x8
li x8, 0x16df6fbc7bb050f0
fmv.d.x f17, x8
li x8, 0x42b64ca0dbd18dcb
fmv.d.x f18, x8
li x8, 0xcd1ee6af35d9a8d2
fmv.d.x f19, x8
li x8, 0x74c80df2131ddf97
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x79fe88b783474e75
sd x10, 0(x9)
li x10, 0xf7b2cf7a11987c08
sd x10, 8(x9)
li x10, 0x9c934752e4038013
sd x10, 16(x9)
li x10, 0xdb809f27aa2a9318
sd x10, 24(x9)
li x10, 0x35ef7c5d636844ff
sd x10, 32(x9)
li x10, 0x38a6001f4a576927
sd x10, 40(x9)
li x10, 0xbdfeb246e079fad6
sd x10, 48(x9)
li x10, 0x363639e8e54ff45
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x8000000000000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffff80000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff4eaaaaaa
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffb1
li x10, 0x8fffffe0
li x11, 0x8fffffc9
li x12, 0x8fffffb1
li x13, 0xf0f0f0f07b8e67f
li x14, 0x11
li x15, 0x0
li x16, 0x11
li x17, 0x11
li x18, 0xfffffffffffe9000
li x19, 0x0
li x20, 0x7fffffff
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
