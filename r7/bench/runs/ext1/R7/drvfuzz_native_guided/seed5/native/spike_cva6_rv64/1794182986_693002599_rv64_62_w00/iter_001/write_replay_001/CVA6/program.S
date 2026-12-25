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
li x13, 0xc9a8134b0774c187
li x14, 0x7078d9d312c8eab1
li x15, 0x8eca00b01214df4d
li x16, 0xa2f1cf3d89d7f5e3
li x17, 0xda46aa0f12d2a8b5
li x18, 0xac7733519dc0b18c
li x19, 0xe82b562328c6c105
li x20, 0x2e205e1d65f5e855
li x8, 0x1eabcf9fd7156aa
fmv.d.x f13, x8
li x8, 0xcd6069f9e0b5a00a
fmv.d.x f14, x8
li x8, 0x369d6d5c893a8fa1
fmv.d.x f15, x8
li x8, 0xbae4997c8eb74bb0
fmv.d.x f16, x8
li x8, 0x8ea5bd1b9c7ce903
fmv.d.x f17, x8
li x8, 0xe1265c818ed68332
fmv.d.x f18, x8
li x8, 0x8f17cfe94ba40cb2
fmv.d.x f19, x8
li x8, 0x9f2a98f27e1ea23e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1b569d78e3d5ccb9
sd x10, 0(x9)
li x10, 0xff5add3ad079e6f3
sd x10, 8(x9)
li x10, 0x438ab174a85ab2b4
sd x10, 16(x9)
li x10, 0xc59121d78f5509ed
sd x10, 24(x9)
li x10, 0xf380cea71f92ee55
sd x10, 32(x9)
li x10, 0x32300e09d248ffb9
sd x10, 40(x9)
li x10, 0x68386bd72025b56a
sd x10, 48(x9)
li x10, 0x5d62c253cb922b6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x5
sb x9, 0(x8)
li x8, 0x0
fmv.d.x f13, x8
li x8, 0xffffffff007fffff
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0xffffffff807fffff
fmv.d.x f16, x8
li x8, 0x8ea5bd1b9c7ce903
fmv.d.x f17, x8
li x8, 0xe1265c818ed68332
fmv.d.x f18, x8
li x8, 0x8f17cfe94ba40cb2
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x8fffffb4
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x0
li x15, 0xffffffffe3d5ccb9
li x16, 0x0
li x17, 0x11
li x18, 0x11
li x19, 0x0
li x20, 0x0
fsqrt.s f19, f13, rne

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
