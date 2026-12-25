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
li x13, 0xcd0b34c46be2d23
li x14, 0x1175c3afad760d4c
li x15, 0x677b098d642692c5
li x16, 0x8232abe50aa90493
li x17, 0x94c982742300b7c5
li x18, 0xe0e7a59e54460333
li x19, 0xf56eeb4587ed2a6
li x20, 0xefa30bb2b1d83ab4
li x8, 0xf493e5c39c1578ad
fmv.d.x f13, x8
li x8, 0xf8a9011d6c1e4c52
fmv.d.x f14, x8
li x8, 0xcfca6145fe855f91
fmv.d.x f15, x8
li x8, 0xefcfc5cff352d788
fmv.d.x f16, x8
li x8, 0x17f2a190ff81fc0e
fmv.d.x f17, x8
li x8, 0xdb53f7a565c3cb33
fmv.d.x f18, x8
li x8, 0x276b33d68a23d087
fmv.d.x f19, x8
li x8, 0x66d8a3de51556181
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb58b89a8b67b69ac
sd x10, 0(x9)
li x10, 0x4af653b70c31d729
sd x10, 8(x9)
li x10, 0x98d4ee9283764d24
sd x10, 16(x9)
li x10, 0x43e6ee70a8df2442
sd x10, 24(x9)
li x10, 0xdff8c88604e82b89
sd x10, 32(x9)
li x10, 0x9543b13a720daae5
sd x10, 40(x9)
li x10, 0x17580eb480c9e69c
sd x10, 48(x9)
li x10, 0x136db36ba66859d5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x13
sb x9, 0(x8)
li x8, 0x7fffffff7fc00000
fmv.d.x f13, x8
li x8, 0x1
fmv.d.x f14, x8
li x8, 0xffffffff16764b7d
fmv.d.x f15, x8
li x8, 0xfff0000000000000
fmv.d.x f16, x8
li x8, 0xffffffff81c2ec32
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x276b33d68a23d087
fmv.d.x f20, x8
li x8, 0x16764b7d
li x9, 0x8fffffac
li x10, 0x8fffffb0
li x11, 0x0
li x12, 0x8fffffc2
li x13, 0x0
li x14, 0x2aaaaa
li x15, 0x5555555555555555
li x16, 0xffffffffffffffff
li x17, 0x15
li x18, 0x2aaaaa
li x19, 0x0
li x20, 0x0
fdiv.s f20, f17, f15, dyn # Post data-sensitive cleanup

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
