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
li x13, 0x4a9595949cc94465
li x14, 0x5c1a88e3bb67ef05
li x15, 0x1bdb24b545b0ecf3
li x16, 0x3466d50eeb602345
li x17, 0x3f11a1b24a86b43c
li x18, 0xb8ec2024d9bdccbc
li x19, 0x9f240d153eb93af5
li x20, 0x777c789fae369b02
li x8, 0x975812b27f91c224
fmv.d.x f13, x8
li x8, 0xc5c2fdb0388a9959
fmv.d.x f14, x8
li x8, 0x2968067fef80b99f
fmv.d.x f15, x8
li x8, 0x2cc0ea4063021a25
fmv.d.x f16, x8
li x8, 0x21e57d665d4c801b
fmv.d.x f17, x8
li x8, 0x4afa217b9b6a6738
fmv.d.x f18, x8
li x8, 0xd939b8a7d75cb50e
fmv.d.x f19, x8
li x8, 0x3384baf0cec39a48
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x85ca011e506369af
sd x10, 0(x9)
li x10, 0xd155f4849f728d1b
sd x10, 8(x9)
li x10, 0x17db659ffaa0acb
sd x10, 16(x9)
li x10, 0xc614e914b26c1627
sd x10, 24(x9)
li x10, 0xecb398b6fd39ba1a
sd x10, 32(x9)
li x10, 0x4cff33a745f4e956
sd x10, 40(x9)
li x10, 0x1a955eb6ff2ba027
sd x10, 48(x9)
li x10, 0xc86b7a0be479e89d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x43e5555555555555
fmv.d.x f14, x8
li x8, 0xffffffff5f800000
fmv.d.x f15, x8
li x8, 0xffffffffff800000
fmv.d.x f16, x8
li x8, 0xf930126efa404655
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0x98a8f2b3114ddcb3
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0xb6b33d6
li x9, 0x8fffffd4
li x10, 0x8fffffdf
li x11, 0x0
li x12, 0x0
li x13, 0x55555552
li x14, 0x5
li x15, 0xffffffffffffffff
li x16, 0xfffffffffffef000
li x17, 0x0
li x18, 0xaaaaaa
li x19, 0x5
li x20, 0x15
fdiv.s f20, f20, f17, rmm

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
