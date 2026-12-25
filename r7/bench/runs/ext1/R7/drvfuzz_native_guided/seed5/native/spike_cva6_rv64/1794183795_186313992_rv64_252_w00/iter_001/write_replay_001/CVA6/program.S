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
li x13, 0x970e1bdcae39af3b
li x14, 0x801846ccac7eaf77
li x15, 0xfbd8e11346136430
li x16, 0xc357c4a6d8c918d8
li x17, 0xbba674c39f3026fb
li x18, 0x47aa912013ab09be
li x19, 0x5b9d15d8cc9480c4
li x20, 0xfda47181b7358042
li x8, 0x24deb20547a7f122
fmv.d.x f13, x8
li x8, 0x79d8efa175d17c2e
fmv.d.x f14, x8
li x8, 0x506527e0b6f1333b
fmv.d.x f15, x8
li x8, 0xac94ff7c6db16c7e
fmv.d.x f16, x8
li x8, 0xcd93287204e43ab4
fmv.d.x f17, x8
li x8, 0x509a44531087f0e8
fmv.d.x f18, x8
li x8, 0xca6ef153d25714eb
fmv.d.x f19, x8
li x8, 0xa4270c22eef2c6d3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xac0b9bd6f59218a8
sd x10, 0(x9)
li x10, 0x430dded3d2b13639
sd x10, 8(x9)
li x10, 0xcc0d0c8a43f9e870
sd x10, 16(x9)
li x10, 0xcf8c55347c177ae0
sd x10, 24(x9)
li x10, 0x94861e60bac65963
sd x10, 32(x9)
li x10, 0xec580bc4221b9800
sd x10, 40(x9)
li x10, 0x1f65f4619d281264
sd x10, 48(x9)
li x10, 0x599294e7ce847c3e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x59
sb x9, 0(x8)
li x8, 0x24deb20547a7f122
fmv.d.x f13, x8
li x8, 0x79d8efa175d17c2e
fmv.d.x f14, x8
li x8, 0xffffffff4cd821b9
fmv.d.x f15, x8
li x8, 0xffffffff6c1005b7
fmv.d.x f16, x8
li x8, 0xffffffffc0b9c5ea
fmv.d.x f17, x8
li x8, 0x509a44531087f0e8
fmv.d.x f18, x8
li x8, 0xca6ef153d25714eb
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x6c1005b7
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0xffffffffffffffff
li x15, 0x8000000000000000
li x16, 0x0
li x17, 0xfffffffffffffffe
li x18, 0x0
li x19, 0x5b9d15d8cc9480c4
li x20, 0xffffffffffffffff
fdiv.s f13, f17, f16, rdn # Post data-sensitive cleanup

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
