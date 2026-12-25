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
li x13, 0x139500fe45b98da5
li x14, 0x4c23f2b597810e31
li x15, 0x9e74c6fc80c8de04
li x16, 0x9722c7b40df37d92
li x17, 0xe0135c9bec8b1a26
li x18, 0xef115db8280c2a7b
li x19, 0x2a3a848aeb55b26a
li x20, 0xeb0396e5d54f7cf5
li x8, 0xef6a57d7b223e559
fmv.d.x f13, x8
li x8, 0x2cef41393cd46163
fmv.d.x f14, x8
li x8, 0x37ad42b4492ec06
fmv.d.x f15, x8
li x8, 0x3b116486e5a2f1ca
fmv.d.x f16, x8
li x8, 0xf77fd3b7f731ffca
fmv.d.x f17, x8
li x8, 0xcec19e4e55e66710
fmv.d.x f18, x8
li x8, 0x717df3764c633919
fmv.d.x f19, x8
li x8, 0xb2273da648e40df9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x438044289c9df986
sd x10, 0(x9)
li x10, 0xe7fbf51ee5588dac
sd x10, 8(x9)
li x10, 0xdb147b6b227af9cc
sd x10, 16(x9)
li x10, 0xce5f4b916ddb6d04
sd x10, 24(x9)
li x10, 0xf74d16a17c77b2a7
sd x10, 32(x9)
li x10, 0xf3912f93015ce31d
sd x10, 40(x9)
li x10, 0xe18cdbdb42d830cf
sd x10, 48(x9)
li x10, 0x382cb08dc48e1a86
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x38
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff5eaaaaab
fmv.d.x f14, x8
li x8, 0xffffffff3b27e1a2
fmv.d.x f15, x8
li x8, 0xffffffff3423ed0c
fmv.d.x f16, x8
li x8, 0xf77fd3b7f731ffca
fmv.d.x f17, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f18, x8
li x8, 0xffffffff5f000000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x3423ed0c
li x9, 0x0
li x10, 0x8fffffe0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x11
li x15, 0x5555555555555555
li x16, 0x11
li x17, 0x11
li x18, 0x0
li x19, 0x11
li x20, 0x11
fdiv.s f14, f15, f16, rup # Post data-sensitive cleanup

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
