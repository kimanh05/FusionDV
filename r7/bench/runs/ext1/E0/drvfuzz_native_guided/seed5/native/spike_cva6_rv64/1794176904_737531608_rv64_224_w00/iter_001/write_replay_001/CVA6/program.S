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
li x13, 0x3adb9303fb88f14f
li x14, 0x93636e4e2a7731fc
li x15, 0x597ba126f6cbe78d
li x16, 0x434c0f30115ae732
li x17, 0x2b5552364a3b465f
li x18, 0xa4517c8f503caeb
li x19, 0xe2a477edca94f02d
li x20, 0xa96cb3eaf5958ba1
li x8, 0x7139c0766098e1e6
fmv.d.x f13, x8
li x8, 0x63fc926dec064ac3
fmv.d.x f14, x8
li x8, 0xb5efe9169300e3f
fmv.d.x f15, x8
li x8, 0xfdc73a9c3aaa51b8
fmv.d.x f16, x8
li x8, 0x75d1eb83b6c84daa
fmv.d.x f17, x8
li x8, 0x6569f221cde0c6c2
fmv.d.x f18, x8
li x8, 0x8b7075c352f8c749
fmv.d.x f19, x8
li x8, 0xd9717d20251f8455
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ad511328c7c4d14
sd x10, 0(x9)
li x10, 0xa287576ca6662b90
sd x10, 8(x9)
li x10, 0xc06cddde84eb4a6a
sd x10, 16(x9)
li x10, 0x2c7003b3ee56a73c
sd x10, 24(x9)
li x10, 0xbc74c4fef67dda72
sd x10, 32(x9)
li x10, 0x9bdf384ad1ed2a0c
sd x10, 40(x9)
li x10, 0xebb5edbc8e34b2aa
sd x10, 48(x9)
li x10, 0x463d69e8eb55a2f2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x46
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f15, x8
li x8, 0x8000000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f17, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f18, x8
li x8, 0xffffffff7f800000
fmv.d.x f19, x8
li x8, 0xffffffff4f7ffffe
fmv.d.x f20, x8
li x8, 0x8fffffbe
li x9, 0x8fffffac
li x10, 0x8fffffa8
li x11, 0x8fffffbf
li x12, 0x8fffffce
li x13, 0x15
li x14, 0xfffffffffffffe97
li x15, 0x55555570
li x16, 0x5555555555555415
li x17, 0x15
li x18, 0x7fffffffffffffff
li x19, 0x15
li x20, 0x5555555555555555
fdiv.s f17, f20, f14, dyn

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
