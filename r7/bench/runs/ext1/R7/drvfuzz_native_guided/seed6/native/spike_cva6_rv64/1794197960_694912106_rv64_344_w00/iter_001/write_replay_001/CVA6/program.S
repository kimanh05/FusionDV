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
li x13, 0x5b0042c11a2dff2a
li x14, 0xbada5f613fc9622c
li x15, 0xa831c6f91c5ec37
li x16, 0x234e8b5cb632f5c3
li x17, 0xcf896a76629649af
li x18, 0x317d740739768d3e
li x19, 0xf9151b9b70cb96c8
li x20, 0x5feaf8aec1db2147
li x8, 0x54c320b2434006ef
fmv.d.x f13, x8
li x8, 0x426714a09e4d4e56
fmv.d.x f14, x8
li x8, 0x7f3e949e3ed2fde2
fmv.d.x f15, x8
li x8, 0x8257ff9cf4dfa4bc
fmv.d.x f16, x8
li x8, 0x6a42bba0e97e7c3e
fmv.d.x f17, x8
li x8, 0x1ffdbea9b2763495
fmv.d.x f18, x8
li x8, 0x60762135998a55cf
fmv.d.x f19, x8
li x8, 0x8ac3626e7379198d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb59c06d6f2435ba2
sd x10, 0(x9)
li x10, 0x19ace212f9093bf9
sd x10, 8(x9)
li x10, 0xa793cf4160ab9402
sd x10, 16(x9)
li x10, 0x6899704980744fad
sd x10, 24(x9)
li x10, 0xd5d8cb98e87e87c8
sd x10, 32(x9)
li x10, 0xa8e0b0795b047a3
sd x10, 40(x9)
li x10, 0x80974ec483247693
sd x10, 48(x9)
li x10, 0x4b131d5c16b540b5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x54c320b2434006ef
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffff48a3ec7c
fmv.d.x f15, x8
li x8, 0xffffffff78b62a23
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x1ffdbea9b2763495
fmv.d.x f18, x8
li x8, 0x60762135998a55cf
fmv.d.x f19, x8
li x8, 0x8ac3626e7379198d
fmv.d.x f20, x8
li x8, 0x78b62a23
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x5555555555555555
li x14, 0x5
li x15, 0x1031ea36bb5783ef
li x16, 0x13000
li x17, 0xffffffff8d16ff8e
li x18, 0x0
li x19, 0x11
li x20, 0x11
fdiv.s f13, f15, f16, rup # Post data-sensitive cleanup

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
