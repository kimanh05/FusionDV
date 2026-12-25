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
li x13, 0x1576560943baa736
li x14, 0x3c1ab07168c003d
li x15, 0x5c0a7a56959647eb
li x16, 0xe5c7975c9b3e375a
li x17, 0xc81ef6b5fcc535da
li x18, 0x771e526aeea9433a
li x19, 0x1f2697a159bfb885
li x20, 0xe4efff4a74b17b24
li x8, 0x3dd3403c39a28c30
fmv.d.x f13, x8
li x8, 0x4b59f5c64b7970e4
fmv.d.x f14, x8
li x8, 0x3495de4522221129
fmv.d.x f15, x8
li x8, 0x2288d61533c490a9
fmv.d.x f16, x8
li x8, 0xd68c7cf0ab5b0988
fmv.d.x f17, x8
li x8, 0xc6fc9055de14aa42
fmv.d.x f18, x8
li x8, 0x63ca195edd727ef0
fmv.d.x f19, x8
li x8, 0x4444318bfb82aa0c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfbc261c73dd4d7e4
sd x10, 0(x9)
li x10, 0x37bb4914f900c6e7
sd x10, 8(x9)
li x10, 0xa05395d46c60b0a2
sd x10, 16(x9)
li x10, 0xa026cfe98991df5f
sd x10, 24(x9)
li x10, 0x80b9cbfb8c496d53
sd x10, 32(x9)
li x10, 0xb835eb2f9e5702bc
sd x10, 40(x9)
li x10, 0x563c454d069fc7a6
sd x10, 48(x9)
li x10, 0x33f1fc4a4718c82b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x33
sb x9, 0(x8)
li x8, 0x0
fmv.d.x f13, x8
li x8, 0x7fefffffffffffff
fmv.d.x f14, x8
li x8, 0x10000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7f800001
fmv.d.x f16, x8
li x8, 0xffffffff5f2aaaaa
fmv.d.x f17, x8
li x8, 0x8000000000000000
fmv.d.x f18, x8
li x8, 0xffffffff80000000
fmv.d.x f19, x8
li x8, 0x0
fmv.d.x f20, x8
li x8, 0x10000000000000
li x9, 0x0
li x10, 0x8fffffad
li x11, 0x8fffffc9
li x12, 0x0
li x13, 0x7fffffff
li x14, 0x11
li x15, 0x1ffffffff
li x16, 0x11
li x17, 0x11
li x18, 0x15
li x19, 0x7fffffffffffffff
li x20, 0xb
fdiv.d f14, f14, f15, dyn # Post data-sensitive cleanup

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
