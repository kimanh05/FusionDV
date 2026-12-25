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
li x13, 0x2bb74da90c21e618
li x14, 0xe2fe9f757a29fbeb
li x15, 0x1db6bc30208d2968
li x16, 0xba7761c041b6bee9
li x17, 0x138cd41525a0d7c7
li x18, 0x589f78f9d3dca53b
li x19, 0x607c66b32e7df194
li x20, 0x249e1a9e7deca4e1
li x8, 0xfa453719df187eba
fmv.d.x f13, x8
li x8, 0x12583934c836a88d
fmv.d.x f14, x8
li x8, 0xb33bf728fa795563
fmv.d.x f15, x8
li x8, 0xb5c4f4adda0cca07
fmv.d.x f16, x8
li x8, 0x6ac89b25c8d0a962
fmv.d.x f17, x8
li x8, 0x34baaa9b88fd1d2b
fmv.d.x f18, x8
li x8, 0x87b8a23fcac543bb
fmv.d.x f19, x8
li x8, 0x660dedbf46488fbb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd915ce45c4594c45
sd x10, 0(x9)
li x10, 0x3791b153939e356f
sd x10, 8(x9)
li x10, 0x349060ecc8bf35d5
sd x10, 16(x9)
li x10, 0x82daf87e5e80e8c1
sd x10, 24(x9)
li x10, 0xb1243db1aa33681a
sd x10, 32(x9)
li x10, 0xc221c7db5eecd8b1
sd x10, 40(x9)
li x10, 0x6876116e1f7e9dc
sd x10, 48(x9)
li x10, 0xb8970b5ca54a27fa
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0xffffffff007fffff
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffff00000000
fmv.d.x f17, x8
li x8, 0xffffffff4235f898
fmv.d.x f18, x8
li x8, 0xfffffffffffff
fmv.d.x f19, x8
li x8, 0xffffffff5f58499e
fmv.d.x f20, x8
li x8, 0x5f58499e
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffb2
li x13, 0x8000000000000000
li x14, 0x0
li x15, 0x11
li x16, 0x8
li x17, 0x0
li x18, 0xffffffffffffffff
li x19, 0x1
li x20, 0x11
fdiv.s f18, f18, f20, dyn # Post data-sensitive cleanup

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
