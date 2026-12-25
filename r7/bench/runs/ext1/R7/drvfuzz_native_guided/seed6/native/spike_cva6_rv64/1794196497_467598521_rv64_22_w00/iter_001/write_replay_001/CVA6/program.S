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
li x13, 0x610b6f0273bc6298
li x14, 0xf7b393c0b8dd9a5c
li x15, 0x6abd7b33d368700b
li x16, 0x76d351eb94d97a78
li x17, 0x98ae43298946b5ca
li x18, 0x5c5e1df3b5639121
li x19, 0x9b1ee82b603732e7
li x20, 0xc61ae8a8f5c13153
li x8, 0x42cb6a5eebe6275e
fmv.d.x f13, x8
li x8, 0x18a76325f03a4919
fmv.d.x f14, x8
li x8, 0x87034f74cb962d30
fmv.d.x f15, x8
li x8, 0xd2e6cd32599de1ab
fmv.d.x f16, x8
li x8, 0x2b6d8a6d1fcf3ad1
fmv.d.x f17, x8
li x8, 0xefa74c756f1772aa
fmv.d.x f18, x8
li x8, 0xce6c72713e5f194
fmv.d.x f19, x8
li x8, 0x519d065bfc2524fb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x190ac7d180d3987d
sd x10, 0(x9)
li x10, 0x40c84aa42970f783
sd x10, 8(x9)
li x10, 0x1cc1c248de1a5535
sd x10, 16(x9)
li x10, 0x4776ee36e08dd589
sd x10, 24(x9)
li x10, 0x5c07e71e120820ba
sd x10, 32(x9)
li x10, 0x652b7b189713a6f2
sd x10, 40(x9)
li x10, 0x4336f5e8ce26bcc3
sd x10, 48(x9)
li x10, 0xbd0ef921249b04b6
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
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0xb94dedfeb2f8e628
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffff7f800001
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x4031000000000000
fmv.d.x f18, x8
li x8, 0x164a8bd37cbdd503
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0xb94dedfeb2f8e628
li x9, 0x8fffffb1
li x10, 0x8fffffb6
li x11, 0x8fffffb1
li x12, 0x8fffffb2
li x13, 0xffffffff80000010
li x14, 0x1
li x15, 0xffffffffffffffff
li x16, 0x11
li x17, 0x0
li x18, 0x0
li x19, 0x11
li x20, 0x11
fdiv.d f14, f19, f13, dyn # Post data-sensitive cleanup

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
