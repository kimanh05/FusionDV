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
li x13, 0x39e3b72ad6783e83
li x14, 0x74ae8a6a9ee4891d
li x15, 0xddae3bab8498143c
li x16, 0xad8bac7b66a646e
li x17, 0x9a4a3255a7936339
li x18, 0x8be35a3edcf42224
li x19, 0x620481fcb70bb6e1
li x20, 0x5e29fd44d1973c68
li x8, 0x7e59832dc3e92dcc
fmv.d.x f13, x8
li x8, 0xf2b9f82b1a6114fa
fmv.d.x f14, x8
li x8, 0xf8cfdaa179a63612
fmv.d.x f15, x8
li x8, 0x53d37dea54ff73e5
fmv.d.x f16, x8
li x8, 0x57db285b55ff15f
fmv.d.x f17, x8
li x8, 0x87e07e3cda691066
fmv.d.x f18, x8
li x8, 0xc6b46c484363f261
fmv.d.x f19, x8
li x8, 0x4e87165abb598820
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x62f30b3f47ccf91b
sd x10, 0(x9)
li x10, 0xa63ef1d05525973e
sd x10, 8(x9)
li x10, 0x15a549036cca797f
sd x10, 16(x9)
li x10, 0xcfca21b61dce06b2
sd x10, 24(x9)
li x10, 0x54112779c8d87882
sd x10, 32(x9)
li x10, 0x534ae31e4853c252
sd x10, 40(x9)
li x10, 0x727230bd7be0b230
sd x10, 48(x9)
li x10, 0x82ed7a07f5ea4f0f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0xffffffff007fffff
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xf8cfdaa179a63612
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0xffffffff007ffffe
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xc6b46c484363f261
fmv.d.x f19, x8
li x8, 0xfff0000000000000
fmv.d.x f20, x8
li x8, 0x8fffffcd
li x9, 0x8fffffa8
li x10, 0x0
li x11, 0x8fffffd3
li x12, 0x0
li x13, 0x11
li x14, 0x6
li x15, 0x11
li x16, 0x11
li x17, 0x79a63612
li x18, 0x11
li x19, 0x11
li x20, 0x11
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
