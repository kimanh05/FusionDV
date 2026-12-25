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
li x13, 0x32a396a225facc6a
li x14, 0x180380ad28d6368d
li x15, 0x9c4330f91c49d0ae
li x16, 0xab3e643a84bbcd24
li x17, 0xb9aff809c4894736
li x18, 0x571a8c769e9eae17
li x19, 0x963bcd03e9e266f
li x20, 0x74e4f0a0a042bb1b
li x8, 0xc6832bfd655be0ee
fmv.d.x f13, x8
li x8, 0xfa13154051080861
fmv.d.x f14, x8
li x8, 0x27197959d3a05e77
fmv.d.x f15, x8
li x8, 0x3632211a3bf45aef
fmv.d.x f16, x8
li x8, 0xbe46c8138f6212d4
fmv.d.x f17, x8
li x8, 0xdab76ac922718dbd
fmv.d.x f18, x8
li x8, 0x769a6a9c5dc18d7e
fmv.d.x f19, x8
li x8, 0x5f0d9590f79f31ac
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3d04f36e8f8ff7b
sd x10, 0(x9)
li x10, 0x257ea8d3e35535c0
sd x10, 8(x9)
li x10, 0x178d73e2b582dad1
sd x10, 16(x9)
li x10, 0x7bfee631a011c780
sd x10, 24(x9)
li x10, 0xe1434e2558c3be7e
sd x10, 32(x9)
li x10, 0x8ab69c0de187702c
sd x10, 40(x9)
li x10, 0x883bc84467cda9ad
sd x10, 48(x9)
li x10, 0x7aa1b82e6f54a707
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7a
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x8000000000000000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7f800001
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffffff800000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffb9
li x12, 0x0
li x13, 0x100
li x14, 0x10
li x15, 0x10
li x16, 0x10
li x17, 0x1000
li x18, 0x55555555
li x19, 0x10
li x20, 0x10
fdiv.s f20, f14, f17, rtz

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
