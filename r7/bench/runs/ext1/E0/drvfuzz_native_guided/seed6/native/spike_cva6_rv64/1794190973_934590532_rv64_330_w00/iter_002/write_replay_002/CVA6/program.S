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
li x13, 0xb1b87b2519a5cc46
li x14, 0x8e3af7ae1f66d395
li x15, 0x9e0060c1ee366e0d
li x16, 0x6374539f64fe69a
li x17, 0xc0ed41fee72a67db
li x18, 0xeaecc2e5841c079a
li x19, 0x74ccbcdca2242de1
li x20, 0xe46b8e65dcaaa5a0
li x8, 0x4d39adfb0034e6e3
fmv.d.x f13, x8
li x8, 0xbbd57ab78363e792
fmv.d.x f14, x8
li x8, 0xde1c763b4e4f3607
fmv.d.x f15, x8
li x8, 0xfe7aca20f572a06
fmv.d.x f16, x8
li x8, 0x9a8f99d4aa1ebc56
fmv.d.x f17, x8
li x8, 0x6321d63a96f7e017
fmv.d.x f18, x8
li x8, 0x278392d97d4cbb32
fmv.d.x f19, x8
li x8, 0xf82ccb0f9e728b8c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1320725475f5242f
sd x10, 0(x9)
li x10, 0xb95d5aaaf76cd6dc
sd x10, 8(x9)
li x10, 0x99aa38d2e530fb2e
sd x10, 16(x9)
li x10, 0x88cff996c6d2b231
sd x10, 24(x9)
li x10, 0xbdb97fd40d0074bb
sd x10, 32(x9)
li x10, 0x7c283a4e2ee03142
sd x10, 40(x9)
li x10, 0xcaa5f8973f04328f
sd x10, 48(x9)
li x10, 0x401f4edc79f436d1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x40
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffffd27ff970
fmv.d.x f14, x8
li x8, 0x8000000000000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffff362ae578
fmv.d.x f17, x8
li x8, 0xffffffff47cfb4c7
fmv.d.x f18, x8
li x8, 0xffffffff8d221ad4
fmv.d.x f19, x8
li x8, 0xffffffff5f6aecc3
fmv.d.x f20, x8
li x8, 0x47cfb4c7
li x9, 0x0
li x10, 0x8fffffde
li x11, 0x8fffffbc
li x12, 0x8fffffb0
li x13, 0x0
li x14, 0x3f
li x15, 0x13
li x16, 0x13
li x17, 0xfffffffffffff
li x18, 0x13
li x19, 0x0
li x20, 0x13
fdiv.s f20, f19, f18, rup # Post data-sensitive cleanup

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
