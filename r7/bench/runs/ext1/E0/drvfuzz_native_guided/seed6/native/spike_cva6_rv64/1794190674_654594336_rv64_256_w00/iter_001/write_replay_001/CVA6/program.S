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
li x13, 0xb6e8fcb633601c4a
li x14, 0x7ee0c1e1f53cd354
li x15, 0xd6d163d6f74c98fb
li x16, 0x41913dbb261a1446
li x17, 0x4c08726c2990b221
li x18, 0x869db88016b340cb
li x19, 0x1bb438ba03ec05e
li x20, 0xccf950a8f7fde659
li x8, 0x424f62f0b8e4f957
fmv.d.x f13, x8
li x8, 0x1bc0be8e08baeb3a
fmv.d.x f14, x8
li x8, 0xd8fbdd09a1384577
fmv.d.x f15, x8
li x8, 0x8cab00de02631e94
fmv.d.x f16, x8
li x8, 0x3b42ca02caa4d79f
fmv.d.x f17, x8
li x8, 0x39107d150174595d
fmv.d.x f18, x8
li x8, 0xa33b36a436faf05f
fmv.d.x f19, x8
li x8, 0x35f621e2f7829e3f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x31bd733b4f26bc74
sd x10, 0(x9)
li x10, 0x6425ca9245783c3a
sd x10, 8(x9)
li x10, 0x63aecb0ef3a2aee
sd x10, 16(x9)
li x10, 0xb9c168a0c4b296a5
sd x10, 24(x9)
li x10, 0x76f41d77275fe33b
sd x10, 32(x9)
li x10, 0x7597bdb14c1a4c63
sd x10, 40(x9)
li x10, 0x311d4c957b257f7e
sd x10, 48(x9)
li x10, 0x3bfecf9aef7856a2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x1
fmv.d.x f16, x8
li x8, 0xffffffff7f800001
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xa33b36a436faf05f
fmv.d.x f19, x8
li x8, 0x1
fmv.d.x f20, x8
li x8, 0x8fffffc4
li x9, 0x0
li x10, 0x8fffffad
li x11, 0x8fffffcc
li x12, 0x0
li x13, 0x8000000000000000
li x14, 0x0
li x15, 0x60daeb9e74c725bf
li x16, 0x1
li x17, 0x1
li x18, 0x13
li x19, 0x3fffffff8
li x20, 0x13
fsqrt.s f16, f20, dyn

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
