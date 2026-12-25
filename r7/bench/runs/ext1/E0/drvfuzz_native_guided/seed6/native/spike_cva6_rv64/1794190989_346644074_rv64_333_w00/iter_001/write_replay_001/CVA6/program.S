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
li x13, 0xcb3a838c420d4582
li x14, 0x8ac1afcae47a30a2
li x15, 0xdcda9bb157d463fc
li x16, 0x700de43d11732c35
li x17, 0xcc4550ac1337f147
li x18, 0x605d326120371321
li x19, 0x12a99289f06ef8e2
li x20, 0xf904c1894897191f
li x8, 0x7c1bf508809fbb53
fmv.d.x f13, x8
li x8, 0x5a3060eb9ea7419b
fmv.d.x f14, x8
li x8, 0x9be53452618ec95a
fmv.d.x f15, x8
li x8, 0xf7224e279e793e6c
fmv.d.x f16, x8
li x8, 0xb1e0a5fbb4ebc328
fmv.d.x f17, x8
li x8, 0x9e01e9b9664fe31d
fmv.d.x f18, x8
li x8, 0x15601b141a5eb30e
fmv.d.x f19, x8
li x8, 0x39ceef3db8971214
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3d6a47f977f6a3ff
sd x10, 0(x9)
li x10, 0x21f000c481f1638a
sd x10, 8(x9)
li x10, 0xb69d80dbc737d02d
sd x10, 16(x9)
li x10, 0x401633928e306020
sd x10, 24(x9)
li x10, 0x4d1c94a80efcb73b
sd x10, 32(x9)
li x10, 0x13d49d350d8d259b
sd x10, 40(x9)
li x10, 0xa7647e0a11dcf0b7
sd x10, 48(x9)
li x10, 0x985b97a008d16773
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
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff007fffff
fmv.d.x f15, x8
li x8, 0xffffffff7f800001
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff00000001
fmv.d.x f18, x8
li x8, 0xffffffff007fffff
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffae
li x10, 0x8fffffb2
li x11, 0x8fffffb8
li x12, 0x8fffffac
li x13, 0x0
li x14, 0x7fffffffffffffff
li x15, 0xfffffffffffffff8
li x16, 0xffffffffffffffff
li x17, 0x13
li x18, 0x0
li x19, 0xffffffffffffffff
li x20, 0x13
fsqrt.s f15, f15, rdn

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
