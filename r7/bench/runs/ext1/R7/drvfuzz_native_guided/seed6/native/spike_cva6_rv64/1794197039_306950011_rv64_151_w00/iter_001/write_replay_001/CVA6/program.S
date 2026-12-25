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
li x13, 0x5a056997db94c19
li x14, 0x7f2afb1f0bd25ac8
li x15, 0x66206b711744e7a5
li x16, 0x2c7f9c2e5a363823
li x17, 0x9ec8b30318bdd34
li x18, 0xbd8f8946f660aa35
li x19, 0x1302aaeb9729f7a7
li x20, 0x4ff533665eaa524b
li x8, 0x171b3b6d84633962
fmv.d.x f13, x8
li x8, 0xf1a76cbd46210b4c
fmv.d.x f14, x8
li x8, 0x1db6c7c6a2007b0b
fmv.d.x f15, x8
li x8, 0xac31b6ba74e1b3e5
fmv.d.x f16, x8
li x8, 0xdea57158adeca257
fmv.d.x f17, x8
li x8, 0xa638186586745206
fmv.d.x f18, x8
li x8, 0x4670fe2a0db6ea64
fmv.d.x f19, x8
li x8, 0x2d7cd4073e0ad0a4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3cb8abb4bcc663e6
sd x10, 0(x9)
li x10, 0x4bd51df4d5f869ed
sd x10, 8(x9)
li x10, 0x8522ab3dfd55e703
sd x10, 16(x9)
li x10, 0xef13e08af515078f
sd x10, 24(x9)
li x10, 0x6fd02ba5e0b948dc
sd x10, 32(x9)
li x10, 0x359159cd4f945f83
sd x10, 40(x9)
li x10, 0x4e8a690735d80afe
sd x10, 48(x9)
li x10, 0xb03ce5e58d44822e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0xffffffff80000000
fmv.d.x f13, x8
li x8, 0xffffffff336b6430
fmv.d.x f14, x8
li x8, 0x8000000000000000
fmv.d.x f15, x8
li x8, 0xffffffffbf371165
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xa638186586745206
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x336b6430
li x9, 0x0
li x10, 0x8fffffd9
li x11, 0x8fffffcc
li x12, 0x8fffffde
li x13, 0x11
li x14, 0x11
li x15, 0x8000000000000000
li x16, 0xffffffffffffffff
li x17, 0x11
li x18, 0x200
li x19, 0x3
li x20, 0x0
fdiv.s f13, f16, f14, rdn # Post data-sensitive cleanup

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
