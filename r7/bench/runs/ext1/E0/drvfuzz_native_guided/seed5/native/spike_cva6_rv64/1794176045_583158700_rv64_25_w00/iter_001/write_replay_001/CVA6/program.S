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
li x13, 0x98033ba3c95dc648
li x14, 0xc7df0782c8177735
li x15, 0x64894ec6b9b4b08c
li x16, 0x8ca134d58f82bdab
li x17, 0xd3a62f7534300062
li x18, 0x2b481378c47e20f4
li x19, 0xc5aeca73a0b51eea
li x20, 0x514d3b3cc289c89
li x8, 0x308087b69054637c
fmv.d.x f13, x8
li x8, 0x9618fcfffef8a999
fmv.d.x f14, x8
li x8, 0xf75d9dcef0fca967
fmv.d.x f15, x8
li x8, 0x73a9673ca89c399d
fmv.d.x f16, x8
li x8, 0x1f81529c81fe8e7c
fmv.d.x f17, x8
li x8, 0xb94a09890603dafd
fmv.d.x f18, x8
li x8, 0x3b0c99d174e716f0
fmv.d.x f19, x8
li x8, 0x15d215d9bc92190c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x220ca07460415afe
sd x10, 0(x9)
li x10, 0xa3a207b1f1821db4
sd x10, 8(x9)
li x10, 0x28e81dadd3f965cf
sd x10, 16(x9)
li x10, 0x96c869859985e291
sd x10, 24(x9)
li x10, 0x132eaebde371d100
sd x10, 32(x9)
li x10, 0x1d05ab1d71ab9678
sd x10, 40(x9)
li x10, 0xf163a76dafd2daf
sd x10, 48(x9)
li x10, 0x7bc92b64fe327e31
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x308087b69054637c
fmv.d.x f13, x8
li x8, 0x3ff0000000000000
fmv.d.x f14, x8
li x8, 0xffffffffcf000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x1f81529c81fe8e7c
fmv.d.x f17, x8
li x8, 0x3ff0000000000000
fmv.d.x f18, x8
li x8, 0x3b0c99d174e716f0
fmv.d.x f19, x8
li x8, 0xffffffff7f800001
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x1
li x14, 0x1
li x15, 0xffffffff80000000
li x16, 0x1
li x17, 0x1
li x18, 0x0
li x19, 0x1
li x20, 0xffffffff80000000
csrrs x15, fflags, x0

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
