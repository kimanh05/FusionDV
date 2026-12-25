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
li x13, 0x2af6879e33a5ab7e
li x14, 0x2b2bb8b7bc0bcc48
li x15, 0x3dd066c0d739242
li x16, 0xc3aac130e7bb8d65
li x17, 0xc1f2f49b67d4837a
li x18, 0x8fd050ad5ee8b2cf
li x19, 0xfcf9c4ad31a41254
li x20, 0x3827089e8dd04ba5
li x8, 0xe06a63860a5bc1f8
fmv.d.x f13, x8
li x8, 0x4d9f43c9b297d179
fmv.d.x f14, x8
li x8, 0xb74b5e8d948a13fe
fmv.d.x f15, x8
li x8, 0x95549b0e6c5c87ea
fmv.d.x f16, x8
li x8, 0x34fe7aeb207872b4
fmv.d.x f17, x8
li x8, 0xcf3ecb491653c2f7
fmv.d.x f18, x8
li x8, 0x24e116bded9b0810
fmv.d.x f19, x8
li x8, 0x8094791eae85d1f8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7f8c7b6787b5b365
sd x10, 0(x9)
li x10, 0x290c9be73730ecf6
sd x10, 8(x9)
li x10, 0xf57a6b3e9f448ae8
sd x10, 16(x9)
li x10, 0x9f6d07dc4575b898
sd x10, 24(x9)
li x10, 0xf9113217eff4e82a
sd x10, 32(x9)
li x10, 0x61fb4d3412143a8d
sd x10, 40(x9)
li x10, 0xec89d69aa3bed3e3
sd x10, 48(x9)
li x10, 0x763f588a44260db2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x76
sb x9, 0(x8)
li x8, 0x4035000000000000
fmv.d.x f13, x8
li x8, 0x4035000000000000
fmv.d.x f14, x8
li x8, 0xffffffff7f800001
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x1
fmv.d.x f17, x8
li x8, 0x1e60000000000000
fmv.d.x f18, x8
li x8, 0x1e60000000000000
fmv.d.x f19, x8
li x8, 0x0
fmv.d.x f20, x8
li x8, 0x8fffffb5
li x9, 0x0
li x10, 0x8fffffb9
li x11, 0x8fffffb8
li x12, 0x8fffffb1
li x13, 0x0
li x14, 0x15
li x15, 0x0
li x16, 0xfffffff580000000
li x17, 0x2e
li x18, 0xffffffff80000000
li x19, 0x15
li x20, 0x0
fsqrt.s f16, f14, rne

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
