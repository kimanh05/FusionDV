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
li x13, 0x8f9cae537df8b719
li x14, 0xcb0d95cde562828f
li x15, 0xfef6cdbd6c98940d
li x16, 0xa83e254a94e87e04
li x17, 0x9adfff1f9f746159
li x18, 0x85a46d6addd45d9e
li x19, 0x9dd5c2764b101a7
li x20, 0x68cf7e02ade8316e
li x8, 0x63012cef42469f64
fmv.d.x f13, x8
li x8, 0x88091176eede05d4
fmv.d.x f14, x8
li x8, 0x8f0b3d851e6c2ac6
fmv.d.x f15, x8
li x8, 0x719523d3663281ab
fmv.d.x f16, x8
li x8, 0xd0cf42e96be87ce5
fmv.d.x f17, x8
li x8, 0x18348dee1db13de7
fmv.d.x f18, x8
li x8, 0x6944a31e897baa93
fmv.d.x f19, x8
li x8, 0x3fbfe3a111992fb7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x53f2e07eaf88c4e6
sd x10, 0(x9)
li x10, 0x308732a7bdf1c6f5
sd x10, 8(x9)
li x10, 0xc7ee4c15805ae3ed
sd x10, 16(x9)
li x10, 0xd0724f25417f47a7
sd x10, 24(x9)
li x10, 0xe427cd8bbadf9790
sd x10, 32(x9)
li x10, 0x52ba72d621aa4bb3
sd x10, 40(x9)
li x10, 0x108357b6093b7704
sd x10, 48(x9)
li x10, 0x1fb1128a0b0a7239
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x13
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
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8000000000000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x4037000000000000
fmv.d.x f15, x8
li x8, 0xffffffff69d1af3d
fmv.d.x f16, x8
li x8, 0xffffffffff800000
fmv.d.x f17, x8
li x8, 0xffffffffcc3b9e5c
fmv.d.x f18, x8
li x8, 0x41dfffffffc00000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0xcc3b9e5c
li x9, 0x8fffffc9
li x10, 0x8fffffb1
li x11, 0x0
li x12, 0x8fffffb8
li x13, 0x1
li x14, 0x17
li x15, 0x17
li x16, 0x200
li x17, 0x17
li x18, 0x0
li x19, 0x0
li x20, 0x2
fdiv.s f15, f16, f18, rup # Post data-sensitive cleanup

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
