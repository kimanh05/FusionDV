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
li x13, 0xc915ce4004d6537d
li x14, 0x863da56dcd3bbdbb
li x15, 0xb756c7553f2a3d77
li x16, 0xfee9426811a27c9c
li x17, 0x9d76fd965f627641
li x18, 0x7e70cae585865763
li x19, 0x68693ac11f5465b1
li x20, 0xcdbc6b8ecc0bc5a
li x8, 0x9fddaaf4bcf2a6e0
fmv.d.x f13, x8
li x8, 0xc66924349e02af5c
fmv.d.x f14, x8
li x8, 0x2f7123e826848416
fmv.d.x f15, x8
li x8, 0x70db7ce5244ef3f3
fmv.d.x f16, x8
li x8, 0x26d7350dbf16d99b
fmv.d.x f17, x8
li x8, 0xfd9d316658952ab7
fmv.d.x f18, x8
li x8, 0x63a2d27a9aa2d269
fmv.d.x f19, x8
li x8, 0xdd9beda30efaedba
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x75f2e0c275d34ac3
sd x10, 0(x9)
li x10, 0x1034b83b844b3f4
sd x10, 8(x9)
li x10, 0x1cd96eb36786c8d
sd x10, 16(x9)
li x10, 0x7e9113e3c0ec7aa
sd x10, 24(x9)
li x10, 0x4097bde2e23eec50
sd x10, 32(x9)
li x10, 0x841aab6e8b5471c4
sd x10, 40(x9)
li x10, 0xdf36c8d1da5e49b5
sd x10, 48(x9)
li x10, 0xa6b0d67a27c250bb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffffb32cef18
fmv.d.x f14, x8
li x8, 0xffffffff7f800001
fmv.d.x f15, x8
li x8, 0x0
fmv.d.x f16, x8
li x8, 0x8000000000000000
fmv.d.x f17, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f18, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x0
li x10, 0x8fffffb4
li x11, 0x8fffffc2
li x12, 0x0
li x13, 0xaaaaaaaaaaaaaaaa
li x14, 0x1
li x15, 0x1
li x16, 0x13
li x17, 0xaaaaaaaaaaaaaaaa
li x18, 0x13
li x19, 0x13
li x20, 0x7fc00000
fsqrt.s f15, f17, dyn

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
