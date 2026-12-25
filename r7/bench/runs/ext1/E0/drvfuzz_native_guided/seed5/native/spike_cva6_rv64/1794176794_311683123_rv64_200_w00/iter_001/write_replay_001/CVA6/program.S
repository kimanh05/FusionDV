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
li x13, 0x8780060dd4d2296e
li x14, 0x61d375f10792e6e5
li x15, 0x66ddf40a43797bbb
li x16, 0x1f8f6e5feb6ba331
li x17, 0x52d7b9f03132ef68
li x18, 0x374ab7159690ae0b
li x19, 0x6e52e23888b017ac
li x20, 0x98fd8e4a9983aa04
li x8, 0x455c7e82ae1b02c
fmv.d.x f13, x8
li x8, 0x2fdd47259f3554d7
fmv.d.x f14, x8
li x8, 0xa9c1c5f9c3b11184
fmv.d.x f15, x8
li x8, 0x1042305287917269
fmv.d.x f16, x8
li x8, 0xaf1529a1280b7a28
fmv.d.x f17, x8
li x8, 0x532474276189ac7b
fmv.d.x f18, x8
li x8, 0x8476befd35e99451
fmv.d.x f19, x8
li x8, 0xa8a7db85b34a7a5f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2db11fd8c1b66fbb
sd x10, 0(x9)
li x10, 0x9ca03267a221db37
sd x10, 8(x9)
li x10, 0x84e922014d78b027
sd x10, 16(x9)
li x10, 0x687e815272a0321d
sd x10, 24(x9)
li x10, 0xbc63164f26095331
sd x10, 32(x9)
li x10, 0xa2eafb46da0644f8
sd x10, 40(x9)
li x10, 0x3980e637532a39bd
sd x10, 48(x9)
li x10, 0xb6e2708c90dc6887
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xfffffffff9b15b1f
fmv.d.x f14, x8
li x8, 0xa9c1c5f9c3b11184
fmv.d.x f15, x8
li x8, 0xffffffff00000000
fmv.d.x f16, x8
li x8, 0xffffffff695d1f61
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xffffffff80000000
fmv.d.x f19, x8
li x8, 0x8000000000000000
fmv.d.x f20, x8
li x8, 0xf9b15b1f
li x9, 0x8fffffb7
li x10, 0x8fffffb1
li x11, 0x0
li x12, 0x8fffffc0
li x13, 0x11
li x14, 0x11
li x15, 0x0
li x16, 0x11
li x17, 0x11
li x18, 0x11
li x19, 0x1
li x20, 0xffffffffffffffff
fdiv.s f19, f17, f14, rdn # Post data-sensitive cleanup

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
