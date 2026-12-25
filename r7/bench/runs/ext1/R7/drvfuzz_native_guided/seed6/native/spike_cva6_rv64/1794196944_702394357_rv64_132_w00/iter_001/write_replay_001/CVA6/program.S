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
li x13, 0xa9a66e60cd1d3589
li x14, 0x6929aed60f6039fc
li x15, 0xa3f1d9e8d92d94b
li x16, 0xd347180eafa3c356
li x17, 0x92813877f6d37afa
li x18, 0x38e2dcf9625b27f5
li x19, 0x961179b897ab9c04
li x20, 0xd1b6e27f163a7149
li x8, 0x9cf193d5c6f3d9af
fmv.d.x f13, x8
li x8, 0x946357b37c696ae1
fmv.d.x f14, x8
li x8, 0x342908a8170df9e0
fmv.d.x f15, x8
li x8, 0x2d536da6427bba83
fmv.d.x f16, x8
li x8, 0x554038cb0fa48593
fmv.d.x f17, x8
li x8, 0x5d382bf344606c32
fmv.d.x f18, x8
li x8, 0xf9375cb421941521
fmv.d.x f19, x8
li x8, 0xd1295d5f639373fb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1bea9218d7824ba3
sd x10, 0(x9)
li x10, 0x8e6c55776e3a863c
sd x10, 8(x9)
li x10, 0x6a242e903d3a36d6
sd x10, 16(x9)
li x10, 0x42259d824ba3ba4c
sd x10, 24(x9)
li x10, 0x56da9d91b80903c9
sd x10, 32(x9)
li x10, 0xc110cad885428e95
sd x10, 40(x9)
li x10, 0xd0c9b4633855a3bc
sd x10, 48(x9)
li x10, 0x3d132c47a9e4cd6c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x1
fmv.d.x f14, x8
li x8, 0x43d5555555555555
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x0
fmv.d.x f17, x8
li x8, 0x43d5555555555555
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x8fffffb8
li x9, 0x8fffffbf
li x10, 0x8fffffa9
li x11, 0x8fffffb6
li x12, 0x8fffffdb
li x13, 0xffffffff80000018
li x14, 0x0
li x15, 0x17
li x16, 0x8000000000000000
li x17, 0x2
li x18, 0xd7824ba3
li x19, 0xffffffffffffffff
li x20, 0x1
fsqrt.s f16, f17, rtz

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
