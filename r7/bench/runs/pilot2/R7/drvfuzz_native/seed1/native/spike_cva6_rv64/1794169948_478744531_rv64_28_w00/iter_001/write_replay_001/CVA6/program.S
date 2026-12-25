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
li x13, 0x77f769906d957bd9
li x14, 0x30e3580b2f090f6c
li x15, 0xbc46d5c52c823e4e
li x16, 0x969bc76ea28b86
li x17, 0x4121fa3ad6d55ac7
li x18, 0xabff2933f830bab1
li x19, 0x9f698b93c2121c1
li x20, 0x4a1b649e0db7878f
li x8, 0x9f401bdf9c53c1b2
fmv.d.x f13, x8
li x8, 0x3db6060eeb467f88
fmv.d.x f14, x8
li x8, 0xd206e66b105863d8
fmv.d.x f15, x8
li x8, 0x9a0afd8e2428592a
fmv.d.x f16, x8
li x8, 0x2996bef1adcb0baf
fmv.d.x f17, x8
li x8, 0x4a4a8f375e884c34
fmv.d.x f18, x8
li x8, 0x59b9118004b1046d
fmv.d.x f19, x8
li x8, 0x91f556364d6fc848
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x22d3883ed04be972
sd x10, 0(x9)
li x10, 0x8339dd4c1edb9610
sd x10, 8(x9)
li x10, 0x359152854ae60939
sd x10, 16(x9)
li x10, 0x7dda5e3ef1684210
sd x10, 24(x9)
li x10, 0x51c1ff3954ae5726
sd x10, 32(x9)
li x10, 0x41df958328124f0d
sd x10, 40(x9)
li x10, 0x7835f9593643bd2b
sd x10, 48(x9)
li x10, 0xa07f9de72771d2c5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x0
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff41a80000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x174ec33b19aada4f
fmv.d.x f18, x8
li x8, 0xffffffff7f800001
fmv.d.x f19, x8
li x8, 0x0
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffad
li x10, 0x0
li x11, 0x8fffffba
li x12, 0x0
li x13, 0x15
li x14, 0xffffffffffffffff
li x15, 0x15
li x16, 0x15
li x17, 0x15
li x18, 0xffffffffffffffff
li x19, 0xffffffffffffffea
li x20, 0x15
fsqrt.s f14, f18, rdn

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
