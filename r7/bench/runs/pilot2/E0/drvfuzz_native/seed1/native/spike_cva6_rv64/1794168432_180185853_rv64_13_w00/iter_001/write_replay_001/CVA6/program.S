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
li x13, 0xeeea19ac449647dc
li x14, 0xbf966bbbf11bf26d
li x15, 0xc3d57e2d5acc0b78
li x16, 0x4ca65ae23a46d57a
li x17, 0x335363a2d1dc772
li x18, 0xe62bebca14a201de
li x19, 0x795bb01cd30b7f76
li x20, 0x88d09709cc4704da
li x8, 0xc3c4d4159f7abe2b
fmv.d.x f13, x8
li x8, 0x741c2175ab00e59f
fmv.d.x f14, x8
li x8, 0x270c6192ac0302eb
fmv.d.x f15, x8
li x8, 0xf7659fc82d79ebf3
fmv.d.x f16, x8
li x8, 0x7445c5cd82b60492
fmv.d.x f17, x8
li x8, 0x6431eb944bce8934
fmv.d.x f18, x8
li x8, 0xdf17cd7e5f5edaf8
fmv.d.x f19, x8
li x8, 0x2133257c8cfc9216
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa968d3da0cefc2c9
sd x10, 0(x9)
li x10, 0xd4a78110aae05868
sd x10, 8(x9)
li x10, 0x2c398046d3ff611c
sd x10, 16(x9)
li x10, 0x5cf5e9df8c58e550
sd x10, 24(x9)
li x10, 0xb9629090f6929faa
sd x10, 32(x9)
li x10, 0x6d40af6c23fd6cc8
sd x10, 40(x9)
li x10, 0x8d3fc4e5e9c10bce
sd x10, 48(x9)
li x10, 0x2363da418b7e820a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x23
sb x9, 0(x8)
li x8, 0x4ca65ae23a46d57a
fmv.d.x f13, x8
li x8, 0x741c2175ab00e59f
fmv.d.x f14, x8
li x8, 0x270c6192ac0302eb
fmv.d.x f15, x8
li x8, 0xf7659fc82d79ebf3
fmv.d.x f16, x8
li x8, 0x7445c5cd82b60492
fmv.d.x f17, x8
li x8, 0x6431eb944bce8934
fmv.d.x f18, x8
li x8, 0xdf17cd7e5f5edaf8
fmv.d.x f19, x8
li x8, 0x2133257c8cfc9216
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x8fffffad
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x7fffffff
li x14, 0xffffffffffffffff
li x15, 0x0
li x16, 0x4ca65ae23a46d57a
li x17, 0x335363a2d1dc772
li x18, 0x8000000000000000
li x19, 0x10
li x20, 0x88d09709cc4704da
fsqrt.d f17, f14, rmm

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
