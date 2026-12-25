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
li x13, 0x45adb0cd7fc1128a
li x14, 0x689afd057894daeb
li x15, 0x246960aa217d3940
li x16, 0x464699b1ad3b79a2
li x17, 0x3b760df06631ff0e
li x18, 0x369d308032b94cc3
li x19, 0x7779aea40d4dda41
li x20, 0xe683e068f0ff47f2
li x8, 0x7ecae38357fcccc2
fmv.d.x f13, x8
li x8, 0x16626b420576511e
fmv.d.x f14, x8
li x8, 0x180d4cd8cce16c7d
fmv.d.x f15, x8
li x8, 0x85fbea68a04a15a
fmv.d.x f16, x8
li x8, 0xca989c60afb0bafc
fmv.d.x f17, x8
li x8, 0x93738dfd2bc3a626
fmv.d.x f18, x8
li x8, 0x42e23f20d204b407
fmv.d.x f19, x8
li x8, 0x541d181be8e05eae
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x70737556212ac764
sd x10, 0(x9)
li x10, 0x9775dfcd2ea226e6
sd x10, 8(x9)
li x10, 0xefccf170b22bf196
sd x10, 16(x9)
li x10, 0xc8204eecacb1a47d
sd x10, 24(x9)
li x10, 0xcbef13b6cc2dcb63
sd x10, 32(x9)
li x10, 0x7d1e91690b7f35d7
sd x10, 40(x9)
li x10, 0x2ce80d1676dbb43f
sd x10, 48(x9)
li x10, 0xa8b024e4ddf14b39
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x7ecae38357fcccc2
fmv.d.x f13, x8
li x8, 0x16626b420576511e
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x85fbea68a04a15a
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x16626b420576511e
fmv.d.x f19, x8
li x8, 0x5555555555555555
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffb3
li x13, 0xffffffff80000000
li x14, 0x1
li x15, 0xffffffff80000000
li x16, 0x10
li x17, 0x100000000
li x18, 0x10
li x19, 0x10
li x20, 0x10
fsqrt.s f13, f13, rne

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
