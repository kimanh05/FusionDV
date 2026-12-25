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
li x13, 0x2bed02fdec6d2841
li x14, 0x3227758485281e4e
li x15, 0xa7c654728676cfd6
li x16, 0x92d51a847fb84df7
li x17, 0xb41c2275e869733e
li x18, 0x9d6192bc722cfea6
li x19, 0xcf06c765645aa924
li x20, 0x3bbf4d023c069f6e
li x8, 0xd2ce8b411668641
fmv.d.x f13, x8
li x8, 0xfbdb2edd0feadc49
fmv.d.x f14, x8
li x8, 0xd9947648314ceeb9
fmv.d.x f15, x8
li x8, 0x8f10a64db03a4d41
fmv.d.x f16, x8
li x8, 0xc75a7ddf25c907ab
fmv.d.x f17, x8
li x8, 0x955f9386758430e4
fmv.d.x f18, x8
li x8, 0xa5515495568ed7aa
fmv.d.x f19, x8
li x8, 0xd997cf517767d71e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6f0d0efcdba0e1d1
sd x10, 0(x9)
li x10, 0xc07ce203247cba42
sd x10, 8(x9)
li x10, 0xf1ef335ef49167cb
sd x10, 16(x9)
li x10, 0x734ec5cb068c36fb
sd x10, 24(x9)
li x10, 0xfbb131eb347c49
sd x10, 32(x9)
li x10, 0x4ace4ad1de2df465
sd x10, 40(x9)
li x10, 0x93485246684e5194
sd x10, 48(x9)
li x10, 0x74c8e872225433ca
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x74
sb x9, 0(x8)
li x8, 0xd2ce8b411668641
fmv.d.x f13, x8
li x8, 0xfbdb2edd0feadc49
fmv.d.x f14, x8
li x8, 0xd9947648314ceeb9
fmv.d.x f15, x8
li x8, 0xfa1d53006d8bd8dd
fmv.d.x f16, x8
li x8, 0xc75a7ddf25c907ab
fmv.d.x f17, x8
li x8, 0x955f9386758430e4
fmv.d.x f18, x8
li x8, 0xa5515495568ed7aa
fmv.d.x f19, x8
li x8, 0xc1de624c0a800000
fmv.d.x f20, x8
li x8, 0x8fffffd8
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffa9
li x12, 0x0
li x13, 0x2bed02fdec6d2841
li x14, 0x3227758485281e4e
li x15, 0xa7c654728676cfd6
li x16, 0xfffffffffffffffb
li x17, 0xb41c2275e869733e
li x18, 0xacd2ef5309fee2db
li x19, 0x0
li x20, 0x1e000
csrrs x17, fflags, x0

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
