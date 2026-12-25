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
li x13, 0x65fb81263b27e80a
li x14, 0xafded4a80c2e6812
li x15, 0xa75ad5cfb7553183
li x16, 0x40962e42ed616e4a
li x17, 0x4285157b6915807a
li x18, 0xfb1f82d77adfb27c
li x19, 0x67e85093c2004f9f
li x20, 0x2ea975d76a005310
li x8, 0xa02ce8d56dd7b002
fmv.d.x f13, x8
li x8, 0x71e549b753920c9e
fmv.d.x f14, x8
li x8, 0x6cf661871a51eba6
fmv.d.x f15, x8
li x8, 0x49a031040e2b87d6
fmv.d.x f16, x8
li x8, 0xab8bef5a7ff98fa0
fmv.d.x f17, x8
li x8, 0xf69467f4b9b331ac
fmv.d.x f18, x8
li x8, 0x3187fbed616fb2f3
fmv.d.x f19, x8
li x8, 0xc0bb2256f61ff0c0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xee3ee0ad37562750
sd x10, 0(x9)
li x10, 0x868e8de8d5eda1ff
sd x10, 8(x9)
li x10, 0x5a7ab3f00c6fe95a
sd x10, 16(x9)
li x10, 0xe68a7a9599c355d0
sd x10, 24(x9)
li x10, 0xa0a4a27606a0dd24
sd x10, 32(x9)
li x10, 0x5c05542b450a50f8
sd x10, 40(x9)
li x10, 0xfb1cc628989d95c0
sd x10, 48(x9)
li x10, 0xe443879bc767462
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xe
sb x9, 0(x8)
li x8, 0x41efffffffe00000
fmv.d.x f13, x8
li x8, 0x0
fmv.d.x f14, x8
li x8, 0x5685b1f9dd0ec4ef
fmv.d.x f15, x8
li x8, 0xa862a35809d61ff2
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff00000000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x5685b1f9dd0ec4ef
li x9, 0x8fffffac
li x10, 0x8fffffad
li x11, 0x8fffffd6
li x12, 0x8fffffb1
li x13, 0xffffffff80000000
li x14, 0x0
li x15, 0x0
li x16, 0x13
li x17, 0xffffffffffffffff
li x18, 0x13
li x19, 0x0
li x20, 0x13
fdiv.d f17, f16, f15, rup # Post data-sensitive cleanup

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
