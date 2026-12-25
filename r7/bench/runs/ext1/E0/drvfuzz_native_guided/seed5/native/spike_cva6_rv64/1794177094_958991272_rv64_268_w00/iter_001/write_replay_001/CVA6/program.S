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
li x13, 0x82ec16532347ea59
li x14, 0x319c9e5be2872b0
li x15, 0xe26544da8bd88dee
li x16, 0x9c0d8a067af5f7a
li x17, 0xe422fa65dae9e17a
li x18, 0x3c039ba723517d7d
li x19, 0x57a5e8b9fcb2f27e
li x20, 0xa070d9481ca605ea
li x8, 0x4f0e7d28dfd53afd
fmv.d.x f13, x8
li x8, 0xacc82eaa67dd7c7
fmv.d.x f14, x8
li x8, 0xdac8d076c3ae74c2
fmv.d.x f15, x8
li x8, 0xb1db40700f6e899b
fmv.d.x f16, x8
li x8, 0xa658be00865c96a5
fmv.d.x f17, x8
li x8, 0x3365e89e32d8195f
fmv.d.x f18, x8
li x8, 0x6eec1762db4418be
fmv.d.x f19, x8
li x8, 0x90b634166b679af9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x257c58f20fcbd85a
sd x10, 0(x9)
li x10, 0x3819f765acda4cf0
sd x10, 8(x9)
li x10, 0xfb66fc2d1615230b
sd x10, 16(x9)
li x10, 0x749efcf057aa6910
sd x10, 24(x9)
li x10, 0xe518ed05d2f99237
sd x10, 32(x9)
li x10, 0xa9f9cdeaef236368
sd x10, 40(x9)
li x10, 0xef60d3b40200e478
sd x10, 48(x9)
li x10, 0x348dbe5471d1f4bd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8000000000000000
fmv.d.x f13, x8
li x8, 0xacc82eaa67dd7c7
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffffcf000000
fmv.d.x f16, x8
li x8, 0x8000000000000000
fmv.d.x f17, x8
li x8, 0xffffffff00000001
fmv.d.x f18, x8
li x8, 0x6eec1762db4418be
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x8fffffac
li x11, 0x0
li x12, 0x8fffffb9
li x13, 0xaaaaaaaaaa000000
li x14, 0xffffffffffffffff
li x15, 0x11
li x16, 0x0
li x17, 0x11
li x18, 0x2
li x19, 0xffffffffffffffff
li x20, 0x0
fdiv.s f18, f19, f19, dyn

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
