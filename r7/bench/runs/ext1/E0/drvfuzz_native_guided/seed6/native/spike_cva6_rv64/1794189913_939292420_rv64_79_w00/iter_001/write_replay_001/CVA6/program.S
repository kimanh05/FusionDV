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
li x13, 0x81823627fbbbcf6b
li x14, 0x275b95bc684a23f5
li x15, 0x72fc92d27e5ebb5e
li x16, 0x9cffcad6f338011e
li x17, 0x2430e15cd1f3010f
li x18, 0xd039a38be50a1cf5
li x19, 0x288768c520486ac0
li x20, 0x120ba1a86e1286a8
li x8, 0x7a13dd1841057fca
fmv.d.x f13, x8
li x8, 0xea4a06bb3c864a17
fmv.d.x f14, x8
li x8, 0x3fb16be659536447
fmv.d.x f15, x8
li x8, 0x128e5a3fcd3e4722
fmv.d.x f16, x8
li x8, 0x6b76a5e7da4305e5
fmv.d.x f17, x8
li x8, 0xdd98698d9acc3897
fmv.d.x f18, x8
li x8, 0xd64cd89eb6f19c0b
fmv.d.x f19, x8
li x8, 0x67cf6e327efbc207
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcf92b9ed1e81f8b1
sd x10, 0(x9)
li x10, 0xd4a1d50b3bae437e
sd x10, 8(x9)
li x10, 0x12d32942def8bec
sd x10, 16(x9)
li x10, 0x370b446b08c3828d
sd x10, 24(x9)
li x10, 0x486e773410c67d3e
sd x10, 32(x9)
li x10, 0xf534cf479811ef84
sd x10, 40(x9)
li x10, 0x9d6f61fc5fca0bc0
sd x10, 48(x9)
li x10, 0x1404ad17d5cf5e33
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x14
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xfff8000000000000
fmv.d.x f15, x8
li x8, 0x1
fmv.d.x f16, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f17, x8
li x8, 0x0
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffc3
li x12, 0x8fffffdb
li x13, 0x17
li x14, 0xffffffffffffffff
li x15, 0x0
li x16, 0x3
li x17, 0x0
li x18, 0x17
li x19, 0x0
li x20, 0x17
fsqrt.s f20, f16, dyn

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
