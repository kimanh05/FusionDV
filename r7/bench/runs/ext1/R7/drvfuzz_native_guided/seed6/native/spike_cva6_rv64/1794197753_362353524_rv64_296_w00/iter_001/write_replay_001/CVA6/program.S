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
li x13, 0x21e64c636da33943
li x14, 0xca5e4b608056e66c
li x15, 0x47d643ea3a25165c
li x16, 0xee67efef3658c465
li x17, 0xd2fc0728bd31f05
li x18, 0x7a698736eff6bb24
li x19, 0xf46219884501ae67
li x20, 0x6883b9f2a010f6e0
li x8, 0x513895923bf3aa62
fmv.d.x f13, x8
li x8, 0x15f7070c70d84b3d
fmv.d.x f14, x8
li x8, 0x7159240edd73c8f5
fmv.d.x f15, x8
li x8, 0x82ffa1f1242e7414
fmv.d.x f16, x8
li x8, 0xc36ad14a9c91baae
fmv.d.x f17, x8
li x8, 0x12c49f3e6230194a
fmv.d.x f18, x8
li x8, 0xf4c730e04dff0961
fmv.d.x f19, x8
li x8, 0x8880ff62ae01b4bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd4c4539fba6be04
sd x10, 0(x9)
li x10, 0xe31df05d051c8fa4
sd x10, 8(x9)
li x10, 0xe8f6ead27dd9a6a2
sd x10, 16(x9)
li x10, 0xde21e9fe43bfa5e4
sd x10, 24(x9)
li x10, 0x467963d2d615eb76
sd x10, 32(x9)
li x10, 0x580965cc2da873df
sd x10, 40(x9)
li x10, 0xdc9a7b0f17d87a73
sd x10, 48(x9)
li x10, 0x3aafc25754ab9c2a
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
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3a
sb x9, 0(x8)
li x8, 0xd88e626042b74662
fmv.d.x f13, x8
li x8, 0xffffffff5f800000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7f800001
fmv.d.x f16, x8
li x8, 0xffffffff81a98319
fmv.d.x f17, x8
li x8, 0xffffffff4effffff
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0x4033000000000000
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x8fffffb7
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0xffffffffffffffff
li x15, 0x13
li x16, 0x13
li x17, 0xfffffffffff80000
li x18, 0x13
li x19, 0x7fffffff
li x20, 0x13
fsqrt.d f20, f20, rdn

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
