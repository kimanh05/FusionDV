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
li x13, 0xa52e28f7b8d9bdc8
li x14, 0x31060d69c4e0afa5
li x15, 0xd6d082fa1bede069
li x16, 0x7e17f6884a0261b9
li x17, 0x8076dafde0bb98a9
li x18, 0x5c541ad7a6889bcb
li x19, 0x6017dd0a01865352
li x20, 0x43ac3055eba1059a
li x8, 0xd074729e401433e6
fmv.d.x f13, x8
li x8, 0x8ac256e8a78a928d
fmv.d.x f14, x8
li x8, 0x5d256413ceb2652d
fmv.d.x f15, x8
li x8, 0xddb1633c7dfb434e
fmv.d.x f16, x8
li x8, 0xa71b2da73a9e20b1
fmv.d.x f17, x8
li x8, 0x5f94cc1693eee8b6
fmv.d.x f18, x8
li x8, 0xa7afa18d7a78f673
fmv.d.x f19, x8
li x8, 0xe619f9b91bb4cc74
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2cf3ae82637e9625
sd x10, 0(x9)
li x10, 0x57f24f241c0ae432
sd x10, 8(x9)
li x10, 0xf5e8f0ea1a19f358
sd x10, 16(x9)
li x10, 0xc1cad924962f00df
sd x10, 24(x9)
li x10, 0xee089a20b3db70b8
sd x10, 32(x9)
li x10, 0x491efe92dd9f6409
sd x10, 40(x9)
li x10, 0xb67e89cc746fbd77
sd x10, 48(x9)
li x10, 0x7d3dd6942bf0c7ba
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7d
sb x9, 0(x8)
li x8, 0xd454ef82dd432dd0
fmv.d.x f13, x8
li x8, 0xffffffffa44e7ab1
fmv.d.x f14, x8
li x8, 0xffffffffe360f268
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0xffffffff4f000000
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0xffffffff244e7ab1
fmv.d.x f19, x8
li x8, 0xc6d77456256a9a6e
fmv.d.x f20, x8
li x8, 0xc6d77456256a9a6e
li x9, 0x8fffffae
li x10, 0x8fffffb7
li x11, 0x8fffffaa
li x12, 0x8fffffc6
li x13, 0xffffffffffffffff
li x14, 0x13
li x15, 0x13
li x16, 0x55
li x17, 0xffffffffffffffec
li x18, 0x0
li x19, 0x8000000000000000
li x20, 0x1000
fdiv.d f15, f13, f20, rup # Post data-sensitive cleanup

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
