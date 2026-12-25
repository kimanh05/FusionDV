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
li x13, 0xa7ab7977dd226c30
li x14, 0x52a5124d3b50caaa
li x15, 0xb726aac17c21198e
li x16, 0xac0d93d757539ec9
li x17, 0xa19bfeb375cfe783
li x18, 0x996735e418d345e8
li x19, 0xfed4097a2f6685a5
li x20, 0xb8c809077da02d1e
li x8, 0x947726de032be9d2
fmv.d.x f13, x8
li x8, 0x46c64a85e0741ed5
fmv.d.x f14, x8
li x8, 0x13cf246cf084caad
fmv.d.x f15, x8
li x8, 0x913df1792d9f2b04
fmv.d.x f16, x8
li x8, 0x8e6fcd9b987457b1
fmv.d.x f17, x8
li x8, 0x6b9d06fa3c58c00
fmv.d.x f18, x8
li x8, 0xcfac4061d591d64b
fmv.d.x f19, x8
li x8, 0x3ce599bba0f2f22f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe3a6a3f94026536b
sd x10, 0(x9)
li x10, 0xe3ec798cf5167b60
sd x10, 8(x9)
li x10, 0x21c15ea8b5ba158a
sd x10, 16(x9)
li x10, 0xdef3aff75348fb63
sd x10, 24(x9)
li x10, 0x99df9fd4d029d63d
sd x10, 32(x9)
li x10, 0xfbe382fd66039d8e
sd x10, 40(x9)
li x10, 0x7b517b4d405db2c5
sd x10, 48(x9)
li x10, 0xd83686ae268dd4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x0
sb x9, 0(x8)
li x8, 0xffffffff7f800001
fmv.d.x f13, x8
li x8, 0x46c64a85e0741ed5
fmv.d.x f14, x8
li x8, 0xffffffff00000001
fmv.d.x f15, x8
li x8, 0x913df1792d9f2b04
fmv.d.x f16, x8
li x8, 0x8e6fcd9b987457b1
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff7f800001
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffba
li x10, 0x0
li x11, 0x8fffffd8
li x12, 0x0
li x13, 0x7fffffff
li x14, 0x0
li x15, 0x13
li x16, 0xfffffffffffffffb
li x17, 0x13
li x18, 0x13
li x19, 0x1
li x20, 0x0
fsqrt.s f13, f15, rup # Post data-sensitive cleanup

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
