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
li x13, 0xdfdfe021d5c303c6
li x14, 0x80ea73653fff123
li x15, 0x104b71a40cd68281
li x16, 0x5934890857caf3cf
li x17, 0x2591a33c2440b681
li x18, 0x90461025d077b225
li x19, 0x5ef129a2fce2a219
li x20, 0x36b0543b576f8f5d
li x8, 0x2f58a5337f909e80
fmv.d.x f13, x8
li x8, 0x440554924163d8ce
fmv.d.x f14, x8
li x8, 0x19ad216bb7f81be4
fmv.d.x f15, x8
li x8, 0x8ffd78d2264c87ba
fmv.d.x f16, x8
li x8, 0x2cfc4341b7b20d4c
fmv.d.x f17, x8
li x8, 0x10b6a19494bceae7
fmv.d.x f18, x8
li x8, 0x303942e0adb5eca7
fmv.d.x f19, x8
li x8, 0x289ebd3fa34aac7e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5614b8cd44a07a97
sd x10, 0(x9)
li x10, 0x1c96f11a1b6dbbe9
sd x10, 8(x9)
li x10, 0x65f708ac7ca20549
sd x10, 16(x9)
li x10, 0x3f6c233f8a430023
sd x10, 24(x9)
li x10, 0x6a356452f8ede2f0
sd x10, 32(x9)
li x10, 0x6fe6434a7bdf458a
sd x10, 40(x9)
li x10, 0xfc2fa85e0e587ca3
sd x10, 48(x9)
li x10, 0xceae68f984949a6f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0xdba81adc1f8aa184
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x19ad216bb7f81be4
fmv.d.x f15, x8
li x8, 0xe87fcc7812252161
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff5f000000
fmv.d.x f18, x8
li x8, 0x303942e0adb5eca7
fmv.d.x f19, x8
li x8, 0x289ebd3fa34aac7e
fmv.d.x f20, x8
li x8, 0xe87fcc7812252161
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xdfdfe021d5c303c6
li x14, 0x7fffffffffffffff
li x15, 0x11
li x16, 0x5934890857caf3cf
li x17, 0x1
li x18, 0x7ff0000000000001
li x19, 0x5ef129a2fce2a219
li x20, 0x11
fdiv.d f13, f13, f16, rmm # Post data-sensitive cleanup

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
