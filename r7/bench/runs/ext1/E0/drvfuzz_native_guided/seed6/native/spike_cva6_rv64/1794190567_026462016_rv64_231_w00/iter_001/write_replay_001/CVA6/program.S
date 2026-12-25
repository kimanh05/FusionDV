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
li x13, 0x5ede65164817eac2
li x14, 0xc739f167decdd319
li x15, 0xb7e96d51bf01c57b
li x16, 0x1a1bf858a6f6e16d
li x17, 0xd966d1c48ebb0f8f
li x18, 0xd841837b3091fd76
li x19, 0x5dc94e79b7310d4a
li x20, 0x5f6bb0304f4b384f
li x8, 0x6711d5c7347118ed
fmv.d.x f13, x8
li x8, 0x3658c2b996854088
fmv.d.x f14, x8
li x8, 0x7c6a2267ecec8a11
fmv.d.x f15, x8
li x8, 0xb553734e866d1536
fmv.d.x f16, x8
li x8, 0xa4ea3b2aa8d21785
fmv.d.x f17, x8
li x8, 0x11385bb3634565f8
fmv.d.x f18, x8
li x8, 0x3284166d8d926d76
fmv.d.x f19, x8
li x8, 0x1c10bb2952ddb45b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5df47a6f177ce617
sd x10, 0(x9)
li x10, 0x8f0b46b0842ab171
sd x10, 8(x9)
li x10, 0x4b70bcbed4b0feef
sd x10, 16(x9)
li x10, 0x44e189c20d14b5a3
sd x10, 24(x9)
li x10, 0xabaa1988446b104f
sd x10, 32(x9)
li x10, 0x6aac35caf479d780
sd x10, 40(x9)
li x10, 0x1c7f35fabb908330
sd x10, 48(x9)
li x10, 0x30a07f18822ced9b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x30
sb x9, 0(x8)
li x8, 0xffffffff3f800000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x8000000000000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffff00000000
fmv.d.x f17, x8
li x8, 0x8000000000000000
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x8fffffbb
li x9, 0x0
li x10, 0x8fffffb9
li x11, 0x0
li x12, 0x0
li x13, 0x17
li x14, 0x5c000000000000
li x15, 0x100
li x16, 0x7ff8000000000000
li x17, 0x2dfd2000000000
li x18, 0x16
li x19, 0x17
li x20, 0x18
csrrs x15, fflags, x0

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
