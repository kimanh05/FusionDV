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
li x13, 0x2e62b406057d293a
li x14, 0x2f76ec78cae9a01d
li x15, 0x533bbe6905f9e36
li x16, 0xfcb411fe93f36b41
li x17, 0x2015138bad934842
li x18, 0x901c3a64340a8a61
li x19, 0xff6ad9c7a50778ac
li x20, 0xc021c9e9d6616649
li x8, 0xf947234599b6d8a5
fmv.d.x f13, x8
li x8, 0x23969096226cbed0
fmv.d.x f14, x8
li x8, 0xd604aaa6ed2518f9
fmv.d.x f15, x8
li x8, 0x6ee12bcd9ede45f4
fmv.d.x f16, x8
li x8, 0x5b6923a681e3cae0
fmv.d.x f17, x8
li x8, 0xf993b258d12bd3e7
fmv.d.x f18, x8
li x8, 0x7d3e6048261f59a1
fmv.d.x f19, x8
li x8, 0xec8d9c7d590a07bb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5abe69f53baecd0b
sd x10, 0(x9)
li x10, 0xe4d7a5470f92f68c
sd x10, 8(x9)
li x10, 0xc6731a3ec6abf83b
sd x10, 16(x9)
li x10, 0xdf28f66f02ef185f
sd x10, 24(x9)
li x10, 0x45e5d13f185cdba3
sd x10, 32(x9)
li x10, 0x3e9ec574fd464d5d
sd x10, 40(x9)
li x10, 0x149e293901b97122
sd x10, 48(x9)
li x10, 0x14099c39ef9809c2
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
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
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x14
sb x9, 0(x8)
li x8, 0xffffffff007fffff
fmv.d.x f13, x8
li x8, 0xffffffff7f800001
fmv.d.x f14, x8
li x8, 0xffffffff007fffff
fmv.d.x f15, x8
li x8, 0xffffffff00000001
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff00000001
fmv.d.x f19, x8
li x8, 0xec8d9c7d590a07bb
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x8fffffb9
li x11, 0x8fffffb0
li x12, 0x8fffffd6
li x13, 0x11
li x14, 0x1
li x15, 0x0
li x16, 0x11
li x17, 0x8000000000000000
li x18, 0xffffffffffffffff
li x19, 0x0
li x20, 0x11
fdiv.s f14, f19, f20, rup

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
