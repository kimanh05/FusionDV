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
li x13, 0xd4f451615a6ddc80
li x14, 0xeea42c25117dec24
li x15, 0x6cf19382f3be88fb
li x16, 0x7a50982227f7e354
li x17, 0x83b1273b4c9d20fd
li x18, 0x65386f50ebdf373e
li x19, 0xdfe9b766debc3362
li x20, 0x3560d7f6174a0469
li x8, 0x514182bac6622e18
fmv.d.x f13, x8
li x8, 0x4ffb43fe803c78c3
fmv.d.x f14, x8
li x8, 0x698dc3742b75075a
fmv.d.x f15, x8
li x8, 0x7d8ff0bb113a0b3d
fmv.d.x f16, x8
li x8, 0x5443b427e4a3151a
fmv.d.x f17, x8
li x8, 0x95d0967f8e7d4b6b
fmv.d.x f18, x8
li x8, 0xe7759696e30586c3
fmv.d.x f19, x8
li x8, 0x88c1dfea20768790
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2bcb4dc3ccf89371
sd x10, 0(x9)
li x10, 0xc6f0c86c23dc079a
sd x10, 8(x9)
li x10, 0xa9d501f5849d46cd
sd x10, 16(x9)
li x10, 0x447444a26e392b57
sd x10, 24(x9)
li x10, 0xce84f8244aeb83d9
sd x10, 32(x9)
li x10, 0xcb07e19ca58d449
sd x10, 40(x9)
li x10, 0x5fc7ead12f939259
sd x10, 48(x9)
li x10, 0xec8c6e591264040f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0xffffffff4effffff
fmv.d.x f13, x8
li x8, 0xffffffff06f74509
fmv.d.x f14, x8
li x8, 0x698dc3742b75075a
fmv.d.x f15, x8
li x8, 0x8000000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffffcd19a137
fmv.d.x f20, x8
li x8, 0x6f74509
li x9, 0x8fffffcf
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffd9
li x13, 0x10
li x14, 0x10
li x15, 0xfffffffffffffff7
li x16, 0x10
li x17, 0x10
li x18, 0x10
li x19, 0x11
li x20, 0x10
fdiv.s f15, f20, f14, dyn # Post data-sensitive cleanup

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
