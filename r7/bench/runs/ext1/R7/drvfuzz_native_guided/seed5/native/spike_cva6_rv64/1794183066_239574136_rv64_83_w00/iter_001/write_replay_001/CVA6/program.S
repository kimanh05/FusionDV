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
li x13, 0x939e86d265201960
li x14, 0xf9ca5c637d02c6d7
li x15, 0x126e25e99213592d
li x16, 0xfcd853079e2a1eb4
li x17, 0x35b446f30351ad43
li x18, 0xf1f23a23851025a6
li x19, 0xfe2182b2105e852e
li x20, 0x67307e68e52accf8
li x8, 0x271fcf164388827
fmv.d.x f13, x8
li x8, 0xca7008ab192fd54b
fmv.d.x f14, x8
li x8, 0x9a51f6f0ddb765b7
fmv.d.x f15, x8
li x8, 0xe02679edaf43d52b
fmv.d.x f16, x8
li x8, 0x762f7cdc2a036aea
fmv.d.x f17, x8
li x8, 0x5d06d9bfd94a46b5
fmv.d.x f18, x8
li x8, 0xe0faf777286cf88b
fmv.d.x f19, x8
li x8, 0xa1bc86a45a21f3e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9e1f6e80abf2a5e3
sd x10, 0(x9)
li x10, 0x4e360f4a91c40aed
sd x10, 8(x9)
li x10, 0xb29daeed0af12e4d
sd x10, 16(x9)
li x10, 0x2a48b153dca957bc
sd x10, 24(x9)
li x10, 0xc9e3833fdd20df38
sd x10, 32(x9)
li x10, 0xfb5fd7f69fa33b79
sd x10, 40(x9)
li x10, 0x119f9d3739c8dfab
sd x10, 48(x9)
li x10, 0x4755acfb60869555
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x47
sb x9, 0(x8)
li x8, 0x1
fmv.d.x f13, x8
li x8, 0x7fefffffffffffff
fmv.d.x f14, x8
li x8, 0x75b91408ae10c46b
fmv.d.x f15, x8
li x8, 0xe02679edaf43d52b
fmv.d.x f16, x8
li x8, 0x762f7cdc2a036aea
fmv.d.x f17, x8
li x8, 0xffffffffffc00000
fmv.d.x f18, x8
li x8, 0x7fefffffffffffff
fmv.d.x f19, x8
li x8, 0xfff0000000000000
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x8fffffad
li x11, 0x0
li x12, 0x0
li x13, 0x11
li x14, 0x7fffffffffffffff
li x15, 0xffffffff80000000
li x16, 0xffffffffffffffff
li x17, 0x17
li x18, 0x13
li x19, 0x13
li x20, 0xffffffffffffffff
fsqrt.s f19, f17, dyn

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
