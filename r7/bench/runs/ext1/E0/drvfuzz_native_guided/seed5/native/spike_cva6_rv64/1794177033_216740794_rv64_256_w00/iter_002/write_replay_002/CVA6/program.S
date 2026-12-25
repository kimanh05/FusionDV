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
li x13, 0xd3146ba4df90f69c
li x14, 0x5a0e317f2c05c09a
li x15, 0x523945003550f850
li x16, 0x61d2ce644b008645
li x17, 0x52821d1d000b0b8a
li x18, 0x1ab2bd3a80d151f6
li x19, 0x5d176f770b439a12
li x20, 0xe755caffb76e33cd
li x8, 0x20b1cad1847fbbe5
fmv.d.x f13, x8
li x8, 0xac7b4b8bda64857
fmv.d.x f14, x8
li x8, 0x7b1d37d542417cb2
fmv.d.x f15, x8
li x8, 0x6c0fed601dd4611e
fmv.d.x f16, x8
li x8, 0x974ac27eba3e2810
fmv.d.x f17, x8
li x8, 0x5e2e7ed13e3acf75
fmv.d.x f18, x8
li x8, 0xa050733995d626d
fmv.d.x f19, x8
li x8, 0xed5090e49cfaba9c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeff94022806c2467
sd x10, 0(x9)
li x10, 0xdd7c9e06112cb2e
sd x10, 8(x9)
li x10, 0x9c0ad32e424e5f5c
sd x10, 16(x9)
li x10, 0x1babbf76d7074989
sd x10, 24(x9)
li x10, 0xbaebb396e799d3a3
sd x10, 32(x9)
li x10, 0xd88666f9e0a2ef5a
sd x10, 40(x9)
li x10, 0xd8836f4f7d85631b
sd x10, 48(x9)
li x10, 0x4d917d81301f64a9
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x4d
sb x9, 0(x8)
li x8, 0xffffffff7f800001
fmv.d.x f13, x8
li x8, 0xac7b4b8bda64857
fmv.d.x f14, x8
li x8, 0x7b1d37d542417cb2
fmv.d.x f15, x8
li x8, 0x10000000000000
fmv.d.x f16, x8
li x8, 0xffffffff80000000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x7fefffffffffffff
fmv.d.x f19, x8
li x8, 0x43e0000000000000
fmv.d.x f20, x8
li x8, 0x10000000000000
li x9, 0x0
li x10, 0x8fffffaa
li x11, 0x8fffffa9
li x12, 0x8fffffd5
li x13, 0x0
li x14, 0x17
li x15, 0x0
li x16, 0x17
li x17, 0x8000000000000000
li x18, 0x17
li x19, 0x8000000000000000
li x20, 0x11
fdiv.d f16, f19, f16, dyn # Post data-sensitive cleanup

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
