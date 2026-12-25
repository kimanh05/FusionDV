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
li x13, 0x9dd92dd725ce9e4b
li x14, 0xd30ca50426e9b9ec
li x15, 0x76a930ca707cbc2d
li x16, 0xdd0b2ca1bba6e347
li x17, 0xc3c4a1a4479531e3
li x18, 0xa94d648fe876b2d8
li x19, 0xc0cbaff6c008e899
li x20, 0x7bc389a0fe5526f2
li x8, 0x1df18995e6d45738
fmv.d.x f13, x8
li x8, 0x9a62db0eb7e42f65
fmv.d.x f14, x8
li x8, 0x1bfcbe091ea192d3
fmv.d.x f15, x8
li x8, 0x1997899bace0c185
fmv.d.x f16, x8
li x8, 0x56743820e608a4fd
fmv.d.x f17, x8
li x8, 0x7f8e94461ab1cbb6
fmv.d.x f18, x8
li x8, 0xfbacd6a6fc2a59e2
fmv.d.x f19, x8
li x8, 0xb0db2198d0ed0287
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3664f4d3a61b5bb4
sd x10, 0(x9)
li x10, 0x1a3c9408f0f91bc8
sd x10, 8(x9)
li x10, 0x7ca4f25879b731bb
sd x10, 16(x9)
li x10, 0xc970a9fd063a569b
sd x10, 24(x9)
li x10, 0x791bac590952cb46
sd x10, 32(x9)
li x10, 0x51d6f349659953ae
sd x10, 40(x9)
li x10, 0xc461792a19fc90e3
sd x10, 48(x9)
li x10, 0xa6fb4e0e5683994e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x13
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
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0xffffffff46d21f0e
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffff00000013
fmv.d.x f17, x8
li x8, 0xfffffffffffff
fmv.d.x f18, x8
li x8, 0xffffffffe85779a0
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0xe85779a0
li x9, 0x8fffffab
li x10, 0x8fffffd8
li x11, 0x8fffffb0
li x12, 0x8fffffc2
li x13, 0x13
li x14, 0xffffffffffffffff
li x15, 0x13
li x16, 0x7fffffff
li x17, 0x13
li x18, 0x7fffffff
li x19, 0x0
li x20, 0x13
fdiv.s f15, f13, f19, dyn # Post data-sensitive cleanup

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
