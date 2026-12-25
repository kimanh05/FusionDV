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
li x13, 0x147cabcec135157b
li x14, 0xcbf49c36c54823b7
li x15, 0x64b539b91a12c345
li x16, 0xed766a67d9d512ac
li x17, 0x9150d6a0ab7ebcb0
li x18, 0x778f88fa5a8f2bf5
li x19, 0x633e386cf615d50e
li x20, 0xe6c352e759099bdf
li x8, 0x8b1f32fc5055a94d
fmv.d.x f13, x8
li x8, 0xe419b233c384fb8b
fmv.d.x f14, x8
li x8, 0xc839d8392fcdb870
fmv.d.x f15, x8
li x8, 0xe6e5aa792d8c8fa4
fmv.d.x f16, x8
li x8, 0x1c568a46c0404fce
fmv.d.x f17, x8
li x8, 0xe194513f18dd1c4e
fmv.d.x f18, x8
li x8, 0x85246927764ae7b2
fmv.d.x f19, x8
li x8, 0xced77cb20ca1c020
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7ae3bf29f0b15850
sd x10, 0(x9)
li x10, 0x15eba34e235a68e8
sd x10, 8(x9)
li x10, 0x6809b4a73b31f23b
sd x10, 16(x9)
li x10, 0xe7e020588d81b8c6
sd x10, 24(x9)
li x10, 0x61a742c76c074bc4
sd x10, 32(x9)
li x10, 0x4ca952717d079594
sd x10, 40(x9)
li x10, 0xc20fe95e333c8b76
sd x10, 48(x9)
li x10, 0xd059ae03ae86ee3f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7f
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
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0xffffffff33067eb9
fmv.d.x f13, x8
li x8, 0x8000000000000000
fmv.d.x f14, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f15, x8
li x8, 0x3f2862b67fd1f175
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff26585a58
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x57faaba5d622af59
fmv.d.x f20, x8
li x8, 0x26585a58
li x9, 0x0
li x10, 0x8fffffc0
li x11, 0x8fffffb3
li x12, 0x8fffffa9
li x13, 0x0
li x14, 0x15
li x15, 0x0
li x16, 0x0
li x17, 0x15
li x18, 0x15
li x19, 0x15
li x20, 0x8000000000000000
fdiv.s f16, f13, f18, dyn # Post data-sensitive cleanup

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
