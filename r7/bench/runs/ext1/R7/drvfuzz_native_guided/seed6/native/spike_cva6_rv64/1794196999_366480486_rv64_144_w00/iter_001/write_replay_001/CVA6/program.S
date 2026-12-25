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
li x13, 0x382f976e03bac00c
li x14, 0xa1e4be7cf3712c0
li x15, 0x14c1f6ae94f2fd7c
li x16, 0x78b675eec4fa337d
li x17, 0x1224a306da1ac1f7
li x18, 0x8777850e9446ba
li x19, 0x29223213566ce18b
li x20, 0x76172a0b92ea998d
li x8, 0x36eb86d19847869c
fmv.d.x f13, x8
li x8, 0xe4418dfa034fb484
fmv.d.x f14, x8
li x8, 0x7187bb936febccd8
fmv.d.x f15, x8
li x8, 0x3b3fc61601e4176f
fmv.d.x f16, x8
li x8, 0xf90ccd8b3655bfff
fmv.d.x f17, x8
li x8, 0xa38d44416abfb55f
fmv.d.x f18, x8
li x8, 0x17d3a5f0c80a12bf
fmv.d.x f19, x8
li x8, 0x991ca3996874565d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x309b82799a5e41d9
sd x10, 0(x9)
li x10, 0x4bf23895289f07e4
sd x10, 8(x9)
li x10, 0x4c437d6e1a0492c2
sd x10, 16(x9)
li x10, 0xb275206064e8c039
sd x10, 24(x9)
li x10, 0x1a771ee3e805526
sd x10, 32(x9)
li x10, 0xca0736b46aa84ede
sd x10, 40(x9)
li x10, 0x1275d7c2daf12590
sd x10, 48(x9)
li x10, 0x3ef50eb27d149312
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x4031000000000000
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0xffffffff7f800000
fmv.d.x f17, x8
li x8, 0xa38d44416abfb55f
fmv.d.x f18, x8
li x8, 0x17d3a5f0c80a12bf
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x0
li x10, 0x8fffffb5
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x7fffffffffffffff
li x15, 0x0
li x16, 0x1
li x17, 0x0
li x18, 0xffffffff80000000
li x19, 0xffffffffffffffff
li x20, 0xffffffffffffffd9
csrrs x13, fflags, x0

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
