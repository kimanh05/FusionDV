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
li x13, 0xf17f4d6474bac9a5
li x14, 0x303ad6dbfae526fc
li x15, 0x24b524b76f52d5ec
li x16, 0x2a6683a285138222
li x17, 0xb8e100ca54a432e4
li x18, 0x1430e742e498e407
li x19, 0x137972587aa6d97f
li x20, 0xe8ce6eb21252ce6b
li x8, 0x1d2e74c09926de6d
fmv.d.x f13, x8
li x8, 0xd8a3ef59407af77d
fmv.d.x f14, x8
li x8, 0x199f8c3bc38776f4
fmv.d.x f15, x8
li x8, 0x8c22ab393c3d3caa
fmv.d.x f16, x8
li x8, 0xbb53f5df2ffa5ba9
fmv.d.x f17, x8
li x8, 0x7233d800570569a5
fmv.d.x f18, x8
li x8, 0xb5ae6eda174e2020
fmv.d.x f19, x8
li x8, 0xb3f2a4d0d4468257
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x91585d8698b5a5a9
sd x10, 0(x9)
li x10, 0xcc1835ab7e86b7dd
sd x10, 8(x9)
li x10, 0x6a0304bd3b4b5161
sd x10, 16(x9)
li x10, 0xdacf6d04c9a844a8
sd x10, 24(x9)
li x10, 0xcf98399d0723b8fb
sd x10, 32(x9)
li x10, 0xdbd007f83d439709
sd x10, 40(x9)
li x10, 0xda469c0a6a6e64e0
sd x10, 48(x9)
li x10, 0x3c64a6b937daacf2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3c
sb x9, 0(x8)
li x8, 0xffffffff80030453
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff7f800001
fmv.d.x f15, x8
li x8, 0x8c22ab393c3d3caa
fmv.d.x f16, x8
li x8, 0xffffffff69647620
fmv.d.x f17, x8
li x8, 0xffffffff38653cc4
fmv.d.x f18, x8
li x8, 0xffffffff80030453
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffbe
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffbf
li x13, 0x17
li x14, 0x7ffffffc
li x15, 0xffffffffffffffff
li x16, 0x17
li x17, 0x17
li x18, 0x17
li x19, 0x8000000000000000
li x20, 0x17
fdiv.s f19, f18, f17, rdn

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
