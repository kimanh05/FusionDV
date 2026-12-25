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
li x13, 0xd0bc4494384cde5
li x14, 0x22ee68584c9bd85c
li x15, 0x98af78962026d4fd
li x16, 0x81fb2339a09926f0
li x17, 0xbc63c062ee80291e
li x18, 0x4bffc008522f1a68
li x19, 0x4cd4aecc4581405e
li x20, 0xe2b1bd5a9610b399
li x8, 0x2e7855558b1ecd9d
fmv.d.x f13, x8
li x8, 0xf50e0fc9974a11a1
fmv.d.x f14, x8
li x8, 0x94441ad29c743eb9
fmv.d.x f15, x8
li x8, 0x92e911dd33aefffc
fmv.d.x f16, x8
li x8, 0x7c3a45dcfb20c0f8
fmv.d.x f17, x8
li x8, 0x56fc57998ffe38df
fmv.d.x f18, x8
li x8, 0xe0bb694eac3d282
fmv.d.x f19, x8
li x8, 0xdd654039fdb6131e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1703cb5fe2a025c
sd x10, 0(x9)
li x10, 0xbfface4460c339a6
sd x10, 8(x9)
li x10, 0x4ccc332c5de2abc8
sd x10, 16(x9)
li x10, 0x93bc574c50612d55
sd x10, 24(x9)
li x10, 0xe5254a2b9ad8d785
sd x10, 32(x9)
li x10, 0x24a75e9b978c6f76
sd x10, 40(x9)
li x10, 0x7564ba364fd127aa
sd x10, 48(x9)
li x10, 0x7f482d8f9dc44218
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7f
sb x9, 0(x8)
li x8, 0xffffffffdad0fb2d
fmv.d.x f13, x8
li x8, 0xf50e0fc9974a11a1
fmv.d.x f14, x8
li x8, 0xffffffff2f02dc0e
fmv.d.x f15, x8
li x8, 0x92e911dd33aefffc
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x56fc57998ffe38df
fmv.d.x f18, x8
li x8, 0xe0bb694eac3d282
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x2f02dc0e
li x9, 0x0
li x10, 0x8fffffb5
li x11, 0x0
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x1
li x15, 0x1
li x16, 0xffffffffffffffff
li x17, 0x1
li x18, 0x8000000000000000
li x19, 0x0
li x20, 0x0
fdiv.s f13, f13, f15, dyn # Post data-sensitive cleanup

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
