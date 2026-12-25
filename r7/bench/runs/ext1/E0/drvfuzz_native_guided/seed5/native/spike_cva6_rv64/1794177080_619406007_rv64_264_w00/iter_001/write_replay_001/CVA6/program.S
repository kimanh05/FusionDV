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
li x13, 0xef44db963d34f487
li x14, 0x1054f87f2fd8e303
li x15, 0x63ab3906f28dd8b
li x16, 0x451d45f9c64a4980
li x17, 0xba1c59e800334664
li x18, 0x4c25baa74bf98809
li x19, 0xc7a4f70073d64969
li x20, 0x3fb1eac5c560a2e8
li x8, 0xfd468ed12a4ded2f
fmv.d.x f13, x8
li x8, 0x69a1ee0c2b7a22cc
fmv.d.x f14, x8
li x8, 0x82fe1bbc03cdd5e6
fmv.d.x f15, x8
li x8, 0x1a6da012647e18a4
fmv.d.x f16, x8
li x8, 0xfa3ac25cb9b44376
fmv.d.x f17, x8
li x8, 0x35f887cfa3ac342a
fmv.d.x f18, x8
li x8, 0xb171c8cce815227d
fmv.d.x f19, x8
li x8, 0x1d8a864ad54459c3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5e7b30b3178a5e3f
sd x10, 0(x9)
li x10, 0x29f09bfd33bb4558
sd x10, 8(x9)
li x10, 0x93bca825e52b8f70
sd x10, 16(x9)
li x10, 0x4c99678db9be181c
sd x10, 24(x9)
li x10, 0xda7178cf6ca55d58
sd x10, 32(x9)
li x10, 0x2871161a53d9fce3
sd x10, 40(x9)
li x10, 0x16ab217e2569e8cc
sd x10, 48(x9)
li x10, 0x169386387c04276f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x11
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
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x16
sb x9, 0(x8)
li x8, 0xfff0000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7f800001
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffff7f800001
fmv.d.x f17, x8
li x8, 0xffffffffdf000000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff80000000
fmv.d.x f20, x8
li x8, 0xfff0000000000000
li x9, 0x8fffffb3
li x10, 0x8fffffac
li x11, 0x8fffffc0
li x12, 0x8fffffaf
li x13, 0x0
li x14, 0x80000010
li x15, 0xfffffffffffffffd
li x16, 0x11
li x17, 0x7fffffff
li x18, 0x11
li x19, 0xffffffffffffffff
li x20, 0x11
fsqrt.s f14, f13, rdn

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
