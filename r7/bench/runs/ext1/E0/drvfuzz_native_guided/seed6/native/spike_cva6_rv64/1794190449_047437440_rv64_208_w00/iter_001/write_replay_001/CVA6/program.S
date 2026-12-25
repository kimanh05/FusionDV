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
li x13, 0x707c8f4fdd248c75
li x14, 0x49a39ee8666797f8
li x15, 0x23aae7135d9a1060
li x16, 0x3ace6c5bca3148eb
li x17, 0x88325714e760dc25
li x18, 0x3e17729dca3c5902
li x19, 0xb3b0cdd8985803ff
li x20, 0xc8508ca98bf85467
li x8, 0xeeeb9be235d62f61
fmv.d.x f13, x8
li x8, 0x7458d496e9a0c3df
fmv.d.x f14, x8
li x8, 0xf76594a5cdbea057
fmv.d.x f15, x8
li x8, 0x16a1fa5351480120
fmv.d.x f16, x8
li x8, 0x3052c641be726e72
fmv.d.x f17, x8
li x8, 0x545807680c7320
fmv.d.x f18, x8
li x8, 0xeaec0175064f26da
fmv.d.x f19, x8
li x8, 0x7381c21f18eb1879
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a9110d64128d225
sd x10, 0(x9)
li x10, 0x11e187ed17b340fd
sd x10, 8(x9)
li x10, 0x4f9f53f3793385f0
sd x10, 16(x9)
li x10, 0xc7c32b381d9f95b1
sd x10, 24(x9)
li x10, 0x5028e12c18e58119
sd x10, 32(x9)
li x10, 0x9b5a469839f84f7a
sd x10, 40(x9)
li x10, 0x150872c7c9e585a9
sd x10, 48(x9)
li x10, 0x6efd355eb11fab1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x6
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff00000000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x16a1fa5351480120
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xeaec0175064f26da
fmv.d.x f19, x8
li x8, 0xffffffff5e785dca
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xffffffffca3c5902
li x14, 0x49a39ee8666797f8
li x15, 0x0
li x16, 0x3
li x17, 0x0
li x18, 0x3e17729dca3c5902
li x19, 0x3
li x20, 0xc8508ca98bf85467
csrrs x14, fflags, x0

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
