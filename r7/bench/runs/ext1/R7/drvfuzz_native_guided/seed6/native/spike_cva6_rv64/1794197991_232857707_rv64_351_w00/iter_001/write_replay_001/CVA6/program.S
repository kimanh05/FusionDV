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
li x13, 0xcc67cb4bcd779569
li x14, 0xa61fc61ec3142886
li x15, 0x8be8f8d36f161f8d
li x16, 0x3da715d7bdd5de03
li x17, 0x8b9e4846e9a6c17d
li x18, 0xe2e81678c0d7ee07
li x19, 0x75061637fc6816fe
li x20, 0x92f56d2e57f724b1
li x8, 0x59457557e1876f99
fmv.d.x f13, x8
li x8, 0xea269e6d5b5107c0
fmv.d.x f14, x8
li x8, 0xe65e92cb6203ea8a
fmv.d.x f15, x8
li x8, 0x5b82144c9d9fb03b
fmv.d.x f16, x8
li x8, 0x1c46c19f6257c754
fmv.d.x f17, x8
li x8, 0x459f12cb745e1986
fmv.d.x f18, x8
li x8, 0x285a1a3ffb7425cd
fmv.d.x f19, x8
li x8, 0x98e5efdb1e74d2ba
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe9e4c0527e49df3c
sd x10, 0(x9)
li x10, 0x47775add4c032f98
sd x10, 8(x9)
li x10, 0xba814e1b3f1f6b79
sd x10, 16(x9)
li x10, 0xf76b836baed62025
sd x10, 24(x9)
li x10, 0x741f3eec0c73cb2
sd x10, 32(x9)
li x10, 0xdf3c64018be0904f
sd x10, 40(x9)
li x10, 0x85ea0a01ca406211
sd x10, 48(x9)
li x10, 0x6feba7d4c7708a24
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x59457557e1876f99
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xe65e92cb6203ea8a
fmv.d.x f15, x8
li x8, 0x5b82144c9d9fb03b
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x459f12cb745e1986
fmv.d.x f18, x8
li x8, 0x285a1a3ffb7425cd
fmv.d.x f19, x8
li x8, 0x98e5efdb1e74d2ba
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xcc67cb4bcd779569
li x14, 0x7fffffff
li x15, 0xf407072c90e9e074
li x16, 0x3da715d7bdd5de03
li x17, 0x1
li x18, 0x7ff0000000000001
li x19, 0x75061637fc6816fe
li x20, 0x11
fsqrt.s f16, f17, rdn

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
