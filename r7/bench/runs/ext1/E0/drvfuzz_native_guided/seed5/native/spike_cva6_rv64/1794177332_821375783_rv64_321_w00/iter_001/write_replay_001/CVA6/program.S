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
li x13, 0xfdf50d40a0cc9a7d
li x14, 0x6bac5eb0554b1fcd
li x15, 0x31d7995b457636b1
li x16, 0x24df2462eead0725
li x17, 0x274e236d810319ca
li x18, 0xd877ce287958f8a3
li x19, 0xcbaf125f8ab0242b
li x20, 0x47c7e054daeca0
li x8, 0x265b1703d9ca8167
fmv.d.x f13, x8
li x8, 0x77686947df1fa659
fmv.d.x f14, x8
li x8, 0x9ca76bf7848ede41
fmv.d.x f15, x8
li x8, 0xe69aad264efc0bff
fmv.d.x f16, x8
li x8, 0xcf1e0f6610040d58
fmv.d.x f17, x8
li x8, 0xa2464190a59a19b3
fmv.d.x f18, x8
li x8, 0x244dbaa3c35de168
fmv.d.x f19, x8
li x8, 0x90ecbf0e3b804a5d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x30d0f5f0abf8bd0b
sd x10, 0(x9)
li x10, 0x5bbc4e59ebb7f796
sd x10, 8(x9)
li x10, 0x98c0aaca25c4039a
sd x10, 16(x9)
li x10, 0xd975813b59f19d04
sd x10, 24(x9)
li x10, 0x7b0db152cdbf9e11
sd x10, 32(x9)
li x10, 0x70879d468285bbd1
sd x10, 40(x9)
li x10, 0x44479099db9e7f35
sd x10, 48(x9)
li x10, 0xcd770cf0b6c2e9fa
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0xffffffff00000001
fmv.d.x f13, x8
li x8, 0xffffffff1a3504f3
fmv.d.x f14, x8
li x8, 0x9ca76bf7848ede41
fmv.d.x f15, x8
li x8, 0xffffffff80000001
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffff7f800001
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff00000001
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffb4
li x12, 0x0
li x13, 0x0
li x14, 0x690
li x15, 0x10
li x16, 0xfffffffffffffff0
li x17, 0xffffffffffffffff
li x18, 0x7fffffffffffffff
li x19, 0x11
li x20, 0x11
fdiv.s f19, f15, f16, dyn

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
