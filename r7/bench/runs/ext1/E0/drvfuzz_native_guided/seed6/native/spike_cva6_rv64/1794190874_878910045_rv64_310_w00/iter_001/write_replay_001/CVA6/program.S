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
li x13, 0xb6cea48678446dd3
li x14, 0x1425414c94e0c891
li x15, 0x121e15f2d6dbc294
li x16, 0xf6e5f1c0ac20bf4b
li x17, 0x7466a10e10d1833f
li x18, 0x17a728a43eae19fc
li x19, 0x66d63ded3772fcaa
li x20, 0xf2ff143c35e6f13f
li x8, 0x9f21fc7952ee0aba
fmv.d.x f13, x8
li x8, 0x2de453995eec055c
fmv.d.x f14, x8
li x8, 0xdc7fe66e6802030a
fmv.d.x f15, x8
li x8, 0xb4040bebd72c778f
fmv.d.x f16, x8
li x8, 0xba282d2c265acb6e
fmv.d.x f17, x8
li x8, 0xf04fde82f0e027da
fmv.d.x f18, x8
li x8, 0x2e090032f666fd8b
fmv.d.x f19, x8
li x8, 0x4d86f4474d2ca458
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeeedf3f1e28a75d4
sd x10, 0(x9)
li x10, 0x76d7435f6b2bb7f9
sd x10, 8(x9)
li x10, 0xb5ad3ab10b58a5c9
sd x10, 16(x9)
li x10, 0xa94a09fcc42b8a1
sd x10, 24(x9)
li x10, 0x2695a792fb6e7edf
sd x10, 32(x9)
li x10, 0xc44aa5063614d226
sd x10, 40(x9)
li x10, 0x992183669762acf5
sd x10, 48(x9)
li x10, 0xf8a9f11ac5c6f6a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xf
sb x9, 0(x8)
li x8, 0x0
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0xffffffff20057611
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff81c23881
fmv.d.x f18, x8
li x8, 0x1ffffffffffffe
fmv.d.x f19, x8
li x8, 0x8000000000000000
fmv.d.x f20, x8
li x8, 0x81c23881
li x9, 0x8fffffdf
li x10, 0x8fffffdc
li x11, 0x8fffffc8
li x12, 0x0
li x13, 0x0
li x14, 0xffffffffffffffff
li x15, 0x13
li x16, 0x0
li x17, 0xffffffffffffffed
li x18, 0xfffffffffffffaea
li x19, 0x13
li x20, 0x13
fdiv.s f16, f15, f18, dyn # Post data-sensitive cleanup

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
