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
li x13, 0xbaad8d0f65354a6
li x14, 0xa68d192fb08daaac
li x15, 0xf33a32b7a612abc1
li x16, 0x321460287c0fb12
li x17, 0x3fd620e0726922fb
li x18, 0x465ce33965ce84c1
li x19, 0x31ef1e4ccfb5f5e2
li x20, 0xb739a923ea010a5d
li x8, 0x96f4fd33e686f7f8
fmv.d.x f13, x8
li x8, 0x12cca0ec160558b2
fmv.d.x f14, x8
li x8, 0xb873f4bd5cf3233a
fmv.d.x f15, x8
li x8, 0x4ce83d8aa0760662
fmv.d.x f16, x8
li x8, 0x19a9c740afb1b32b
fmv.d.x f17, x8
li x8, 0xcd807a0ca3798d68
fmv.d.x f18, x8
li x8, 0x8969373a229d34a7
fmv.d.x f19, x8
li x8, 0xc8f6e011cd281982
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ce9db7ebcaf37b5
sd x10, 0(x9)
li x10, 0x27060f508e6676c5
sd x10, 8(x9)
li x10, 0xf16878d7dd96fcc0
sd x10, 16(x9)
li x10, 0x2351f752b4e37cb3
sd x10, 24(x9)
li x10, 0x3026e17af67cc3c
sd x10, 32(x9)
li x10, 0x112f99d8aa650c04
sd x10, 40(x9)
li x10, 0xf64da8e8bc88d58e
sd x10, 48(x9)
li x10, 0x9c5c59027c7bf5ec
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x96f4fd33e686f7f8
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xb873f4bd5cf3233a
fmv.d.x f15, x8
li x8, 0x4ce83d8aa0760661
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff55494d8c
fmv.d.x f18, x8
li x8, 0xffffffff60d0f7c8
fmv.d.x f19, x8
li x8, 0xc8f6e011cd281982
fmv.d.x f20, x8
li x8, 0x55494d8c
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xbaad8d0f65354a6
li x14, 0x7fffffff
li x15, 0x8cb5cd4859ed5440
li x16, 0x321460287c0fb12
li x17, 0x1
li x18, 0x7ff0000000000001
li x19, 0x31ef1e4ccfb5f5e2
li x20, 0x0
fdiv.s f15, f19, f18, dyn # Post data-sensitive cleanup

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
