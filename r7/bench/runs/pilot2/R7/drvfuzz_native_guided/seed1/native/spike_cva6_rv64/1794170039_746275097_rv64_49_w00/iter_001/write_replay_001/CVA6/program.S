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
li x13, 0x5485ba26013bff51
li x14, 0x186656273f8264fa
li x15, 0x72404cfe0c8032b6
li x16, 0x14d11c37f799befa
li x17, 0x138183af91e6357f
li x18, 0x94e7ef16a218b8f7
li x19, 0xd42d1f0e18384ec
li x20, 0xb9a5f62805921fbf
li x8, 0x6fbfc82047d1bc56
fmv.d.x f13, x8
li x8, 0xf33aad2fcc22c05
fmv.d.x f14, x8
li x8, 0x32104d44a27bd29c
fmv.d.x f15, x8
li x8, 0x84c640411d5f6c47
fmv.d.x f16, x8
li x8, 0x5e2b176de419e22c
fmv.d.x f17, x8
li x8, 0x7f703f4b9c7d2120
fmv.d.x f18, x8
li x8, 0xda8b9f69fe009c87
fmv.d.x f19, x8
li x8, 0x7443587ecdcd9eb3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xacf4224ff1286f7a
sd x10, 0(x9)
li x10, 0xe5551cf9532f3049
sd x10, 8(x9)
li x10, 0xafea973a1d27b87
sd x10, 16(x9)
li x10, 0xcad1d4bb9f19f0a3
sd x10, 24(x9)
li x10, 0xbdc1fadd77fabc24
sd x10, 32(x9)
li x10, 0x9cd92ea56ef5816
sd x10, 40(x9)
li x10, 0xafebd2467ccd138b
sd x10, 48(x9)
li x10, 0x8ebfd5553721f85e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x1
fmv.d.x f13, x8
li x8, 0x7ff0000000000001
fmv.d.x f14, x8
li x8, 0x3ff0000000000000
fmv.d.x f15, x8
li x8, 0xfffffffffffff
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x3ff0000000000000
fmv.d.x f18, x8
li x8, 0x0
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffbe
li x12, 0x8fffffb0
li x13, 0x0
li x14, 0x11
li x15, 0x0
li x16, 0xffffffff8000052d
li x17, 0xaaaaaaaaaaaaaaba
li x18, 0x582
li x19, 0x10
li x20, 0x10
fsqrt.s f20, f15, rne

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
