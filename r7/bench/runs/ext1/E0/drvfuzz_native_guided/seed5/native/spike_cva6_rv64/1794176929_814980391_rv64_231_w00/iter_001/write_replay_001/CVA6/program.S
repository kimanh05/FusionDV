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
li x13, 0x312d2d39f1251937
li x14, 0x28f4de1bb79f702f
li x15, 0x19d99ee83b47feba
li x16, 0x6e6d1c3e655e7fb6
li x17, 0x798791c35198aa71
li x18, 0x35dfaf0b20d2b701
li x19, 0x5c35a242fce687ab
li x20, 0x5572798bbc04e73
li x8, 0x33a28298d0fcb00c
fmv.d.x f13, x8
li x8, 0x8d51ebf14f5b237e
fmv.d.x f14, x8
li x8, 0x3b8fcd981f809ee2
fmv.d.x f15, x8
li x8, 0x416463268eca0895
fmv.d.x f16, x8
li x8, 0xec7b4f3f525148fe
fmv.d.x f17, x8
li x8, 0xf8cd467e5400281c
fmv.d.x f18, x8
li x8, 0x3c22018416f0f0c2
fmv.d.x f19, x8
li x8, 0xe2d12b69a0992c78
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbf46fbd8d09c91f4
sd x10, 0(x9)
li x10, 0x123f257a66d1de5d
sd x10, 8(x9)
li x10, 0x838b14b1d09eb7d7
sd x10, 16(x9)
li x10, 0x42cc117dc702ac08
sd x10, 24(x9)
li x10, 0xaeb45197ec6f7177
sd x10, 32(x9)
li x10, 0xa16132b8e3f025bc
sd x10, 40(x9)
li x10, 0xde94c1d927fe3a2b
sd x10, 48(x9)
li x10, 0xe30541520c774005
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x33a28298d0fcb00c
fmv.d.x f13, x8
li x8, 0x8d51ebf14f5b237e
fmv.d.x f14, x8
li x8, 0x3b8fcd981f809ee2
fmv.d.x f15, x8
li x8, 0x416463268eca0895
fmv.d.x f16, x8
li x8, 0xec7b4f3f525148fe
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x3c22018416f0f0c2
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xaaaaaaaaaa000000
li x14, 0x71251937
li x15, 0x0
li x16, 0x0
li x17, 0xffffffff80000000
li x18, 0x71251937
li x19, 0x5555555555555555
li x20, 0x5572798bbc04e73
fsqrt.s f14, f17, dyn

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
