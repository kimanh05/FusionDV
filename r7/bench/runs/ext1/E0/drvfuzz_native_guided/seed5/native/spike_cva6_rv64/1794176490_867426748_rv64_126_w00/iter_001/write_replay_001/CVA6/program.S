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
li x13, 0xc6c200d63e20273b
li x14, 0xc27fce01e485dc29
li x15, 0x4559bad0a3468a1e
li x16, 0x9b60bc655f4df6ef
li x17, 0x89168f06f0071b21
li x18, 0x592f8565dd94dfe
li x19, 0x4ec6f0fec4bcec38
li x20, 0xbeb9e46c0a787a1f
li x8, 0x3b18b7cce5eba0b3
fmv.d.x f13, x8
li x8, 0x3ed8d9bc486c24d2
fmv.d.x f14, x8
li x8, 0x6d785546624d75ad
fmv.d.x f15, x8
li x8, 0xe6cebfe6a2dedc4b
fmv.d.x f16, x8
li x8, 0x586734a4f62f896c
fmv.d.x f17, x8
li x8, 0x4e5f22d907621356
fmv.d.x f18, x8
li x8, 0x235866eddd01542a
fmv.d.x f19, x8
li x8, 0x655815c99b25fca6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x790e1b25863fca73
sd x10, 0(x9)
li x10, 0x9593c1effafe729f
sd x10, 8(x9)
li x10, 0xfdb2951077cd9dcb
sd x10, 16(x9)
li x10, 0x46f3fa9fc9521899
sd x10, 24(x9)
li x10, 0x6449b8d823a12d4
sd x10, 32(x9)
li x10, 0xba97953d1f726d27
sd x10, 40(x9)
li x10, 0x1b1099b900cc66ad
sd x10, 48(x9)
li x10, 0xd047c8c3bbb4eeff
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x0
fmv.d.x f13, x8
li x8, 0x0
fmv.d.x f14, x8
li x8, 0x6d785546624d75ad
fmv.d.x f15, x8
li x8, 0xffffffff00000001
fmv.d.x f16, x8
li x8, 0x586734a4f62f896c
fmv.d.x f17, x8
li x8, 0xffffffff007fffff
fmv.d.x f18, x8
li x8, 0x235866eddd01542a
fmv.d.x f19, x8
li x8, 0xffffffff007fffff
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x3e20273b
li x15, 0x0
li x16, 0xffffffff80000000
li x17, 0xffffffff80000000
li x18, 0x10
li x19, 0x5555555555555555
li x20, 0x3e20273b
fdiv.s f13, f15, f17, rdn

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
