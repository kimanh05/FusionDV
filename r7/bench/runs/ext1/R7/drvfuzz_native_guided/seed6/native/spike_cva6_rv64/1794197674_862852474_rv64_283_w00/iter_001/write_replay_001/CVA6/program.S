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
li x13, 0xf3973788931793ab
li x14, 0x408f0eef2482669a
li x15, 0x604db237e460f6e3
li x16, 0x2f9eac92b84392c3
li x17, 0x501f57cd3a109aaa
li x18, 0x7e256a8cbecf239d
li x19, 0xc8f99a54b75796b8
li x20, 0xa6c38ee2de02e67d
li x8, 0xb529bf9320520cf5
fmv.d.x f13, x8
li x8, 0x5371edf3dd988285
fmv.d.x f14, x8
li x8, 0x74c890459c2b6102
fmv.d.x f15, x8
li x8, 0x1afcb629a4bc4af4
fmv.d.x f16, x8
li x8, 0x7057a234327b98de
fmv.d.x f17, x8
li x8, 0x1b4fbbca0acfa815
fmv.d.x f18, x8
li x8, 0x4b9dbeca42699139
fmv.d.x f19, x8
li x8, 0x39174de6336a05d9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7ebdd55df9dd8d5c
sd x10, 0(x9)
li x10, 0xb66dfc7c4406de0c
sd x10, 8(x9)
li x10, 0xd835a1155eef9b9c
sd x10, 16(x9)
li x10, 0xf66d293f21f0cb86
sd x10, 24(x9)
li x10, 0x2bbfd340605d7bac
sd x10, 32(x9)
li x10, 0x5e7986769c0bc012
sd x10, 40(x9)
li x10, 0x1245480ac010f3b4
sd x10, 48(x9)
li x10, 0x32b24dac464ad9eb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x32
sb x9, 0(x8)
li x8, 0xffffffff007fffff
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff807fffff
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff00000001
fmv.d.x f19, x8
li x8, 0xffffffff80000000
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffaf
li x10, 0x8fffffab
li x11, 0x8fffffdc
li x12, 0x8fffffc2
li x13, 0x15
li x14, 0x1
li x15, 0x1
li x16, 0x15
li x17, 0x38e38d8c
li x18, 0x15
li x19, 0x15
li x20, 0x15
fsqrt.s f15, f15, dyn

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
