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
li x13, 0xc4613297aa3469c0
li x14, 0x38980d76963f2b67
li x15, 0x7befbb1b80155e73
li x16, 0xe35aa42390bb550f
li x17, 0xae4a92bd8ed171d2
li x18, 0xf2f3d1d07f5ccd9c
li x19, 0x2290a86ff123b4e8
li x20, 0xd08a3f5bb38cb0f0
li x8, 0x60c5cac0563a7465
fmv.d.x f13, x8
li x8, 0xc52b0d90d4cc9b7f
fmv.d.x f14, x8
li x8, 0x53aec1cd798912f
fmv.d.x f15, x8
li x8, 0x7af5770b51ee08dc
fmv.d.x f16, x8
li x8, 0xf2049a5a0dc7a84f
fmv.d.x f17, x8
li x8, 0x230a4d64181b2a01
fmv.d.x f18, x8
li x8, 0x3f0a90c21fe9a7fa
fmv.d.x f19, x8
li x8, 0xe2fe642580169035
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x18ae52032d00bdcc
sd x10, 0(x9)
li x10, 0xeaf28fe6895e0b46
sd x10, 8(x9)
li x10, 0x13d8019cf713dd7c
sd x10, 16(x9)
li x10, 0xa5eba40c35726cfb
sd x10, 24(x9)
li x10, 0xc6f6aed0724b3c09
sd x10, 32(x9)
li x10, 0x902caf4ad4ec49be
sd x10, 40(x9)
li x10, 0x77312eec71dc9d5
sd x10, 48(x9)
li x10, 0xcf31afd02068a60a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x60c5cac0563a7465
fmv.d.x f13, x8
li x8, 0xc52b0d90d4cc9b7f
fmv.d.x f14, x8
li x8, 0xffffffff4f6b0a67
fmv.d.x f15, x8
li x8, 0x7af5770b51ee08dc
fmv.d.x f16, x8
li x8, 0xc52b0d90d4cc9b7f
fmv.d.x f17, x8
li x8, 0xffffffff4f000000
fmv.d.x f18, x8
li x8, 0x3f0a90c21fe9a7fa
fmv.d.x f19, x8
li x8, 0xfffffffffffff
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffb8
li x12, 0x8fffffb0
li x13, 0x1
li x14, 0x18ae52032d00bdcc
li x15, 0x7fffffff
li x16, 0x0
li x17, 0x1
li x18, 0x7fffffffffffffff
li x19, 0x18ae52032d00bdcc
li x20, 0x20000
fdiv.s f20, f19, f19, rmm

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
