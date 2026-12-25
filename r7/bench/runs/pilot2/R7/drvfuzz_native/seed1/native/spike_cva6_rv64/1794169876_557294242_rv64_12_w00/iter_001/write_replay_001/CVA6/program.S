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
li x13, 0x94184756e3b62d87
li x14, 0x397c061bbd460c2a
li x15, 0xe63bdc044e85206f
li x16, 0xcf2c705e588b5693
li x17, 0x7ebb59d418573d5d
li x18, 0x6495a405ae8860fe
li x19, 0x63a1395e4263cd27
li x20, 0xf96683bf24f6a15a
li x8, 0xce61fcf596fd5b72
fmv.d.x f13, x8
li x8, 0x388aced29279ed49
fmv.d.x f14, x8
li x8, 0x5d7c7d93ccb4530e
fmv.d.x f15, x8
li x8, 0x81bac122e8853828
fmv.d.x f16, x8
li x8, 0x25b5ff1b99189f66
fmv.d.x f17, x8
li x8, 0xa42bba64fd6c9696
fmv.d.x f18, x8
li x8, 0x15c78c76f2e5da4a
fmv.d.x f19, x8
li x8, 0xe033582669ce4f66
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe246ee5ec2caaeb1
sd x10, 0(x9)
li x10, 0xb65d4c8280c935c2
sd x10, 8(x9)
li x10, 0xdddd21135d592657
sd x10, 16(x9)
li x10, 0xa67176091de119f0
sd x10, 24(x9)
li x10, 0x8eecad5887311d38
sd x10, 32(x9)
li x10, 0xe2ff190bf53d8249
sd x10, 40(x9)
li x10, 0xc36165988f1c5c49
sd x10, 48(x9)
li x10, 0x30a1ce64c3e2fe38
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x30
sb x9, 0(x8)
li x8, 0xffffffff4f800000
fmv.d.x f13, x8
li x8, 0x388aced29279ed49
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x81bac122e8853828
fmv.d.x f16, x8
li x8, 0x327846e97ee86124
fmv.d.x f17, x8
li x8, 0x37c8bef6e302467a
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0xffffffff5f000000
fmv.d.x f20, x8
li x8, 0x327846e97ee86124
li x9, 0x8fffffc5
li x10, 0x8fffffbe
li x11, 0x8fffffbd
li x12, 0x8fffffa9
li x13, 0x0
li x14, 0x5555555555555555
li x15, 0x0
li x16, 0x555555552aaaaaaa
li x17, 0x11
li x18, 0xffffffff80000000
li x19, 0x11
li x20, 0x8000000000000000
fdiv.d f19, f18, f17, dyn # Post data-sensitive cleanup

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
