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
li x13, 0x7e9d34beca6ee6ae
li x14, 0xd1c138d80f23933d
li x15, 0xf7f85889e0c04783
li x16, 0x894d6a76af4ac7d3
li x17, 0xe4a84b292e6b4c2b
li x18, 0xc03917987ef36bac
li x19, 0x64579acd7ac9108
li x20, 0x102a0f70bf2f58db
li x8, 0xc2bec6845366c0a
fmv.d.x f13, x8
li x8, 0x6a3d80f9dcb1a7cd
fmv.d.x f14, x8
li x8, 0xa6dac2c8b5dc7ff5
fmv.d.x f15, x8
li x8, 0x6c283d6fcc181929
fmv.d.x f16, x8
li x8, 0xdbbfc5f07178c78a
fmv.d.x f17, x8
li x8, 0x3acab6c35d355df9
fmv.d.x f18, x8
li x8, 0x854f1e3a8983046a
fmv.d.x f19, x8
li x8, 0xb23ddf9300417468
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x62d17ee144c7bdad
sd x10, 0(x9)
li x10, 0xe92a8e7381d796d2
sd x10, 8(x9)
li x10, 0x6985416c3a8803a6
sd x10, 16(x9)
li x10, 0x75df3a778e62a8b4
sd x10, 24(x9)
li x10, 0xab290c31df727dee
sd x10, 32(x9)
li x10, 0xa1c18c16e3e3cee9
sd x10, 40(x9)
li x10, 0xbaaf82530fb079c9
sd x10, 48(x9)
li x10, 0x4e01941e618fd2ea
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffff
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
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x4e
sb x9, 0(x8)
li x8, 0xffffffff1a3504f3
fmv.d.x f13, x8
li x8, 0x7ff0000000000000
fmv.d.x f14, x8
li x8, 0x7ff0000000000000
fmv.d.x f15, x8
li x8, 0xffffffff00000001
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff007fffff
fmv.d.x f19, x8
li x8, 0xffffffff007fffff
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x8fffffaf
li x11, 0x8fffffa9
li x12, 0x8fffffad
li x13, 0x13
li x14, 0x0
li x15, 0xeaaaaaaaaaaaaaaa
li x16, 0xffffffffffffffff
li x17, 0x0
li x18, 0x0
li x19, 0x13
li x20, 0xffffffff7fc00000
csrrs x14, fflags, x0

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
