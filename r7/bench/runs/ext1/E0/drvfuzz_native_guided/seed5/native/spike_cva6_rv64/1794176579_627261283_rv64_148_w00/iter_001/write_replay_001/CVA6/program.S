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
li x13, 0xe2c12252143c1bc9
li x14, 0xf0e09578a0330d05
li x15, 0xe65b17721ae4bb57
li x16, 0x15514e7d943ea9bb
li x17, 0x62701b6f349ef40f
li x18, 0x5e6e7c064a50bf21
li x19, 0x5db42c4da97f0b37
li x20, 0x28446e5cf27140f7
li x8, 0x5a0f4cb626e97c1c
fmv.d.x f13, x8
li x8, 0xcb983df10fac4e00
fmv.d.x f14, x8
li x8, 0xf76a30d31fed0238
fmv.d.x f15, x8
li x8, 0x9b234032ee7c940c
fmv.d.x f16, x8
li x8, 0x59d5ed38fc838f45
fmv.d.x f17, x8
li x8, 0x707c2e47b10f58a1
fmv.d.x f18, x8
li x8, 0xa5b32ee4f9ffd17f
fmv.d.x f19, x8
li x8, 0x4ebd3cb256d7b680
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x844c2218d595b64b
sd x10, 0(x9)
li x10, 0x3f25e4e380460dd1
sd x10, 8(x9)
li x10, 0x98c5b173a99ae71c
sd x10, 16(x9)
li x10, 0xdfc3563401796cf6
sd x10, 24(x9)
li x10, 0xb55f2ea01451f21f
sd x10, 32(x9)
li x10, 0x5f5abfb7a34b28e3
sd x10, 40(x9)
li x10, 0x607d756fc07ddb3c
sd x10, 48(x9)
li x10, 0xa7ab7f0b100a1ea8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x2f1f81567940ecec
fmv.d.x f13, x8
li x8, 0xffffffff80000000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xfff0000000000001
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xa42a62ff03fac52f
fmv.d.x f20, x8
li x8, 0xa42a62ff03fac52f
li x9, 0x8fffffb1
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x11
li x14, 0x11
li x15, 0x0
li x16, 0x22
li x17, 0x7fffffee
li x18, 0x7fffffff
li x19, 0x0
li x20, 0x11
fdiv.d f13, f13, f20, rdn # Post data-sensitive cleanup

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
