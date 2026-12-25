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
li x13, 0x344675441724d60d
li x14, 0x81654c3f52dfafe6
li x15, 0xbc8f3cd40b7ad59f
li x16, 0x6b95ce29f9f3caac
li x17, 0x13424599ce6cc35c
li x18, 0x9c3add5acd975fe4
li x19, 0xd72f59b11a1f9b6f
li x20, 0x3cb55ce0ff433730
li x8, 0x4cec523682fef3d8
fmv.d.x f13, x8
li x8, 0xe5414d99b484479
fmv.d.x f14, x8
li x8, 0x77c9d045cc4eb307
fmv.d.x f15, x8
li x8, 0x634989ac588e0561
fmv.d.x f16, x8
li x8, 0x7427dd462a4057ea
fmv.d.x f17, x8
li x8, 0xeada847af08f0f2b
fmv.d.x f18, x8
li x8, 0xba62d2ed553a0778
fmv.d.x f19, x8
li x8, 0xb905fda4d7b85622
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe48765474faaa2f
sd x10, 0(x9)
li x10, 0xa7a1f531468e0c89
sd x10, 8(x9)
li x10, 0xbf15b1e5db0c2c3b
sd x10, 16(x9)
li x10, 0x53a3beec442b985
sd x10, 24(x9)
li x10, 0x9eb864744a29b997
sd x10, 32(x9)
li x10, 0xcb4c1077b501af95
sd x10, 40(x9)
li x10, 0x4b06f34fe06e144f
sd x10, 48(x9)
li x10, 0x4730d1f0becc74ab
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x47
sb x9, 0(x8)
li x8, 0xffffffff00000001
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x634989ac588e0561
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xba62d2ed553a0778
fmv.d.x f19, x8
li x8, 0xffffffff5f1c3add
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffdc
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x1
li x15, 0x4f
li x16, 0x0
li x17, 0xffffffffffffffff
li x18, 0xffffffffffffffff
li x19, 0x3
li x20, 0x3
fsqrt.s f16, f13, rup # Post data-sensitive cleanup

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
