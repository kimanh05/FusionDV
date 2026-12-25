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
li x13, 0x7651a3f4f800ab52
li x14, 0x335d8b02e651eece
li x15, 0x460c1588a5e83587
li x16, 0x9471c9ddbdb64338
li x17, 0x2f822501c067c8d0
li x18, 0x14389bbd67a9a419
li x19, 0x56c6e01c7508daba
li x20, 0x80b95d0c918be08e
li x8, 0x8a56f0ff6b7140c0
fmv.d.x f13, x8
li x8, 0x2221ac714dfdb322
fmv.d.x f14, x8
li x8, 0x174bcc8b0fd06dc9
fmv.d.x f15, x8
li x8, 0xd9a0b3094e18c6b
fmv.d.x f16, x8
li x8, 0xf3935600b9f3265c
fmv.d.x f17, x8
li x8, 0x9ede86c272394555
fmv.d.x f18, x8
li x8, 0x7906a276017b222d
fmv.d.x f19, x8
li x8, 0x40912c965ac710b7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x353b485477743aa9
sd x10, 0(x9)
li x10, 0x4ec62d04a736f518
sd x10, 8(x9)
li x10, 0x8db836f95fb0253c
sd x10, 16(x9)
li x10, 0x3e290d9c876d7e70
sd x10, 24(x9)
li x10, 0x1c59383064bdb318
sd x10, 32(x9)
li x10, 0xeda7feaa0586e465
sd x10, 40(x9)
li x10, 0x3fa94b84e428e8bc
sd x10, 48(x9)
li x10, 0x6abb19178b34d52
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
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x6
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff5cc73d9a
fmv.d.x f14, x8
li x8, 0xffffffff71862a9f
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0xb9e2534cb86c5dce
fmv.d.x f17, x8
li x8, 0xffffffffffc00000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0x255e3af3b62fdada
fmv.d.x f20, x8
li x8, 0x5cc73d9a
li x9, 0x8fffffb8
li x10, 0x8fffffab
li x11, 0x0
li x12, 0x8fffffb2
li x13, 0xfffffffffc000000
li x14, 0x0
li x15, 0x13
li x16, 0x0
li x17, 0x13
li x18, 0xfffffffffc000000
li x19, 0x0
li x20, 0xffffffffffffffee
fdiv.s f17, f15, f14, rup # Post data-sensitive cleanup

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
