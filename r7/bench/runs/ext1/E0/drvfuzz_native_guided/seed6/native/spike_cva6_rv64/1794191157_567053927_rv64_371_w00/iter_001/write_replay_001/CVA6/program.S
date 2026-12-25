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
li x13, 0xfdfad8a56ad491bc
li x14, 0x1a7d8d9ea257b7b8
li x15, 0xd78ec2f35be20a16
li x16, 0x5e88028c4cf92941
li x17, 0xf8a82b9dec11c9d6
li x18, 0xf260bde7ae35e84b
li x19, 0x44cffc2082a5d98d
li x20, 0xe542a4275f0e1992
li x8, 0x69871678799550ff
fmv.d.x f13, x8
li x8, 0x9836c18487be84b3
fmv.d.x f14, x8
li x8, 0xb8010e4d1b9c50b6
fmv.d.x f15, x8
li x8, 0xc129978577ec9d71
fmv.d.x f16, x8
li x8, 0x455927cf513f4abd
fmv.d.x f17, x8
li x8, 0xd3bdeb55f63e81ec
fmv.d.x f18, x8
li x8, 0xf17b1403e1c75714
fmv.d.x f19, x8
li x8, 0xc24b63faee1f1f30
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd0b8ba6e039b191c
sd x10, 0(x9)
li x10, 0x95c8b1c8643777f7
sd x10, 8(x9)
li x10, 0x84c1935161204476
sd x10, 16(x9)
li x10, 0x7a79fc3637469b1a
sd x10, 24(x9)
li x10, 0xf51dd3df5e9db5e3
sd x10, 32(x9)
li x10, 0xac7ebf128f25fca5
sd x10, 40(x9)
li x10, 0x4b192e1ef134ce2a
sd x10, 48(x9)
li x10, 0xe93e96c8cb70d818
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff92bc34d5
fmv.d.x f14, x8
li x8, 0xffffffff4f000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x41e0000000000000
fmv.d.x f18, x8
li x8, 0xffffffff94eac9e7
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x92bc34d5
li x9, 0x8fffffcb
li x10, 0x8fffffac
li x11, 0x0
li x12, 0x8fffffac
li x13, 0x0
li x14, 0x7fffffff
li x15, 0x39b191c
li x16, 0x13
li x17, 0x13
li x18, 0xffffffff80000000
li x19, 0x13
li x20, 0xffffffffffffffff
fdiv.s f19, f19, f14, dyn # Post data-sensitive cleanup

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
