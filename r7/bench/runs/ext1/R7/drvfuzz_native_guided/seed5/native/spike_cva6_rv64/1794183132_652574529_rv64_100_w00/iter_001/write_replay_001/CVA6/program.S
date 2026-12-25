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
li x13, 0xb953027c85037f4d
li x14, 0xb4e4b747fbfc5355
li x15, 0xb76f6bd7da19452a
li x16, 0xa880ef6ec029262f
li x17, 0x5967025c65aebfa1
li x18, 0x24a417b9d8569439
li x19, 0x542a51c25388f9e
li x20, 0xbe9edce913e9308f
li x8, 0xff56a001b9478a5f
fmv.d.x f13, x8
li x8, 0x897ed40ee7d36f26
fmv.d.x f14, x8
li x8, 0x70d188216c5a3332
fmv.d.x f15, x8
li x8, 0x792dfdf83e496647
fmv.d.x f16, x8
li x8, 0xb3fa506f2fd776d3
fmv.d.x f17, x8
li x8, 0xbfb2fb54194bc322
fmv.d.x f18, x8
li x8, 0x9346613f8e1e03bd
fmv.d.x f19, x8
li x8, 0x1e0e7372ae50a3cd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8c3d13d9ee9c208b
sd x10, 0(x9)
li x10, 0x18eada34fa661380
sd x10, 8(x9)
li x10, 0xcb00fd7f19acefe7
sd x10, 16(x9)
li x10, 0xa296e6b6d49b9f73
sd x10, 24(x9)
li x10, 0xbebfdfa7fb398bd2
sd x10, 32(x9)
li x10, 0x693bef3fd834ed79
sd x10, 40(x9)
li x10, 0xc2c672f61b8ea0d8
sd x10, 48(x9)
li x10, 0xe0a13c8137fb97aa
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0xffffffff80000000
fmv.d.x f13, x8
li x8, 0x3ff0000000000000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xffffffff00000000
fmv.d.x f16, x8
li x8, 0x1
fmv.d.x f17, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f18, x8
li x8, 0xffffffff80000000
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x8fffffc8
li x9, 0x8fffffad
li x10, 0x0
li x11, 0x8fffffba
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0xffffffffffffffff
li x15, 0x1
li x16, 0x11
li x17, 0xffffffffffffff0c
li x18, 0xffffffffffffffff
li x19, 0x14
li x20, 0x1
fdiv.s f13, f19, f20, rup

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
