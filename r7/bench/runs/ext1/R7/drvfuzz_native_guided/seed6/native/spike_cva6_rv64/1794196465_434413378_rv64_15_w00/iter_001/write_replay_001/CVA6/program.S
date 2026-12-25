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
li x13, 0x5a24a78f93791487
li x14, 0xac67fbed8663ebd0
li x15, 0xd1bb76495095b478
li x16, 0x243123270372df3c
li x17, 0xd8508cb83b617c87
li x18, 0x194d61f19e86654f
li x19, 0x56330c6951908a4c
li x20, 0x82723cbc78e75f35
li x8, 0xcee75b0b7600fdd3
fmv.d.x f13, x8
li x8, 0x56fcbdbd11593930
fmv.d.x f14, x8
li x8, 0x5f1e91a946540a44
fmv.d.x f15, x8
li x8, 0x209d4bca94ee4960
fmv.d.x f16, x8
li x8, 0x487023d3e46ad886
fmv.d.x f17, x8
li x8, 0xb7908cc3694d5b89
fmv.d.x f18, x8
li x8, 0x77551670d6099955
fmv.d.x f19, x8
li x8, 0x1c6a8b143516cd3a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8c4613a7acc2578c
sd x10, 0(x9)
li x10, 0xd89c5206134df4d
sd x10, 8(x9)
li x10, 0xcc8256e673892ed6
sd x10, 16(x9)
li x10, 0xfba5e33fbdcbf40f
sd x10, 24(x9)
li x10, 0xfe239742083a927f
sd x10, 32(x9)
li x10, 0x4976509b5dae78d8
sd x10, 40(x9)
li x10, 0x9a87cbcd7b121552
sd x10, 48(x9)
li x10, 0xb53241a6b65fa90c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0xffffffff00000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x8000000000000001
fmv.d.x f15, x8
li x8, 0xffffffffbf800000
fmv.d.x f16, x8
li x8, 0xffffffff80000000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffd3
li x12, 0x8fffffc1
li x13, 0x11
li x14, 0xd89c520
li x15, 0x11
li x16, 0x11
li x17, 0xffffffffffffffff
li x18, 0x7ff8000000000000
li x19, 0x11
li x20, 0x0
fsqrt.s f13, f20, dyn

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
