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
li x13, 0xf663ec99e368d91d
li x14, 0x6d976ddf794a6b86
li x15, 0xb1a4dc72f9f4dc37
li x16, 0xac340522383d091b
li x17, 0x76c46f68c7b4b8cd
li x18, 0x5a3363f655e3ade9
li x19, 0xe6fcbb30c04bcfd1
li x20, 0x1f04e2ba501229be
li x8, 0x8f58e8a7a4dd078e
fmv.d.x f13, x8
li x8, 0x17f821769b9f0c6
fmv.d.x f14, x8
li x8, 0x546dd7be02c1132e
fmv.d.x f15, x8
li x8, 0x14fc9739e0f333dd
fmv.d.x f16, x8
li x8, 0x2d0b450350e76c50
fmv.d.x f17, x8
li x8, 0xa9b72a74bb027cf9
fmv.d.x f18, x8
li x8, 0xdc7e2d881bf5a75
fmv.d.x f19, x8
li x8, 0x1576c9717feb35d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7d2d289f5e3bf925
sd x10, 0(x9)
li x10, 0x6ba9b9e470d18569
sd x10, 8(x9)
li x10, 0x9e7e1db3b54ba7b4
sd x10, 16(x9)
li x10, 0xe073fa20c30594c6
sd x10, 24(x9)
li x10, 0x13495a418ec7a533
sd x10, 32(x9)
li x10, 0xfe1b4d090cef5437
sd x10, 40(x9)
li x10, 0x732224c3236a6de5
sd x10, 48(x9)
li x10, 0x80f7c4ee2b49d1ce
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffffee0b4def
fmv.d.x f14, x8
li x8, 0xfffffffffffff
fmv.d.x f15, x8
li x8, 0xffffffff80000000
fmv.d.x f16, x8
li x8, 0xffffffffc18c16f8
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0xc18c16f8
li x9, 0x0
li x10, 0x8fffffb8
li x11, 0x8fffffba
li x12, 0x0
li x13, 0x10
li x14, 0x5555555555555555
li x15, 0x58ab21db69b482b0
li x16, 0x1
li x17, 0x10
li x18, 0x10
li x19, 0x10
li x20, 0x10
fdiv.s f20, f14, f17, dyn # Post data-sensitive cleanup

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
