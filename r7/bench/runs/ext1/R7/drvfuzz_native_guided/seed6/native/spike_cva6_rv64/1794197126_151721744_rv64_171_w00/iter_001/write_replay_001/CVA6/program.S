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
li x13, 0x6d196630de57044c
li x14, 0x60ed6719c5af863f
li x15, 0x8213c004770d15b
li x16, 0xb254db8ba1bcb5aa
li x17, 0x9f6d93fb727ae83
li x18, 0x6d5e93c107776d4d
li x19, 0xd6e3b4b1a984f25a
li x20, 0x4e41e0cf7106447e
li x8, 0xbef11061625fcbde
fmv.d.x f13, x8
li x8, 0xaeb55de33ddea451
fmv.d.x f14, x8
li x8, 0xa661a93d0fc4bb44
fmv.d.x f15, x8
li x8, 0x811fc18bb9c3c01d
fmv.d.x f16, x8
li x8, 0x240d44175c5b5b86
fmv.d.x f17, x8
li x8, 0x13fa902d40d7f005
fmv.d.x f18, x8
li x8, 0x9d307865cf1bd560
fmv.d.x f19, x8
li x8, 0xe4ed5281c7c6d886
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x81a2389c0dfc646a
sd x10, 0(x9)
li x10, 0xcfa1c5d143d8ca9e
sd x10, 8(x9)
li x10, 0xac21af2005404ea
sd x10, 16(x9)
li x10, 0x432b4599b638be24
sd x10, 24(x9)
li x10, 0x962759f3e524560
sd x10, 32(x9)
li x10, 0x49ea7fc9e6a90f4e
sd x10, 40(x9)
li x10, 0x18b2c66553497d43
sd x10, 48(x9)
li x10, 0x66900c8ef579e6f7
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
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x66
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffff00000011
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xe4ed5281c7c6d886
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x0
li x10, 0x8fffffb3
li x11, 0x8fffffb9
li x12, 0x8fffffd6
li x13, 0x11
li x14, 0x7fffffff
li x15, 0x0
li x16, 0xffffffffffffffff
li x17, 0xffffffffffffffff
li x18, 0x11
li x19, 0xfffffffffffe0000
li x20, 0x11
fdiv.s f17, f17, f20, rmm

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
