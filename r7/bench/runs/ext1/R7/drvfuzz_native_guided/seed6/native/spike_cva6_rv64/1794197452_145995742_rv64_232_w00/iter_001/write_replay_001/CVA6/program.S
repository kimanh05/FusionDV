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
li x13, 0x6b0b793eba09a24a
li x14, 0x6de2320962455021
li x15, 0xd3ea53c49d10c67c
li x16, 0xe8a2953e2d3b1ed8
li x17, 0x7902e72a0c4fe5fb
li x18, 0x7d1da0dabb6e31f1
li x19, 0x20ff0ee25f50478f
li x20, 0x5579423ca0bc453c
li x8, 0xe57b4a97c6363b1e
fmv.d.x f13, x8
li x8, 0x9d056d18f424d3d6
fmv.d.x f14, x8
li x8, 0xc242b629643c19f5
fmv.d.x f15, x8
li x8, 0x8ce64e57d591bd24
fmv.d.x f16, x8
li x8, 0x4aae5da0b825d56e
fmv.d.x f17, x8
li x8, 0x809c490099a140e6
fmv.d.x f18, x8
li x8, 0x72ac88ca1d17264a
fmv.d.x f19, x8
li x8, 0x29be0ba1c0adf8ab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x895e7da4bdb76e9d
sd x10, 0(x9)
li x10, 0xb3c69a759eb0e40b
sd x10, 8(x9)
li x10, 0xfe47b12ae0efb1a4
sd x10, 16(x9)
li x10, 0xdd5a9e5042963393
sd x10, 24(x9)
li x10, 0xf60e982f1eb7afc1
sd x10, 32(x9)
li x10, 0x3e863c95ccffcc8c
sd x10, 40(x9)
li x10, 0xf250c405eb87cd92
sd x10, 48(x9)
li x10, 0xed3429f1721bd824
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0xffffffffcc08b807
fmv.d.x f13, x8
li x8, 0xffffffffa6fc99cd
fmv.d.x f14, x8
li x8, 0xc242b629643c19f5
fmv.d.x f15, x8
li x8, 0x72ac88ca1d172649
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x809c490099a140e6
fmv.d.x f18, x8
li x8, 0xffffffff648a8f05
fmv.d.x f19, x8
li x8, 0x29be0ba1c0adf8ab
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x6b0b793eba09a24a
li x14, 0x11
li x15, 0xaaaaaaaaaaaaaaaa
li x16, 0x11
li x17, 0x1
li x18, 0xffffffffffff5555
li x19, 0x20ff0ee25f50478f
li x20, 0x673
fsqrt.d f16, f20, rdn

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
