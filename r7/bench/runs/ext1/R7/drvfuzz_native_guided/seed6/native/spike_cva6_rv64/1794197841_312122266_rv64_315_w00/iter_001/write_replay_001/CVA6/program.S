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
li x13, 0x11435eccc020514f
li x14, 0xa8b7348a6724e204
li x15, 0x652280ee6c6a2bf
li x16, 0x3a1f1ee2e7116a59
li x17, 0xd74d37e56f32b729
li x18, 0xd1180a0ceea104b7
li x19, 0x374c711e24160b7b
li x20, 0x7227b71f88f68517
li x8, 0x6f16becd35fec61d
fmv.d.x f13, x8
li x8, 0x6053c17bd0c1e2b6
fmv.d.x f14, x8
li x8, 0xa343cef1f823fb0e
fmv.d.x f15, x8
li x8, 0xb45f7b1290bae69
fmv.d.x f16, x8
li x8, 0x8e0afe183e54af3f
fmv.d.x f17, x8
li x8, 0x3b7b85c861bee8f
fmv.d.x f18, x8
li x8, 0xe57815f0192a9854
fmv.d.x f19, x8
li x8, 0x7ff22e6bf5d65611
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4082ad03b61011cd
sd x10, 0(x9)
li x10, 0xc094534763b07d51
sd x10, 8(x9)
li x10, 0xb18f86317513453f
sd x10, 16(x9)
li x10, 0x4a8255f4980ac73
sd x10, 24(x9)
li x10, 0xf51f644250c2b3fd
sd x10, 32(x9)
li x10, 0x7ac9d803b1e1b114
sd x10, 40(x9)
li x10, 0x2c44ffad6799d06
sd x10, 48(x9)
li x10, 0x8ceb0d7dbf93829e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0xffffffff7f800001
fmv.d.x f13, x8
li x8, 0xffffffff7f800001
fmv.d.x f14, x8
li x8, 0xa343cef1f823fb0e
fmv.d.x f15, x8
li x8, 0xe57815f0192a9853
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff4068c3d3
fmv.d.x f18, x8
li x8, 0xffffffff3262dad9
fmv.d.x f19, x8
li x8, 0x7ff22e6bf5d65611
fmv.d.x f20, x8
li x8, 0x4068c3d3
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffd5
li x12, 0x0
li x13, 0xffffffff80000000
li x14, 0xffffffffffffffff
li x15, 0xffffffffec422271
li x16, 0x11
li x17, 0xffffffff80000000
li x18, 0x7ff0000000000001
li x19, 0x374c711e24160b7b
li x20, 0x7fffffff
fdiv.s f20, f19, f18, rmm # Post data-sensitive cleanup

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
