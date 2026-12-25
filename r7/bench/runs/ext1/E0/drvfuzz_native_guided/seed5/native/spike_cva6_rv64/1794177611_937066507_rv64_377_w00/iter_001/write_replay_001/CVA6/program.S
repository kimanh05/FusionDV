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
li x13, 0x7c3c0a213e8710be
li x14, 0x81935f5d7319f6ca
li x15, 0xc62db587c61f1ac9
li x16, 0x441d8cb017d4e4c1
li x17, 0x3d89d9f3103af595
li x18, 0x9f527afedf292866
li x19, 0xe7c4cf43e109211f
li x20, 0x7a14b8929a49990c
li x8, 0xa1c015472d134a7f
fmv.d.x f13, x8
li x8, 0x161a44bc9cfabf2f
fmv.d.x f14, x8
li x8, 0xa91ef124a4a6861e
fmv.d.x f15, x8
li x8, 0x61b7cde9dc5e5da4
fmv.d.x f16, x8
li x8, 0xa16d491e6021aa97
fmv.d.x f17, x8
li x8, 0x2884d8c6767ff922
fmv.d.x f18, x8
li x8, 0x623f5ef5811d59cf
fmv.d.x f19, x8
li x8, 0x35eb75ad2bd0da43
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x74f3f73063365cee
sd x10, 0(x9)
li x10, 0x627a3753cb94c851
sd x10, 8(x9)
li x10, 0x21375bc57ea4802
sd x10, 16(x9)
li x10, 0xfe8df12c8cda907a
sd x10, 24(x9)
li x10, 0xd8f35d86c0e2e622
sd x10, 32(x9)
li x10, 0xbf5edce496227f79
sd x10, 40(x9)
li x10, 0x46a6b47932e320c3
sd x10, 48(x9)
li x10, 0xce7ebbc54aee6798
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0xa1c015472d134a7f
fmv.d.x f13, x8
li x8, 0x161a44bc9cfabf2f
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffffffc00000
fmv.d.x f16, x8
li x8, 0xa16d491e6021aa97
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x623f5ef5811d59cf
fmv.d.x f19, x8
li x8, 0xc1dffffe29000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffaf
li x10, 0x8fffffdd
li x11, 0x0
li x12, 0x0
li x13, 0x5555555555555555
li x14, 0x10
li x15, 0x0
li x16, 0x0
li x17, 0x0
li x18, 0x0
li x19, 0x0
li x20, 0x7fffffff
fdiv.s f17, f20, f15, rmm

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
