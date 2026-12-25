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
li x13, 0xa2ff34ea7988f842
li x14, 0x4e9b86cd3a5d2d37
li x15, 0xb4cf0752d57b154f
li x16, 0xc0ed8b27576d2c7c
li x17, 0xaa0c98109f896cd4
li x18, 0xbe5c144e59f6ae4c
li x19, 0x9f7402d3bd7dc2b8
li x20, 0x6ece65a921db4a91
li x8, 0x879a8173ba51cca2
fmv.d.x f13, x8
li x8, 0x2946cf7866947b13
fmv.d.x f14, x8
li x8, 0xf028c4e866a79c4b
fmv.d.x f15, x8
li x8, 0x4d1a5e316b0780e3
fmv.d.x f16, x8
li x8, 0x809fd40264fc827d
fmv.d.x f17, x8
li x8, 0xdd39ae18297ea717
fmv.d.x f18, x8
li x8, 0x31254e278d5028e9
fmv.d.x f19, x8
li x8, 0xc16496d1bfd50b24
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x45777af1822673f0
sd x10, 0(x9)
li x10, 0xfe208d2e14d4d085
sd x10, 8(x9)
li x10, 0x680af597ae49ef08
sd x10, 16(x9)
li x10, 0x5d54dc9881964c4
sd x10, 24(x9)
li x10, 0xedb17343efe8d4c2
sd x10, 32(x9)
li x10, 0x6be7e50ac2ef5113
sd x10, 40(x9)
li x10, 0xe65c95e8bfdf830a
sd x10, 48(x9)
li x10, 0xc630a09765ba77c9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x31254e278d5028e9
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0xffffffff4effffff
fmv.d.x f16, x8
li x8, 0xffffffff80000000
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff5f3e5c14
fmv.d.x f20, x8
li x8, 0x8fffffa9
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x13
li x14, 0x0
li x15, 0xffffffff80000000
li x16, 0xffffffffffffffff
li x17, 0xffffffff9f896cd5
li x18, 0x0
li x19, 0x13
li x20, 0x13
fdiv.s f16, f15, f18, dyn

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
