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
li x13, 0xa3853c1d872a2c8
li x14, 0xb3863a28529b9d74
li x15, 0x3b401eba8db0f8e1
li x16, 0xe6397da3fd88b624
li x17, 0x8249ab3d6e2fd968
li x18, 0x811bc008bcdd9ec5
li x19, 0xd220e5028b36bd57
li x20, 0xda4a66e5e208da4
li x8, 0x683986f3b4885670
fmv.d.x f13, x8
li x8, 0x228e1c490604e999
fmv.d.x f14, x8
li x8, 0xbf2a1a437bee9ac
fmv.d.x f15, x8
li x8, 0xd10116cf5acf4efd
fmv.d.x f16, x8
li x8, 0xe8bf8268709f966b
fmv.d.x f17, x8
li x8, 0x83ca5b3ba8187ec8
fmv.d.x f18, x8
li x8, 0x68de819e01f2eefe
fmv.d.x f19, x8
li x8, 0x3e662f53a5753e95
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfe363de3bbd8b93d
sd x10, 0(x9)
li x10, 0x11f69b285e7d6997
sd x10, 8(x9)
li x10, 0x7d9bfb60c0bac722
sd x10, 16(x9)
li x10, 0xcdd1950795010b39
sd x10, 24(x9)
li x10, 0x4c312f89100e0289
sd x10, 32(x9)
li x10, 0x1c4b18364ae424f1
sd x10, 40(x9)
li x10, 0xe4bb8be206afe22d
sd x10, 48(x9)
li x10, 0x4994f299f5d90fdc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x49
sb x9, 0(x8)
li x8, 0x683986f3b4885670
fmv.d.x f13, x8
li x8, 0x0
fmv.d.x f14, x8
li x8, 0xe8bf8268709f966a
fmv.d.x f15, x8
li x8, 0xd10116cf5acf4efd
fmv.d.x f16, x8
li x8, 0x8000000000000000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x68de819e01f2eefe
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffba
li x13, 0xffffffffffffffff
li x14, 0x0
li x15, 0x3b401eba8db0f8e1
li x16, 0x0
li x17, 0x709f966b
li x18, 0x1
li x19, 0xd220e5028b36bd57
li x20, 0x1
fsqrt.s f13, f17, dyn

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
