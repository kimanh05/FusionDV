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
li x13, 0xf6316fc19e65e90e
li x14, 0xb638186375ba2434
li x15, 0xd430cb863f72eda9
li x16, 0x3b6663d052a076c2
li x17, 0xad98a5c26e19d52c
li x18, 0xb3d61da0097f90a7
li x19, 0x94cfb81c38ca11d9
li x20, 0x8ffa8bc0ca943d4e
li x8, 0xeba8713231e45445
fmv.d.x f13, x8
li x8, 0xb038c3117962dc7c
fmv.d.x f14, x8
li x8, 0x8e1026c1b7baa03e
fmv.d.x f15, x8
li x8, 0x4154404520ff206f
fmv.d.x f16, x8
li x8, 0xfc1f96983575b82e
fmv.d.x f17, x8
li x8, 0x76344bc58ee53609
fmv.d.x f18, x8
li x8, 0xadb28c3426ab815d
fmv.d.x f19, x8
li x8, 0xce8ed02ce950c35f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe0311df22df6bda1
sd x10, 0(x9)
li x10, 0x933ae5e75266fa90
sd x10, 8(x9)
li x10, 0x711a6148734f839b
sd x10, 16(x9)
li x10, 0x5c9e4faf356b3808
sd x10, 24(x9)
li x10, 0xf90bb17dfa11f7c2
sd x10, 32(x9)
li x10, 0xa779830379a04970
sd x10, 40(x9)
li x10, 0x38f59b98e440250a
sd x10, 48(x9)
li x10, 0x262f9f6b98945745
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x26
sb x9, 0(x8)
li x8, 0x698198fb3b5e2b84
fmv.d.x f13, x8
li x8, 0xffffffff7f800001
fmv.d.x f14, x8
li x8, 0xffffffff7f800001
fmv.d.x f15, x8
li x8, 0xffffffff007ffffe
fmv.d.x f16, x8
li x8, 0xffffffff7f800001
fmv.d.x f17, x8
li x8, 0x76344bc58ee53609
fmv.d.x f18, x8
li x8, 0xbfdc4bc4b7acfbbb
fmv.d.x f19, x8
li x8, 0xffffffff7f800001
fmv.d.x f20, x8
li x8, 0x698198fb3b5e2b84
li x9, 0x0
li x10, 0x8fffffc9
li x11, 0x0
li x12, 0x0
li x13, 0xaaaaaaaaaaaaaaaa
li x14, 0xffffffffffffffff
li x15, 0x11
li x16, 0x11
li x17, 0x0
li x18, 0x11
li x19, 0x4109ad58
li x20, 0x5555555555555571
fdiv.d f15, f19, f13, dyn # Post data-sensitive cleanup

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
