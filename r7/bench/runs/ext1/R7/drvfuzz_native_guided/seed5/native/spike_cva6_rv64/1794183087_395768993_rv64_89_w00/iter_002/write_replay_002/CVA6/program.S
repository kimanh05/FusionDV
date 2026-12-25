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
li x13, 0x3477b63774abdfac
li x14, 0x6f6fd038dd15b7f1
li x15, 0xb09a3aa3adb63c48
li x16, 0x377db3e1994d9936
li x17, 0xefda9b4462bf91ed
li x18, 0xab39ac6f99214dec
li x19, 0xaf45f92296201e52
li x20, 0x727b84522a203120
li x8, 0xa5687044e13a00af
fmv.d.x f13, x8
li x8, 0x5a98902857c63891
fmv.d.x f14, x8
li x8, 0xdac6afa4bbad1f8b
fmv.d.x f15, x8
li x8, 0xbd56912e37340a75
fmv.d.x f16, x8
li x8, 0x247a6159606193f9
fmv.d.x f17, x8
li x8, 0xc1c771ed2485451d
fmv.d.x f18, x8
li x8, 0xf6ab12e80c5182b
fmv.d.x f19, x8
li x8, 0x37f318bc61856725
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6b81976ff7f7d73d
sd x10, 0(x9)
li x10, 0xfabe3953ef64e66f
sd x10, 8(x9)
li x10, 0xacdd8d66eed91fc1
sd x10, 16(x9)
li x10, 0xec900f77f60329ee
sd x10, 24(x9)
li x10, 0xe9eeecb60e1f4c3
sd x10, 32(x9)
li x10, 0x84b0bd1ba9c4969a
sd x10, 40(x9)
li x10, 0xb54615ea2d16f2bc
sd x10, 48(x9)
li x10, 0xb301efb7d85c4726
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff80000000
fmv.d.x f14, x8
li x8, 0x7fefffffffffffff
fmv.d.x f15, x8
li x8, 0xfffffffff8385422
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0x7fefffffffffffff
fmv.d.x f19, x8
li x8, 0xffffffff8387166b
fmv.d.x f20, x8
li x8, 0xf8385422
li x9, 0x8fffffdf
li x10, 0x8fffffb8
li x11, 0x8fffffb9
li x12, 0x8fffffac
li x13, 0x87b1eefcb79f8cee
li x14, 0x11
li x15, 0x0
li x16, 0x15
li x17, 0x0
li x18, 0xffffffffffffffff
li x19, 0xffffffffffff2000
li x20, 0x7fffffff
fdiv.s f16, f20, f16, rup # Post data-sensitive cleanup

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
