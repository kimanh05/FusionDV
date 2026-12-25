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
li x13, 0x98ddbb8fac7fd2ee
li x14, 0x447552b6cbe982e3
li x15, 0x3f4f614b226b2b28
li x16, 0xe00bd9d75e6f031a
li x17, 0xabe9e55436567d43
li x18, 0xdda483c8d79f685e
li x19, 0xd473d809d468e450
li x20, 0xb988c1adbd0305a1
li x8, 0xbcae50650d0e7cfd
fmv.d.x f13, x8
li x8, 0x9ea3aa11d7800552
fmv.d.x f14, x8
li x8, 0x8d66a641312c55a1
fmv.d.x f15, x8
li x8, 0xcad39c6a338a725e
fmv.d.x f16, x8
li x8, 0xa0a436acb8fa8a3e
fmv.d.x f17, x8
li x8, 0x7c1b9c27755b75df
fmv.d.x f18, x8
li x8, 0xa4bba55e787344f5
fmv.d.x f19, x8
li x8, 0xa99dcd7bbbbee6e8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xaf862d173b5131f1
sd x10, 0(x9)
li x10, 0xf3d4e5a7a3c00c04
sd x10, 8(x9)
li x10, 0x44591520a7dca0b4
sd x10, 16(x9)
li x10, 0xbb4edd6a958d1ce5
sd x10, 24(x9)
li x10, 0x1cbb2d4b3b8888bb
sd x10, 32(x9)
li x10, 0x8172ea3f0797bea1
sd x10, 40(x9)
li x10, 0xd1f2b115cbb70ccd
sd x10, 48(x9)
li x10, 0xc578a2012452343a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0xffffffff7f800001
fmv.d.x f13, x8
li x8, 0x95ebd2bf49bce07d
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xa4bba55e787344f5
fmv.d.x f19, x8
li x8, 0xc9840bd1a8d52e0f
fmv.d.x f20, x8
li x8, 0x95ebd2bf49bce07d
li x9, 0x0
li x10, 0x8fffffaf
li x11, 0x8fffffd4
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0xfffffffffffffffc
li x15, 0xffffffffbd0305a1
li x16, 0x13
li x17, 0xfffffffffffffffc
li x18, 0x0
li x19, 0x1
li x20, 0xb988c1adbd0305a1
fdiv.d f13, f20, f14, dyn # Post data-sensitive cleanup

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
