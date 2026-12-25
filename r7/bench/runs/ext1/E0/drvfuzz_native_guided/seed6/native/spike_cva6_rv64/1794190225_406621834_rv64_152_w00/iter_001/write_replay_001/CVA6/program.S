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
li x13, 0xeaa1ba0a95234045
li x14, 0x34de5adfa250537b
li x15, 0x6799780db9343d4
li x16, 0x6e5e91bfcb330dc
li x17, 0x16e49c47b61a86d0
li x18, 0x98221467e7f0d031
li x19, 0x6134395588105009
li x20, 0xfb94ec42023b3d44
li x8, 0xfb29197989308c62
fmv.d.x f13, x8
li x8, 0x7ab3ad80f65f5fab
fmv.d.x f14, x8
li x8, 0x5ea48da6bcad3194
fmv.d.x f15, x8
li x8, 0x941b065e5cf7976c
fmv.d.x f16, x8
li x8, 0xad2c9535e56f3ece
fmv.d.x f17, x8
li x8, 0xbbff78611b17b22c
fmv.d.x f18, x8
li x8, 0x80a6f855fdde4447
fmv.d.x f19, x8
li x8, 0xb88ba0f54e868efb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x57ddf773120f1fd0
sd x10, 0(x9)
li x10, 0x978f754d2d10690d
sd x10, 8(x9)
li x10, 0x1093d74e1193b9aa
sd x10, 16(x9)
li x10, 0x1a5ad69a077942d2
sd x10, 24(x9)
li x10, 0xda8e68f991821c38
sd x10, 32(x9)
li x10, 0xcf637043a574b9b5
sd x10, 40(x9)
li x10, 0xf3425614ef424a21
sd x10, 48(x9)
li x10, 0x1805ebed99276999
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x18
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x7fefffffffffffff
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x7fefffffffffffff
fmv.d.x f16, x8
li x8, 0xffffffff80000000
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xffffffff00000000
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x8fffffcf
li x10, 0x8fffffd6
li x11, 0x0
li x12, 0x8fffffb6
li x13, 0x17
li x14, 0x17
li x15, 0xffffffffffffffea
li x16, 0x17
li x17, 0x17
li x18, 0x7fffffffffffffff
li x19, 0x7fffffff
li x20, 0xfffffffffffffff5
fdiv.s f17, f20, f20, rtz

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
