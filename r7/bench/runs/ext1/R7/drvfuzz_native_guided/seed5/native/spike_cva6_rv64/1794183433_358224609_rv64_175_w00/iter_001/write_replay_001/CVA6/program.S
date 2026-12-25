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
li x13, 0xaf7c6de10e40b65f
li x14, 0x73f3e7100f32820a
li x15, 0xf7f30ee638832504
li x16, 0xdc46919f09861307
li x17, 0xbadba3a7d63ffbf5
li x18, 0x8cff22845265e2be
li x19, 0xe5a5aaf5a8ceca15
li x20, 0x61b3c40e96098665
li x8, 0x971c5b2ccf1ce1ff
fmv.d.x f13, x8
li x8, 0x5c5ca9e52a151752
fmv.d.x f14, x8
li x8, 0x92f6c69e4f36de2f
fmv.d.x f15, x8
li x8, 0x18e8c3fa6464226a
fmv.d.x f16, x8
li x8, 0x8b8efd5a95738e1e
fmv.d.x f17, x8
li x8, 0x5e4b090c2f77faa
fmv.d.x f18, x8
li x8, 0x966c4122c04cce4f
fmv.d.x f19, x8
li x8, 0x735db4f84606422b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x133c1b6d847c407f
sd x10, 0(x9)
li x10, 0xb7448377b69122e2
sd x10, 8(x9)
li x10, 0x1bb987732bfca038
sd x10, 16(x9)
li x10, 0xc29970304acd024d
sd x10, 24(x9)
li x10, 0xb2d667225400526e
sd x10, 32(x9)
li x10, 0xd1d2653a9f6c18b2
sd x10, 40(x9)
li x10, 0x16f6ce3241e38840
sd x10, 48(x9)
li x10, 0x459f086ce6daaae7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x45
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0xffffffff2e4281c3
fmv.d.x f16, x8
li x8, 0x7ff0000000000000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffffc6b6187e
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x2e4281c3
li x9, 0x8fffffad
li x10, 0x0
li x11, 0x8fffffd8
li x12, 0x8fffffad
li x13, 0x5555555555555550
li x14, 0x1
li x15, 0x0
li x16, 0x11
li x17, 0x11
li x18, 0x220000000000000
li x19, 0x200
li x20, 0x11
fdiv.s f14, f19, f16, rmm # Post data-sensitive cleanup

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
