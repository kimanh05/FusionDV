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
li x13, 0x519301a0528faa23
li x14, 0xb02ff20c0d0b81de
li x15, 0xe5b3cf15ddb74aed
li x16, 0x79620c1b84ab80ac
li x17, 0x75dd78cefc009798
li x18, 0x3a5ad5687cf804f2
li x19, 0x67e0a85bc2ecb5e1
li x20, 0x698fbd128694c645
li x8, 0x2ac7f0e59f3a6269
fmv.d.x f13, x8
li x8, 0xa3ce2b6a90e8de6e
fmv.d.x f14, x8
li x8, 0x1d5aaaa7a92f5658
fmv.d.x f15, x8
li x8, 0x6cb0c7367d6796ae
fmv.d.x f16, x8
li x8, 0x80eeabfe204b4f58
fmv.d.x f17, x8
li x8, 0x9c440773ed5facf
fmv.d.x f18, x8
li x8, 0xb01dda9adce347f9
fmv.d.x f19, x8
li x8, 0x6adb26284db9e881
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a83b48328527568
sd x10, 0(x9)
li x10, 0x96afd58ef161909f
sd x10, 8(x9)
li x10, 0x8f5ebbf18455e509
sd x10, 16(x9)
li x10, 0xa73573acbf9600cb
sd x10, 24(x9)
li x10, 0x3f82c82ca68a2d08
sd x10, 32(x9)
li x10, 0xd00dd3751abf93bf
sd x10, 40(x9)
li x10, 0xc5eb24173dac11b3
sd x10, 48(x9)
li x10, 0x8b34e9090043ef4e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x13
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8000000000000000
fmv.d.x f13, x8
li x8, 0x8000000000000000
fmv.d.x f14, x8
li x8, 0xffffffff7f800001
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x0
fmv.d.x f17, x8
li x8, 0xffffffffdf000000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x8000000000000000
fmv.d.x f20, x8
li x8, 0x8fffffd6
li x9, 0x8fffffc9
li x10, 0x8fffffc5
li x11, 0x8fffffc2
li x12, 0x8fffffad
li x13, 0x10
li x14, 0x0
li x15, 0x8000000000000000
li x16, 0xffffffff80000001
li x17, 0x10
li x18, 0xffffffffffffffff
li x19, 0x10
li x20, 0x0
fsqrt.s f20, f17, rdn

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
