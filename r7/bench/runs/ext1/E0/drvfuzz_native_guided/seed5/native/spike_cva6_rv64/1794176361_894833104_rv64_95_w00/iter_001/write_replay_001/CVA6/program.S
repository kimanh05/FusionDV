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
li x13, 0xffa01bad71694f68
li x14, 0xd520811779a135bf
li x15, 0x498a509491c48abe
li x16, 0xaa93dba4665f901a
li x17, 0x50bc1043b2027a9f
li x18, 0xa389f554ce8ccf3f
li x19, 0xbb400ea61157872
li x20, 0xba3480b93a673854
li x8, 0x22f508425bfd8de7
fmv.d.x f13, x8
li x8, 0x46b4eb384e360428
fmv.d.x f14, x8
li x8, 0x4b2519876fb9dadd
fmv.d.x f15, x8
li x8, 0x2ef17431d3b45652
fmv.d.x f16, x8
li x8, 0xc52bd0a9b4c2b98d
fmv.d.x f17, x8
li x8, 0x95c72e2e20724566
fmv.d.x f18, x8
li x8, 0xededbd6ee711b48
fmv.d.x f19, x8
li x8, 0xcaa96d8871841576
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7e8ade460d21a500
sd x10, 0(x9)
li x10, 0x5a3423442cd91113
sd x10, 8(x9)
li x10, 0xfe5ca91357034bcf
sd x10, 16(x9)
li x10, 0xc7695940ff719854
sd x10, 24(x9)
li x10, 0xf064b8e64cbe6260
sd x10, 32(x9)
li x10, 0x8ccb8f0278ad203a
sd x10, 40(x9)
li x10, 0x57ead9e285c0f16a
sd x10, 48(x9)
li x10, 0x1d7f054dff778e4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x1
sb x9, 0(x8)
li x8, 0xffffffff41880000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x0
fmv.d.x f16, x8
li x8, 0xffffffff41d80000
fmv.d.x f17, x8
li x8, 0xfff8000000000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0x403b000000000000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x8fffffb8
li x10, 0x8fffffbe
li x11, 0x8fffffc5
li x12, 0x0
li x13, 0x1b
li x14, 0x7fffffff
li x15, 0xaaaaaaaaaaaaaaaa
li x16, 0x1b
li x17, 0x1b
li x18, 0x7fffffff
li x19, 0xffffffffffffffff
li x20, 0xffffffffffffffee
fdiv.s f17, f13, f14, dyn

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
