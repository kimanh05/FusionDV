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
li x13, 0xef5d4aa9e54c8624
li x14, 0xf8ea31f2b708cae9
li x15, 0xdd95a35aa804fb55
li x16, 0x6c07a44b6415a785
li x17, 0x5372a1658b303410
li x18, 0x86944986099837d5
li x19, 0x53db2355a4e44380
li x20, 0xf60d716cf05bcd5a
li x8, 0x2fd5169ebd202934
fmv.d.x f13, x8
li x8, 0x3cfc6ea3368ef031
fmv.d.x f14, x8
li x8, 0x35bccb94e05cc165
fmv.d.x f15, x8
li x8, 0xb4e182c7bd25b681
fmv.d.x f16, x8
li x8, 0x5703e2b80ea669bc
fmv.d.x f17, x8
li x8, 0xbe8f576633f98485
fmv.d.x f18, x8
li x8, 0x438bf277a56e3f62
fmv.d.x f19, x8
li x8, 0x7a57ed74baae7643
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbac11fbe3254e178
sd x10, 0(x9)
li x10, 0x4b73bde0b388f243
sd x10, 8(x9)
li x10, 0x7bdb19d8b456b8d8
sd x10, 16(x9)
li x10, 0x6b1d1a28979b27c6
sd x10, 24(x9)
li x10, 0x9871bed9f37503d6
sd x10, 32(x9)
li x10, 0xff60bb96a5fe960
sd x10, 40(x9)
li x10, 0x91208132c2710f68
sd x10, 48(x9)
li x10, 0x6dd040edad70ac87
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x7ff0000000000000
fmv.d.x f13, x8
li x8, 0x3cfc6ea3368ef031
fmv.d.x f14, x8
li x8, 0x35bccb94e05cc165
fmv.d.x f15, x8
li x8, 0x7ff0000000000000
fmv.d.x f16, x8
li x8, 0x5703e2b80ea669bc
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x438bf277a56e3f62
fmv.d.x f19, x8
li x8, 0x7a57ed74baae7643
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xef5d4aa9e54c8624
li x14, 0xf8ea31f2b708cae9
li x15, 0xdd95a35aa804fb55
li x16, 0x10
li x17, 0x5372a1658b303410
li x18, 0xffffffffffffffff
li x19, 0x10
li x20, 0x7fffffffffffffff
fdiv.d f17, f14, f19, rup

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
