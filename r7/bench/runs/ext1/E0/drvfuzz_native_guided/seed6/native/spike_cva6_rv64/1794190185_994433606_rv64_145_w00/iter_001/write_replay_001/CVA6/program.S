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
li x13, 0x66cf188ad416bc65
li x14, 0x37e0a96660f43d5f
li x15, 0xb84ca52bf4edcbaf
li x16, 0x511fdb283e9608bb
li x17, 0xfda781d366df96b6
li x18, 0x9bb22085af9f54e7
li x19, 0xe73a121d87123c2b
li x20, 0xdc2c6365ca4e4d68
li x8, 0xf0427606a4f5bcd9
fmv.d.x f13, x8
li x8, 0x74b8300dcd181298
fmv.d.x f14, x8
li x8, 0x19bc4f00f340c6ab
fmv.d.x f15, x8
li x8, 0x2c1350a669556c2e
fmv.d.x f16, x8
li x8, 0x8b2c5aa95f0ef85e
fmv.d.x f17, x8
li x8, 0x914ec75dee4878f0
fmv.d.x f18, x8
li x8, 0x66ee7cffdf0211f5
fmv.d.x f19, x8
li x8, 0xc824c596161c792b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x41a351939181dba1
sd x10, 0(x9)
li x10, 0x5ef0e0e327f4cfc6
sd x10, 8(x9)
li x10, 0x3a5805fd4b0b4fd5
sd x10, 16(x9)
li x10, 0x6975384c7a06b659
sd x10, 24(x9)
li x10, 0x308e206067576d2f
sd x10, 32(x9)
li x10, 0x620499d5f9f77a2a
sd x10, 40(x9)
li x10, 0xf3500c199948e8ba
sd x10, 48(x9)
li x10, 0xa189483aa9b3429b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x3
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff00000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x43e0000000000000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x8fffffc1
li x10, 0x0
li x11, 0x8fffffbc
li x12, 0x0
li x13, 0x5555555553fffffe
li x14, 0x1
li x15, 0xffffffffffffffff
li x16, 0x4
li x17, 0x8000000000000000
li x18, 0x13
li x19, 0x55555534
li x20, 0x13
csrrs x16, fflags, x0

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
