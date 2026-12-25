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
li x13, 0x6673adb78f535f30
li x14, 0x54f8e3ac10565afc
li x15, 0xf587d458c81ad8bf
li x16, 0x40893463d5f5e992
li x17, 0x8fac072b38b3de1
li x18, 0x991012639a1f82bd
li x19, 0x544b7cfd85cc9b16
li x20, 0xe6e8a21432e02569
li x8, 0xe5b830e2af8dbf63
fmv.d.x f13, x8
li x8, 0xb91c839706fc06c9
fmv.d.x f14, x8
li x8, 0xe310dc189a6644d4
fmv.d.x f15, x8
li x8, 0x6203e34b37224e85
fmv.d.x f16, x8
li x8, 0x7a4ab4592d8d302b
fmv.d.x f17, x8
li x8, 0x847b7c29364e62f6
fmv.d.x f18, x8
li x8, 0x199ff0768f8e3709
fmv.d.x f19, x8
li x8, 0x627f0b89c7df6819
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe0abce806c92a10e
sd x10, 0(x9)
li x10, 0x9656951210bc6556
sd x10, 8(x9)
li x10, 0x55aabbfc8d52bce7
sd x10, 16(x9)
li x10, 0xc044b212c6dc9b44
sd x10, 24(x9)
li x10, 0xbbd44196d6ac1b72
sd x10, 32(x9)
li x10, 0xa0daf842c2f641d5
sd x10, 40(x9)
li x10, 0x39462a983a4e00cd
sd x10, 48(x9)
li x10, 0xde00f284d7c98fdc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x7ff0000000000001
fmv.d.x f13, x8
li x8, 0x8000000000000000
fmv.d.x f14, x8
li x8, 0xffffffff4e86cb65
fmv.d.x f15, x8
li x8, 0xffffffffbefecb3e
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff00000000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0xbefecb3e
li x9, 0x8fffffb5
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x7fffffff
li x14, 0x11
li x15, 0xffffffff80000000
li x16, 0x7fffffff
li x17, 0x11
li x18, 0xffffffffffffffff
li x19, 0x1
li x20, 0x11
fdiv.s f13, f15, f16, rup # Post data-sensitive cleanup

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
