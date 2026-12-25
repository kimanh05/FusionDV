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
li x13, 0xeba7b0fb62572536
li x14, 0xaad953d166688d8a
li x15, 0xe2e9feb24913b09a
li x16, 0x6fcfc2fdb20051c5
li x17, 0x3b4dd3c17ad4a359
li x18, 0x3039df9af38e578f
li x19, 0x210694b7374ba59c
li x20, 0x6388552a7eb59463
li x8, 0x16a5cda59abc8f04
fmv.d.x f13, x8
li x8, 0x90878ec019dcdb18
fmv.d.x f14, x8
li x8, 0x9e4e19efb1d3a10f
fmv.d.x f15, x8
li x8, 0x4d79864f5764ba80
fmv.d.x f16, x8
li x8, 0x4362a90b0fb92bfa
fmv.d.x f17, x8
li x8, 0x391550f85d739055
fmv.d.x f18, x8
li x8, 0xcdd865a5a31669d2
fmv.d.x f19, x8
li x8, 0xa75826c101acfdf9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x60d18f45b4469b46
sd x10, 0(x9)
li x10, 0xf3635244795db02d
sd x10, 8(x9)
li x10, 0xe4c6a73dcf7f96f2
sd x10, 16(x9)
li x10, 0xa17c20709b12a73c
sd x10, 24(x9)
li x10, 0xde603d310f277fc1
sd x10, 32(x9)
li x10, 0xa295c37f72a67361
sd x10, 40(x9)
li x10, 0x5f89ed0a7dd2016a
sd x10, 48(x9)
li x10, 0x91f95eab89f8bdec
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x1
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xcdd865a5a31669d2
fmv.d.x f19, x8
li x8, 0xffffffff5e40e77e
fmv.d.x f20, x8
li x8, 0x8fffffb6
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x13
li x15, 0x0
li x16, 0x3
li x17, 0x3b4dd3c17ad4a359
li x18, 0x3039df9af38e578f
li x19, 0x9b46
li x20, 0x0
fdiv.s f16, f16, f16, dyn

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
