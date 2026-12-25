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
li x13, 0x29d85436d666206a
li x14, 0x3d2f436bac9e6e6
li x15, 0xa76cbcae405e9e58
li x16, 0xedf7904fe7c9df0
li x17, 0xc3a5220d1fe87b99
li x18, 0x194a05bc69595523
li x19, 0xcd60996b925926e6
li x20, 0x7014da13def97a9f
li x8, 0x3893738621e00b09
fmv.d.x f13, x8
li x8, 0x4bb23dbd42ad1ac5
fmv.d.x f14, x8
li x8, 0xcb0ff33834767fd9
fmv.d.x f15, x8
li x8, 0xd612529cc0be71c2
fmv.d.x f16, x8
li x8, 0x8ab70b08718b124d
fmv.d.x f17, x8
li x8, 0x349bad3d61896137
fmv.d.x f18, x8
li x8, 0x7f822481b73cd2fe
fmv.d.x f19, x8
li x8, 0xdac58b328ce4479a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x48d31d9524394162
sd x10, 0(x9)
li x10, 0xb4130d1db6876411
sd x10, 8(x9)
li x10, 0xbbd3464517eddc17
sd x10, 16(x9)
li x10, 0xf9d3c58650068eb6
sd x10, 24(x9)
li x10, 0xa56f201d6b680133
sd x10, 32(x9)
li x10, 0x8153ff8f64cf8d5f
sd x10, 40(x9)
li x10, 0xec46ec4b214e2ffb
sd x10, 48(x9)
li x10, 0xedc680e2e7ec2bec
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0xffffffff4a192b1c
fmv.d.x f13, x8
li x8, 0x7ff0000000000001
fmv.d.x f14, x8
li x8, 0xffffffff597f3c3c
fmv.d.x f15, x8
li x8, 0x7fefffffffffffff
fmv.d.x f16, x8
li x8, 0xffffffffcdcdd98a
fmv.d.x f17, x8
li x8, 0x0
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0xcdcdd98a
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x17
li x15, 0x17
li x16, 0x1
li x17, 0x17
li x18, 0x17
li x19, 0x1
li x20, 0x7014da13def97a9f
fdiv.s f15, f15, f17, rdn # Post data-sensitive cleanup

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
