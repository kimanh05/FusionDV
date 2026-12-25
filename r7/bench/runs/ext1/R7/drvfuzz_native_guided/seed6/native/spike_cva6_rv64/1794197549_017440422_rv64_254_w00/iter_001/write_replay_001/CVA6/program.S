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
li x13, 0xd3ec2d57beb225f2
li x14, 0x23275debc902f6c
li x15, 0x932b3f525369f592
li x16, 0x2e24a9b1bbda3b6e
li x17, 0xbfb0e529386dabb
li x18, 0x6fb8511d1e35e220
li x19, 0x6c772cfb820c63b3
li x20, 0x288868eea4b781
li x8, 0x2d790afead5fb1f6
fmv.d.x f13, x8
li x8, 0xec0901c83da264f6
fmv.d.x f14, x8
li x8, 0x38f4db601c956385
fmv.d.x f15, x8
li x8, 0xdcc7db4820e60405
fmv.d.x f16, x8
li x8, 0x5de337f1b1398627
fmv.d.x f17, x8
li x8, 0xd30aff2abcfaa9d4
fmv.d.x f18, x8
li x8, 0xfb1531686010c4d
fmv.d.x f19, x8
li x8, 0x2d21f2d5add87619
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95606d1b56c21f09
sd x10, 0(x9)
li x10, 0x15bf5c5e288367df
sd x10, 8(x9)
li x10, 0x2a6d4866ce2ab3c1
sd x10, 16(x9)
li x10, 0xcc5d831eace76db1
sd x10, 24(x9)
li x10, 0x2ad4b45867196d37
sd x10, 32(x9)
li x10, 0x2838de8807ef16f0
sd x10, 40(x9)
li x10, 0xe6ef50178f3e3e4e
sd x10, 48(x9)
li x10, 0x9163adc44eceac50
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x11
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
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0xffffffffffffffff
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff00000011
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x8fffffd0
li x9, 0x8fffffd9
li x10, 0x8fffffb9
li x11, 0x8fffffab
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x0
li x15, 0x5555555555555555
li x16, 0x7fffffffffffffff
li x17, 0xffffffffffffffff
li x18, 0x11
li x19, 0x8000000000000000
li x20, 0x7fffff
fsqrt.s f17, f14, dyn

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
