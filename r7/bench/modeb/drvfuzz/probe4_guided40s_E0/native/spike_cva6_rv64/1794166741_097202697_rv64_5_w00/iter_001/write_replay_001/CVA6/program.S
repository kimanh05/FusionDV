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
li x13, 0x950765f7dbd53f8
li x14, 0x8f618fff1be23967
li x15, 0xf82e69c8868cd571
li x16, 0x2475fc73ccfdc461
li x17, 0xd060ca58a76705a8
li x18, 0x2056b89370c8ad8b
li x19, 0x3a886b8287859588
li x20, 0xb15dcf5971347419
li x8, 0x188a6f97d3570fd9
fmv.d.x f13, x8
li x8, 0x1a116ee1d99308f7
fmv.d.x f14, x8
li x8, 0xb1da58beb3e756fd
fmv.d.x f15, x8
li x8, 0xc84f8c1b9d7595e6
fmv.d.x f16, x8
li x8, 0x711b1df5925db23e
fmv.d.x f17, x8
li x8, 0xfe5f835104a10512
fmv.d.x f18, x8
li x8, 0xc0267ce76b70c71f
fmv.d.x f19, x8
li x8, 0xecc2925eb657fe56
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa69c32da3e027412
sd x10, 0(x9)
li x10, 0xe405f75ce70ef2ba
sd x10, 8(x9)
li x10, 0xd330eed901bafeea
sd x10, 16(x9)
li x10, 0xb642a3ebe9d729a1
sd x10, 24(x9)
li x10, 0xae96c0fdf3ec3a60
sd x10, 32(x9)
li x10, 0xaa19554410f78e40
sd x10, 40(x9)
li x10, 0x5fc76a85d881cb4c
sd x10, 48(x9)
li x10, 0x4701178b189fe24c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x47
sb x9, 0(x8)
li x8, 0x188a6f97d3570fd9
fmv.d.x f13, x8
li x8, 0x1a116ee1d99308f7
fmv.d.x f14, x8
li x8, 0xb1da58beb3e756fd
fmv.d.x f15, x8
li x8, 0xc84f8c1b9d7595e6
fmv.d.x f16, x8
li x8, 0x711b1df5925db23e
fmv.d.x f17, x8
li x8, 0xfe5f835104a10512
fmv.d.x f18, x8
li x8, 0xc0267ce76b70c71f
fmv.d.x f19, x8
li x8, 0xc1de5ccaa3c00000
fmv.d.x f20, x8
li x8, 0x8fffffd8
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffa9
li x12, 0x0
li x13, 0x950765f7dbd53f8
li x14, 0x8f618fff1be23967
li x15, 0xf82e69c8868cd571
li x16, 0xffffffffffffff96
li x17, 0xd060ca58a76705a8
li x18, 0xacd2ef5309fee2db
li x19, 0x0
li x20, 0x1e000
fdiv.d f16, f17, f13, rtz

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
