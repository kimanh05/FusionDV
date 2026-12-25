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
li x13, 0x7bb797462c5fe793
li x14, 0x254bd97ca9aa4f93
li x15, 0xf6764c5eb4d7e8a6
li x16, 0xb76f8fbaf976873b
li x17, 0x39d7dce561ba7bec
li x18, 0x956e4830cd9ee528
li x19, 0xd6a835b69ae66074
li x20, 0x4c53d6a51e2c39ef
li x8, 0xcd4d985cc9b4e01f
fmv.d.x f13, x8
li x8, 0xf0ab59db1be7037d
fmv.d.x f14, x8
li x8, 0xebae8bf6229f9da4
fmv.d.x f15, x8
li x8, 0xac9838724003c526
fmv.d.x f16, x8
li x8, 0x7f7c44a12dc298cb
fmv.d.x f17, x8
li x8, 0x7da5a68e9cd511e6
fmv.d.x f18, x8
li x8, 0x94033010d8fe7b9a
fmv.d.x f19, x8
li x8, 0x764b0716b7e8de69
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcfd21372dc2e9761
sd x10, 0(x9)
li x10, 0xe26392e477308f63
sd x10, 8(x9)
li x10, 0xdcca5e27d04bbe4c
sd x10, 16(x9)
li x10, 0x41c1548ec330934
sd x10, 24(x9)
li x10, 0xa9b40e4681e91247
sd x10, 32(x9)
li x10, 0x64ddb130f0c9c2e5
sd x10, 40(x9)
li x10, 0x5c2f191bd8a2a6
sd x10, 48(x9)
li x10, 0xd0eb947b6d29e9f4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0xffffffff7f800001
fmv.d.x f13, x8
li x8, 0xf0ab59db1be7037d
fmv.d.x f14, x8
li x8, 0xebae8bf6229f9da4
fmv.d.x f15, x8
li x8, 0xac9838724003c526
fmv.d.x f16, x8
li x8, 0xffffffff7f800001
fmv.d.x f17, x8
li x8, 0xffffffffceaaaaab
fmv.d.x f18, x8
li x8, 0x94033010d8fe7b9a
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0xffffffffffffffff
li x15, 0x1
li x16, 0x1
li x17, 0xffffffff80000000
li x18, 0x1
li x19, 0xcf7af86758613aae
li x20, 0x0
fdiv.s f18, f14, f19, dyn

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
