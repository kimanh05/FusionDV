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
li x13, 0x7d7b97510bc4a682
li x14, 0xf4c499b8d2243fa4
li x15, 0x25cb2e13359d6de0
li x16, 0x168822d7a76fa7dd
li x17, 0x47a0113f090a123a
li x18, 0xa3f2b0df4ff1b47f
li x19, 0x92d0a03fcd2ae4b6
li x20, 0x1852578e0992ac06
li x8, 0x6316983aac14ccf8
fmv.d.x f13, x8
li x8, 0x52e0d0cc17119c40
fmv.d.x f14, x8
li x8, 0x2f73e7a534f35585
fmv.d.x f15, x8
li x8, 0x2c0f5ed05dd25715
fmv.d.x f16, x8
li x8, 0xcddd02eee785938d
fmv.d.x f17, x8
li x8, 0x8de8ff406bf19eb
fmv.d.x f18, x8
li x8, 0xdcf34ad97795e66d
fmv.d.x f19, x8
li x8, 0x323fdf4b6277aec
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5351fca39f230236
sd x10, 0(x9)
li x10, 0xe5bce463570f2ccd
sd x10, 8(x9)
li x10, 0xec66b3f3988bf1d3
sd x10, 16(x9)
li x10, 0x44b1732fdccbec14
sd x10, 24(x9)
li x10, 0x3fc13f8f3d603e3e
sd x10, 32(x9)
li x10, 0x413e4d95fc3d0a2f
sd x10, 40(x9)
li x10, 0x33928adaccbbf47b
sd x10, 48(x9)
li x10, 0x195a040065630949
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x19
sb x9, 0(x8)
li x8, 0xffffffff9cfae072
fmv.d.x f13, x8
li x8, 0xffffffffbf800000
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffffe6e138cd
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0xffffffff7f800000
fmv.d.x f19, x8
li x8, 0x323fdf4b6277aec
fmv.d.x f20, x8
li x8, 0x9cfae072
li x9, 0x8fffffae
li x10, 0x8fffffbb
li x11, 0x8fffffb6
li x12, 0x8fffffb1
li x13, 0x0
li x14, 0x0
li x15, 0x10
li x16, 0x32
li x17, 0x10
li x18, 0xffffffffffffffff
li x19, 0x10
li x20, 0x10
csrrs x20, fflags, x0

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
