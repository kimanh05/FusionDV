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
li x13, 0x9cc44e559d10b3f
li x14, 0x6fbca40ce1c0250c
li x15, 0x971d279e5e464397
li x16, 0x9ae3c48599681de8
li x17, 0x34e80d6b84871b61
li x18, 0xd010e7f0d5364454
li x19, 0xd6224c48c514a987
li x20, 0xa23dcbd19a78acf2
li x8, 0xdc705a0384716c2f
fmv.d.x f13, x8
li x8, 0x21ceeb0ebf369072
fmv.d.x f14, x8
li x8, 0xbcd5e7fe299eb29b
fmv.d.x f15, x8
li x8, 0x995c23ee2f6722b2
fmv.d.x f16, x8
li x8, 0x10c8be1f611b41ae
fmv.d.x f17, x8
li x8, 0xc786e3f782a66a77
fmv.d.x f18, x8
li x8, 0x32a137eb60d4a951
fmv.d.x f19, x8
li x8, 0xff3835637fa233e4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1d31d3939d0dc0d7
sd x10, 0(x9)
li x10, 0x548000aabb9caa71
sd x10, 8(x9)
li x10, 0x5aa3934608ddc0f9
sd x10, 16(x9)
li x10, 0xf808c228741d97d0
sd x10, 24(x9)
li x10, 0x1360954b17e683d1
sd x10, 32(x9)
li x10, 0xf5720b0b5059b3cb
sd x10, 40(x9)
li x10, 0x221bfb30ea96abb6
sd x10, 48(x9)
li x10, 0x48427166201f153c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x48
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7f800001
fmv.d.x f14, x8
li x8, 0xffffffff526d2b65
fmv.d.x f15, x8
li x8, 0xffffffff9def9eaf
fmv.d.x f16, x8
li x8, 0x0
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff80000000
fmv.d.x f20, x8
li x8, 0x526d2b65
li x9, 0x0
li x10, 0x8fffffd2
li x11, 0x0
li x12, 0x0
li x13, 0x10
li x14, 0x0
li x15, 0x10
li x16, 0xffffffffffffffff
li x17, 0xffffffffffffffff
li x18, 0x0
li x19, 0x0
li x20, 0x0
fdiv.s f15, f16, f15, dyn # Post data-sensitive cleanup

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
