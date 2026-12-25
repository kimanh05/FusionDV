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
li x13, 0xbaac32088763e5c
li x14, 0xc9b40c17e29c93be
li x15, 0x79ea9647bfa2f5e
li x16, 0x2b8ab17a63d022ae
li x17, 0x54079a2b268ff31f
li x18, 0x6b80d917a84cdd12
li x19, 0x9bbcc8d9b52f35c4
li x20, 0x5edadadf025337c3
li x8, 0x78ebadfdbea05708
fmv.d.x f13, x8
li x8, 0xa07f231f28e9dac5
fmv.d.x f14, x8
li x8, 0x25e8cf83d897b344
fmv.d.x f15, x8
li x8, 0x92f6dd28522f29b9
fmv.d.x f16, x8
li x8, 0x9ac4b5bd86e2fe51
fmv.d.x f17, x8
li x8, 0xa466b768a33b56e8
fmv.d.x f18, x8
li x8, 0xb8f88db71d0e7521
fmv.d.x f19, x8
li x8, 0x41cc587e541241bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x845172edbb30297d
sd x10, 0(x9)
li x10, 0x84f5269d7cd27652
sd x10, 8(x9)
li x10, 0xf540144769fd64c2
sd x10, 16(x9)
li x10, 0x487ddd0e299137fd
sd x10, 24(x9)
li x10, 0xca165932c3e13a51
sd x10, 32(x9)
li x10, 0x97c83ebccccf8cef
sd x10, 40(x9)
li x10, 0xe36350a59dad75af
sd x10, 48(x9)
li x10, 0x731aa5fdf7a67472
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x73
sb x9, 0(x8)
li x8, 0x0
fmv.d.x f13, x8
li x8, 0xffffffff00000000
fmv.d.x f14, x8
li x8, 0x8000000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffff20d2006a
fmv.d.x f17, x8
li x8, 0x8000000000000000
fmv.d.x f18, x8
li x8, 0xffffffff5effffff
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffb3
li x12, 0x8fffffc5
li x13, 0x11
li x14, 0xffffffffffffffff
li x15, 0x11
li x16, 0xffffffffffffffe1
li x17, 0x7fffffffffffffff
li x18, 0x6a000000
li x19, 0x11
li x20, 0x11
fdiv.s f20, f20, f19, dyn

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
