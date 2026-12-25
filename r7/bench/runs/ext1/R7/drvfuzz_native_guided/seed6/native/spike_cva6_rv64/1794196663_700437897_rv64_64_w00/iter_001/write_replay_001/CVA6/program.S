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
li x13, 0x2f9cd9f3b8ebbae6
li x14, 0x763d4ed1ff486bf
li x15, 0xa2b67fd8c736c38
li x16, 0xb8337542c813370
li x17, 0xcbe1f246b772a28d
li x18, 0xd0a073f4c113cca8
li x19, 0xe21fe21a5143b280
li x20, 0xd18210b1d90525c8
li x8, 0x19845bb6620bd871
fmv.d.x f13, x8
li x8, 0x9373df6d982951c5
fmv.d.x f14, x8
li x8, 0x4079c17e3029b428
fmv.d.x f15, x8
li x8, 0xc65228362d44a76
fmv.d.x f16, x8
li x8, 0x26aca474f58ec02e
fmv.d.x f17, x8
li x8, 0x896e007771a6bf82
fmv.d.x f18, x8
li x8, 0x3d683571d946bd6c
fmv.d.x f19, x8
li x8, 0xd95a2fbdecaba62b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfe5d35c778a42ce5
sd x10, 0(x9)
li x10, 0x9828bd51f811438e
sd x10, 8(x9)
li x10, 0x916afe55345a46c3
sd x10, 16(x9)
li x10, 0x7a3e94d3550efde6
sd x10, 24(x9)
li x10, 0xbd3cc2c43f6f1239
sd x10, 32(x9)
li x10, 0xb1e2f58bbda18283
sd x10, 40(x9)
li x10, 0xb43a5972803713c
sd x10, 48(x9)
li x10, 0x44683cd8083a3985
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x44
sb x9, 0(x8)
li x8, 0xffffffffffc00000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff3b728d42
fmv.d.x f15, x8
li x8, 0xffffffffa1e1e193
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0x791e1a636a6dfe71
fmv.d.x f19, x8
li x8, 0xef7b7a5060d1034b
fmv.d.x f20, x8
li x8, 0xa1e1e193
li x9, 0x8fffffb6
li x10, 0x0
li x11, 0x8fffffb1
li x12, 0x0
li x13, 0x0
li x14, 0xfffffffffffffffe
li x15, 0x1
li x16, 0xffffffffffffffff
li x17, 0x11
li x18, 0x11
li x19, 0x11
li x20, 0x1
fdiv.s f19, f15, f16, rdn # Post data-sensitive cleanup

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
