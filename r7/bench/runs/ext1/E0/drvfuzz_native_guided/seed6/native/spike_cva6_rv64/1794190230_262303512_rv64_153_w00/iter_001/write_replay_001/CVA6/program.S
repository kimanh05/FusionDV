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
li x13, 0xaaac6457ac3d161f
li x14, 0x16b33c1061cce28f
li x15, 0x5fecb14f1e02ed34
li x16, 0xae51ab3216bfea29
li x17, 0x1a9559b45c22124f
li x18, 0xce15269b534207cb
li x19, 0x9564844a6d62025
li x20, 0x77f7fc8d4b0dc3b5
li x8, 0x1e8a8cd169a05976
fmv.d.x f13, x8
li x8, 0x5c696c9c1b29d9b4
fmv.d.x f14, x8
li x8, 0xfd3fc870cce02b4f
fmv.d.x f15, x8
li x8, 0x4e5f72fb25ef07d4
fmv.d.x f16, x8
li x8, 0x1e446511ea82229d
fmv.d.x f17, x8
li x8, 0x684b995f960b7be2
fmv.d.x f18, x8
li x8, 0xfb9cb84c8de102a7
fmv.d.x f19, x8
li x8, 0x8d3d0547a599df61
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3c764a1b1f89c7d1
sd x10, 0(x9)
li x10, 0xd77816d97e821bec
sd x10, 8(x9)
li x10, 0x48459ed8c3d94467
sd x10, 16(x9)
li x10, 0x496f9b0fcb5b03f1
sd x10, 24(x9)
li x10, 0x507ecdfd71be7396
sd x10, 32(x9)
li x10, 0x2fa54dc91b0832f4
sd x10, 40(x9)
li x10, 0x58ad469234996d99
sd x10, 48(x9)
li x10, 0x27a4720c8fac9cd7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x27
sb x9, 0(x8)
li x8, 0xffffffffe90cffce
fmv.d.x f13, x8
li x8, 0x491169b068c453d9
fmv.d.x f14, x8
li x8, 0xffffffffcb275540
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff00fffffe
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0xffffffff007fffff
fmv.d.x f20, x8
li x8, 0xe90cffce
li x9, 0x8fffffbb
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffbf
li x13, 0x13
li x14, 0x13
li x15, 0xffffffffffffffff
li x16, 0x13
li x17, 0x13e93ab5b627
li x18, 0x13
li x19, 0x13
li x20, 0x0
fdiv.s f16, f15, f13, rdn # Post data-sensitive cleanup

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
