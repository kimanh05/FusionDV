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
li x13, 0x10a8e8f23d803c21
li x14, 0x4061525da522f71a
li x15, 0x686b4d97778f59b8
li x16, 0x246cbba3d970832
li x17, 0x83fc43b1cebd053d
li x18, 0xb46e6afd2848f2b6
li x19, 0x6072df00db8dadee
li x20, 0x4aa2fe4e0e4604eb
li x8, 0x6c7f5567c65cd696
fmv.d.x f13, x8
li x8, 0x422ff2f8284cc61
fmv.d.x f14, x8
li x8, 0x5503258a6571bea9
fmv.d.x f15, x8
li x8, 0x5ac8b4823baf6283
fmv.d.x f16, x8
li x8, 0xaa8830a7f6b85155
fmv.d.x f17, x8
li x8, 0x295568799626afc
fmv.d.x f18, x8
li x8, 0x78dcc3f8baa6b0ce
fmv.d.x f19, x8
li x8, 0x5124eb758d6cd758
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf572a9feb7989024
sd x10, 0(x9)
li x10, 0xe788b374e87e4312
sd x10, 8(x9)
li x10, 0x2e3cda7be5bf1daf
sd x10, 16(x9)
li x10, 0x561697fde7f3df4d
sd x10, 24(x9)
li x10, 0x8b4e42c99b5ee62e
sd x10, 32(x9)
li x10, 0xfbb406774b75c995
sd x10, 40(x9)
li x10, 0x12d13c77fc25c673
sd x10, 48(x9)
li x10, 0x3d2beecd8b314927
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x9efa967183ac211e
fmv.d.x f13, x8
li x8, 0x422ff2f8284cc61
fmv.d.x f14, x8
li x8, 0xffffffff4df5a26d
fmv.d.x f15, x8
li x8, 0xffffffff7f800001
fmv.d.x f16, x8
li x8, 0xffffffffbf800000
fmv.d.x f17, x8
li x8, 0x97b55e428da8bbbb
fmv.d.x f18, x8
li x8, 0x78dcc3f8baa6b0ce
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x97b55e428da8bbbb
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xffffffffffffffbf
li x14, 0x0
li x15, 0x3
li x16, 0x0
li x17, 0xfffffffff6b85155
li x18, 0xffffffffffffffbf
li x19, 0x7fffffffffffffff
li x20, 0x0
fdiv.d f20, f13, f18, rup # Post data-sensitive cleanup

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
