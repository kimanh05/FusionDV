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
li x13, 0x93c1edcd6b617bf1
li x14, 0x645423624ed6ee37
li x15, 0x851220c96c88bea1
li x16, 0xc8800da1181410f0
li x17, 0xbf605a9ceda86ca2
li x18, 0x3cd83afb0dfd9b0e
li x19, 0x111b6c56f29871a0
li x20, 0x65ca6a88153d57b7
li x8, 0xa4f43c5e34be2bc6
fmv.d.x f13, x8
li x8, 0xbb5319ec6ab2564e
fmv.d.x f14, x8
li x8, 0x84d1654559960889
fmv.d.x f15, x8
li x8, 0x50c11b704bbb892c
fmv.d.x f16, x8
li x8, 0x521055250f9caf40
fmv.d.x f17, x8
li x8, 0x6f756d6141221bd4
fmv.d.x f18, x8
li x8, 0x4265f7e9ecdc8978
fmv.d.x f19, x8
li x8, 0x41a2040939e81039
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb99ae745cc9a22c5
sd x10, 0(x9)
li x10, 0xcf6438825e800f86
sd x10, 8(x9)
li x10, 0xfaf43504b8f465a3
sd x10, 16(x9)
li x10, 0xe8a20d9aeca44d10
sd x10, 24(x9)
li x10, 0xdbd115a281a725e1
sd x10, 32(x9)
li x10, 0x989b14783f4faefe
sd x10, 40(x9)
li x10, 0x4595de4121a34074
sd x10, 48(x9)
li x10, 0x407089eafea4e735
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x40
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffff00000001
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x36a0000000000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffac
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x11
li x14, 0x11
li x15, 0xffffffffffffffff
li x16, 0x11
li x17, 0x11
li x18, 0x0
li x19, 0xffffffffffffffff
li x20, 0x11
fsqrt.s f16, f18, rmm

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
