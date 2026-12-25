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
li x13, 0x8e9a8a9bdc2ed0
li x14, 0x6fe0deee9722ffbe
li x15, 0x522d8454972b511a
li x16, 0xb8c421daec5a405e
li x17, 0x60aa37452ba67f0a
li x18, 0x3e96f241c3ccef40
li x19, 0x8f383272cbe27a3e
li x20, 0x6322178f81ef1995
li x8, 0x181c7303cefada31
fmv.d.x f13, x8
li x8, 0xd1fb8c828d92fb28
fmv.d.x f14, x8
li x8, 0xaa0f81bf01dff4c1
fmv.d.x f15, x8
li x8, 0x850a2cf4efa8fbb6
fmv.d.x f16, x8
li x8, 0xf640899c9534b360
fmv.d.x f17, x8
li x8, 0x24c20abdd4482901
fmv.d.x f18, x8
li x8, 0x89f4a66983cebc4a
fmv.d.x f19, x8
li x8, 0xe3551d8f72ff147e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xce84d666a4e128f5
sd x10, 0(x9)
li x10, 0xcabca6b4e9b553a3
sd x10, 8(x9)
li x10, 0xf3eeaf4ee5df24ec
sd x10, 16(x9)
li x10, 0xc780150f2e2c0bcf
sd x10, 24(x9)
li x10, 0xc3d28f9780a17713
sd x10, 32(x9)
li x10, 0xfeb93d8a6d7d74ba
sd x10, 40(x9)
li x10, 0x4683ca8a777a2379
sd x10, 48(x9)
li x10, 0xa1f6a7bda82abef5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x1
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
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x7ff0000000000001
fmv.d.x f13, x8
li x8, 0xffffffff00000000
fmv.d.x f14, x8
li x8, 0xffffffff80000000
fmv.d.x f15, x8
li x8, 0xffffffff00000000
fmv.d.x f16, x8
li x8, 0xffffffff00000000
fmv.d.x f17, x8
li x8, 0x9a55666372cc6a78
fmv.d.x f18, x8
li x8, 0x51eb26f630780c90
fmv.d.x f19, x8
li x8, 0x41e8799de8000000
fmv.d.x f20, x8
li x8, 0x51eb26f630780c90
li x9, 0x8fffffbe
li x10, 0x8fffffa8
li x11, 0x0
li x12, 0x8fffffc5
li x13, 0x11
li x14, 0xaaaaaaaaaaaaaaaa
li x15, 0xfffffffffffffff0
li x16, 0xfffffffffffffffd
li x17, 0xffffffffffffffff
li x18, 0x0
li x19, 0x11
li x20, 0x11
fdiv.d f18, f18, f19, rdn # Post data-sensitive cleanup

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
