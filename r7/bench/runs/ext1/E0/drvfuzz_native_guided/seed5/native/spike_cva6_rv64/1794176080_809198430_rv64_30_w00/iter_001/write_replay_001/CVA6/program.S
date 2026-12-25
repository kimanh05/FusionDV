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
li x13, 0x16f967d1f89eed40
li x14, 0xe68e0e4513bed9b0
li x15, 0x296fbe5c9c4757ce
li x16, 0x33d6eb0b4b18b652
li x17, 0x806103df3ae76968
li x18, 0x2a4e518d2d785e6a
li x19, 0xfc8fc2b1418dcce2
li x20, 0x424acb42e5d5475a
li x8, 0xe3591a8cc16407ab
fmv.d.x f13, x8
li x8, 0x634f2b460314b202
fmv.d.x f14, x8
li x8, 0x4ddf991597b1e725
fmv.d.x f15, x8
li x8, 0xa04b2fed01850e9d
fmv.d.x f16, x8
li x8, 0x74ba83701d808185
fmv.d.x f17, x8
li x8, 0x4ba591821fc6f382
fmv.d.x f18, x8
li x8, 0xbc1ff3e79a0bbc2
fmv.d.x f19, x8
li x8, 0x2b3caf5a0a0166be
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5f0e3d866125ffbc
sd x10, 0(x9)
li x10, 0xc749a7013987c826
sd x10, 8(x9)
li x10, 0x786e74dfb1c6fcdb
sd x10, 16(x9)
li x10, 0x6bff5f7beaae3b1e
sd x10, 24(x9)
li x10, 0xc720a92c651094b5
sd x10, 32(x9)
li x10, 0xa3664215ad5e989d
sd x10, 40(x9)
li x10, 0x4a728447e385c559
sd x10, 48(x9)
li x10, 0xfd49a75e6d407b7d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0xea72630d44365d01
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x7a406e054ba61236
fmv.d.x f15, x8
li x8, 0xfff0000000000001
fmv.d.x f16, x8
li x8, 0x204b2fed01850e9d
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0xea72630d44365d01
li x9, 0x8fffffad
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffcf
li x13, 0x0
li x14, 0x11
li x15, 0x0
li x16, 0x0
li x17, 0x0
li x18, 0x11
li x19, 0x0
li x20, 0x11
fdiv.d f13, f15, f13, dyn # Post data-sensitive cleanup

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
