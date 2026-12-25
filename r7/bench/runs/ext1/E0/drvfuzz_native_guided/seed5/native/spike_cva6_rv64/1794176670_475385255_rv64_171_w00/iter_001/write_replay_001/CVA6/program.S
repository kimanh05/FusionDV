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
li x13, 0x7fe6860ff3fb67b4
li x14, 0xc44fa5f4c12fadef
li x15, 0xba20d729ca9e9cac
li x16, 0x4fd51f17bd303993
li x17, 0x2068e1395e525332
li x18, 0x1031253952952972
li x19, 0xd95cc46604433b51
li x20, 0x45c88da106ea320c
li x8, 0x80e8e9627bf075cc
fmv.d.x f13, x8
li x8, 0x552b1d04b73e4636
fmv.d.x f14, x8
li x8, 0x3a7130f0c7e8918a
fmv.d.x f15, x8
li x8, 0x5f106a971232a246
fmv.d.x f16, x8
li x8, 0xbaa2c2c6a7d4342e
fmv.d.x f17, x8
li x8, 0x67e35a7108395d79
fmv.d.x f18, x8
li x8, 0x88279f1b3c0d9a1d
fmv.d.x f19, x8
li x8, 0xdb2f10512fa73f60
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x865a807641f344ed
sd x10, 0(x9)
li x10, 0xf574f0e972f2a6fa
sd x10, 8(x9)
li x10, 0x961daa5e68b9e8ab
sd x10, 16(x9)
li x10, 0xd139f47869f83f97
sd x10, 24(x9)
li x10, 0x4a8d7a2597bf3126
sd x10, 32(x9)
li x10, 0x46cc713c4c036842
sd x10, 40(x9)
li x10, 0x27c18f11e3b00447
sd x10, 48(x9)
li x10, 0x45d006475a646f53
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
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x45
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x552b1d04b73e4636
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x43f0000000000000
fmv.d.x f17, x8
li x8, 0xffffffff7f800001
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0xffffffffdeaaaaab
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffd0
li x10, 0x8fffffb0
li x11, 0x0
li x12, 0x8fffffde
li x13, 0x7fc00000
li x14, 0x8000000000000014
li x15, 0x0
li x16, 0x5555555555555555
li x17, 0xffffffffffffffff
li x18, 0x15
li x19, 0x0
li x20, 0x15
fsqrt.s f13, f15, dyn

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
