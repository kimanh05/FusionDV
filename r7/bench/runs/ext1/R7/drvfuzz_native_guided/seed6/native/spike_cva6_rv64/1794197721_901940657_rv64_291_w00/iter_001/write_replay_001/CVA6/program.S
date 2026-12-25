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
li x13, 0xb95f957ccdd8633f
li x14, 0xb32d01f5ab0f78ef
li x15, 0x46979a91f951fc4e
li x16, 0xa014fd4a1c4f8768
li x17, 0xa06c17a2be10a66e
li x18, 0xff7512eff160a029
li x19, 0xf59f08862c4e9b3e
li x20, 0xf1f0531861f40bf4
li x8, 0x24042b6020f9ba53
fmv.d.x f13, x8
li x8, 0x61f5e399e431e7e1
fmv.d.x f14, x8
li x8, 0x7ff7448ee9b969ec
fmv.d.x f15, x8
li x8, 0xe659ceb5b06abc70
fmv.d.x f16, x8
li x8, 0x21b7936894cf2d8c
fmv.d.x f17, x8
li x8, 0x98e4e625d0ae023e
fmv.d.x f18, x8
li x8, 0x3a21321ed0c8fa1c
fmv.d.x f19, x8
li x8, 0xb96e6c19526d3d3e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x287c544d4092b136
sd x10, 0(x9)
li x10, 0x7536c75d2337d015
sd x10, 8(x9)
li x10, 0x398ddff528a4c47f
sd x10, 16(x9)
li x10, 0x5c9f336e0f2b4db1
sd x10, 24(x9)
li x10, 0x6621bf048f462ffd
sd x10, 32(x9)
li x10, 0x1d802a4ae71b552b
sd x10, 40(x9)
li x10, 0x69adbd39fc7bc4ce
sd x10, 48(x9)
li x10, 0x27ddf1ac13642e6b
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
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x0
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
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x27
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff00000001
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffffbf800000
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffb9
li x10, 0x8fffffdb
li x11, 0x8fffffbb
li x12, 0x8fffffb8
li x13, 0x8000000000000000
li x14, 0x14
li x15, 0x1
li x16, 0x8
li x17, 0xffffffffffffffff
li x18, 0x14
li x19, 0x8000000000000000
li x20, 0x0
fdiv.s f15, f15, f14, rtz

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
