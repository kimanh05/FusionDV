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
li x13, 0x3bfd7faea651d4cf
li x14, 0x6b2f79267a89beb9
li x15, 0xa9afedf4139c9460
li x16, 0x816f33fb0ef1f6b8
li x17, 0xf37b5345121ed932
li x18, 0xa8361eda064c0560
li x19, 0xf1d3effcc6425ab0
li x20, 0x4b258e98ca2f0eec
li x8, 0x62947b6572feed21
fmv.d.x f13, x8
li x8, 0x80e2386dc1ec7731
fmv.d.x f14, x8
li x8, 0xeed2721467bac495
fmv.d.x f15, x8
li x8, 0x99f57aa435110b6e
fmv.d.x f16, x8
li x8, 0x26137443b672d1b5
fmv.d.x f17, x8
li x8, 0xdf18fe14369504cc
fmv.d.x f18, x8
li x8, 0xd247da3bbfb46194
fmv.d.x f19, x8
li x8, 0x883bf884d2a6a1f9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1ceac5371caf6c47
sd x10, 0(x9)
li x10, 0x8efb8e78ed519284
sd x10, 8(x9)
li x10, 0xce12194600482ee7
sd x10, 16(x9)
li x10, 0x30ee9291ce706a6b
sd x10, 24(x9)
li x10, 0xf67b598b19b880d
sd x10, 32(x9)
li x10, 0x99c30ba50f481010
sd x10, 40(x9)
li x10, 0x78d68f4dffde020e
sd x10, 48(x9)
li x10, 0xb79fa49f326b94bb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0xffffffffff800000
fmv.d.x f13, x8
li x8, 0xffffffff039883a2
fmv.d.x f14, x8
li x8, 0xffffffffbf800000
fmv.d.x f15, x8
li x8, 0xffffffff5f000000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff96e71d45
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x96e71d45
li x9, 0x8fffffcb
li x10, 0x8fffffd9
li x11, 0x0
li x12, 0x0
li x13, 0x7fffffffffffffff
li x14, 0x13
li x15, 0x16000
li x16, 0xf9435e50d79435e6
li x17, 0x13
li x18, 0xfffffffffffffffd
li x19, 0x13
li x20, 0x13
fdiv.s f20, f14, f19, dyn # Post data-sensitive cleanup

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
