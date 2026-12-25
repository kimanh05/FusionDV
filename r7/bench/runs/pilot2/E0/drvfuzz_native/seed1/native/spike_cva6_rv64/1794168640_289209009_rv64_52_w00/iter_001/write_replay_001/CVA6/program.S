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
li x13, 0xe65884133c49831e
li x14, 0x8d643b9c437f400b
li x15, 0x5c1765218462dcd7
li x16, 0x8ceb02e58e66217b
li x17, 0xa923a2560c97954b
li x18, 0x423ff8af59f23f64
li x19, 0xbe6b8194c59171be
li x20, 0xf669b7cb0fd0effd
li x8, 0x246d1ed444250219
fmv.d.x f13, x8
li x8, 0x6488e6c4aa2fdc3b
fmv.d.x f14, x8
li x8, 0xf343a37b956021d3
fmv.d.x f15, x8
li x8, 0x1587cd30872ebfb8
fmv.d.x f16, x8
li x8, 0x64e518fff6e2f954
fmv.d.x f17, x8
li x8, 0x29ce262faaeea289
fmv.d.x f18, x8
li x8, 0x7e76d0849f29ef70
fmv.d.x f19, x8
li x8, 0xc660970a344d0569
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x699692db37033ec0
sd x10, 0(x9)
li x10, 0x84d8215cd95cd4ba
sd x10, 8(x9)
li x10, 0x445aa1f0aacf5d4c
sd x10, 16(x9)
li x10, 0xcbd8a22e95fe0b89
sd x10, 24(x9)
li x10, 0xc934e604e1fc2289
sd x10, 32(x9)
li x10, 0x70ff046a9cb6ac0b
sd x10, 40(x9)
li x10, 0xcaf50ad92ac1f240
sd x10, 48(x9)
li x10, 0xcab4e3667349a4e1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x7ff0000000000001
fmv.d.x f13, x8
li x8, 0x6488e6c4aa2fdc3b
fmv.d.x f14, x8
li x8, 0xf343a37b956021d3
fmv.d.x f15, x8
li x8, 0x1587cd30872ebfb8
fmv.d.x f16, x8
li x8, 0x64e518fff6e2f954
fmv.d.x f17, x8
li x8, 0x29ce262faaeea289
fmv.d.x f18, x8
li x8, 0x7e76d0849f29ef70
fmv.d.x f19, x8
li x8, 0xc660970a344d0569
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xe65884133c49831e
li x14, 0x8d643b9c437f400b
li x15, 0x5c1765218462dcd7
li x16, 0x8ceb02e58e66217b
li x17, 0x100
li x18, 0x0
li x19, 0x0
li x20, 0xf669b7cb0fd0effd
fsqrt.s f13, f13, rtz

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
