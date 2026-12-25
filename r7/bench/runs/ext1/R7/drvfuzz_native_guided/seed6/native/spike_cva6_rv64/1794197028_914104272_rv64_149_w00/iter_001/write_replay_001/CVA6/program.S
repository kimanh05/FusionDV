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
li x13, 0x8012ac450d24535c
li x14, 0x24b724ee223a9983
li x15, 0x2c440fcfda92f123
li x16, 0x88ec7108079b57f4
li x17, 0x7881a91733d98ec6
li x18, 0xc8fca748f7aea9e0
li x19, 0xd460d96ec32bdce1
li x20, 0x14367acdfe285fac
li x8, 0x39945bbb8fda5b57
fmv.d.x f13, x8
li x8, 0xd018f8bceccd2f38
fmv.d.x f14, x8
li x8, 0x9fb831c32ce14af5
fmv.d.x f15, x8
li x8, 0x20fb06fbf1fb465f
fmv.d.x f16, x8
li x8, 0x80705d90e0393850
fmv.d.x f17, x8
li x8, 0xfeda3cf771e60c08
fmv.d.x f18, x8
li x8, 0xf07866cda656817f
fmv.d.x f19, x8
li x8, 0xe7be82bf415a6e64
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8565ba0735e3208d
sd x10, 0(x9)
li x10, 0x9ed122cc17cae96b
sd x10, 8(x9)
li x10, 0xe3dd5d359e311a00
sd x10, 16(x9)
li x10, 0x17ba6f8cad591d23
sd x10, 24(x9)
li x10, 0x55ba36fc7d78c177
sd x10, 32(x9)
li x10, 0xe944be7e8395765e
sd x10, 40(x9)
li x10, 0x439209a7ee53c7c8
sd x10, 48(x9)
li x10, 0x27805a6fb0e6c727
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
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x27
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0xffffffff00000001
fmv.d.x f15, x8
li x8, 0x1
fmv.d.x f16, x8
li x8, 0x41d5555555000000
fmv.d.x f17, x8
li x8, 0x4035000000000000
fmv.d.x f18, x8
li x8, 0xfffffffffffff
fmv.d.x f19, x8
li x8, 0xffffffff5f000000
fmv.d.x f20, x8
li x8, 0x8fffffb9
li x9, 0x8fffffbc
li x10, 0x0
li x11, 0x8fffffc5
li x12, 0x8fffffb8
li x13, 0x0
li x14, 0xffffffffffffffff
li x15, 0x0
li x16, 0xffffffffffffffff
li x17, 0x5
li x18, 0x17
li x19, 0x17
li x20, 0x17
fsqrt.s f16, f16, dyn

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
