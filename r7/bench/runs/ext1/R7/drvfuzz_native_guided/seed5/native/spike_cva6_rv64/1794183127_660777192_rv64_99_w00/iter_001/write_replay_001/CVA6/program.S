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
li x13, 0x5095df21f2234d48
li x14, 0x5a72ede4e4f3f062
li x15, 0x8002de68a355c791
li x16, 0xf9f2480d7ba104fc
li x17, 0xc6bf5a6494aa6532
li x18, 0x422b80d187fd9d71
li x19, 0xeb9fe069e2ca2784
li x20, 0x7712d97ba7895147
li x8, 0x79ffdce14a579c1e
fmv.d.x f13, x8
li x8, 0x56c7e246eeedbb2a
fmv.d.x f14, x8
li x8, 0xb224309c5eeb7c5e
fmv.d.x f15, x8
li x8, 0xd0c60a588866d23e
fmv.d.x f16, x8
li x8, 0x672b85efd2c3c5a6
fmv.d.x f17, x8
li x8, 0xed67d1c4d1d9c0bc
fmv.d.x f18, x8
li x8, 0xa1d07932f598f9c3
fmv.d.x f19, x8
li x8, 0xc6bd82268f4becaf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb7c43d45d0882fd1
sd x10, 0(x9)
li x10, 0x26a2378998ca1248
sd x10, 8(x9)
li x10, 0xa925146d47e60b09
sd x10, 16(x9)
li x10, 0xb2aff9d98cd483d
sd x10, 24(x9)
li x10, 0xec6d901db7f0a071
sd x10, 32(x9)
li x10, 0x7c461cff5ec8fa99
sd x10, 40(x9)
li x10, 0x7751b0c8d846c1c
sd x10, 48(x9)
li x10, 0x292452420dca0395
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x29
sb x9, 0(x8)
li x8, 0x79ffdce14a579c1e
fmv.d.x f13, x8
li x8, 0x56c7e246eeedbb2a
fmv.d.x f14, x8
li x8, 0xffffffff4f7d3831
fmv.d.x f15, x8
li x8, 0xd0c60a588866d23e
fmv.d.x f16, x8
li x8, 0x672b85efd2c3c5a6
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0xa1d07932f598f9c3
fmv.d.x f19, x8
li x8, 0xffffffff7f800001
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x100
li x14, 0x71
li x15, 0x8002de68a355c791
li x16, 0x7fffffffffffffff
li x17, 0x0
li x18, 0x0
li x19, 0x19
li x20, 0x7fffffffffffffff
fdiv.s f18, f18, f14, dyn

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
