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
li x13, 0x3327911f5c6ebe79
li x14, 0xd8a2409fa91eeae0
li x15, 0x1971e15bc38920f5
li x16, 0xab33d18d1b993930
li x17, 0x99438349b5767d8
li x18, 0x8b1edaa8e717cff3
li x19, 0xba2dde5c06139b02
li x20, 0xfd60eb01e6baff6
li x8, 0x55c14eb83327e644
fmv.d.x f13, x8
li x8, 0xeb7ae4ed5aa80910
fmv.d.x f14, x8
li x8, 0x21e0d10b8fbec3e0
fmv.d.x f15, x8
li x8, 0xe1ce2664850fb973
fmv.d.x f16, x8
li x8, 0x23bc51c7bd575640
fmv.d.x f17, x8
li x8, 0x782a2256a88ce13c
fmv.d.x f18, x8
li x8, 0x872816ef18e14ba2
fmv.d.x f19, x8
li x8, 0xe2c81b0dc15895b7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4713cbad380139fe
sd x10, 0(x9)
li x10, 0xe6bd55f4eb46c2c3
sd x10, 8(x9)
li x10, 0x9a905e9e73217068
sd x10, 16(x9)
li x10, 0x1e4b163c3c71ba0e
sd x10, 24(x9)
li x10, 0xe36351afdbc01725
sd x10, 32(x9)
li x10, 0x2390bc357d5fe5f8
sd x10, 40(x9)
li x10, 0xb43f067194c76052
sd x10, 48(x9)
li x10, 0x2cac54b13a1df46d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x55c14eb83327e644
fmv.d.x f13, x8
li x8, 0x8000000000000000
fmv.d.x f14, x8
li x8, 0x3a73b2218b5468f3
fmv.d.x f15, x8
li x8, 0xe1ce2664850fb973
fmv.d.x f16, x8
li x8, 0xb037eac3ac433393
fmv.d.x f17, x8
li x8, 0x0
fmv.d.x f18, x8
li x8, 0x872816ef18e14ba2
fmv.d.x f19, x8
li x8, 0x8000000000000000
fmv.d.x f20, x8
li x8, 0x3a73b2218b5468f3
li x9, 0x8fffffd4
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x7d5fe5f8
li x14, 0x0
li x15, 0xffffffff800002c4
li x16, 0xffffffff80000000
li x17, 0xffffffff80000000
li x18, 0x5c6ebe79
li x19, 0x0
li x20, 0x0
fdiv.d f20, f17, f15, rdn # Post data-sensitive cleanup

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
