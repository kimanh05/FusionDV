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
li x13, 0x67ddf8e601452454
li x14, 0x563be4d935571648
li x15, 0x6f362fbda4b042ee
li x16, 0x35525905d6d9f2bd
li x17, 0x7c0e94f0dafb370e
li x18, 0xc2601fb683580d91
li x19, 0x84d24e053c2b9c00
li x20, 0x7999a400ed5fcec7
li x8, 0x191d323b7f1883d8
fmv.d.x f13, x8
li x8, 0xd68d6a8871a25fbc
fmv.d.x f14, x8
li x8, 0xa2d093042280c47
fmv.d.x f15, x8
li x8, 0x26839c0448657c06
fmv.d.x f16, x8
li x8, 0x15bee1994723c72a
fmv.d.x f17, x8
li x8, 0xb77f597237916ea6
fmv.d.x f18, x8
li x8, 0xc6150f21deb4819c
fmv.d.x f19, x8
li x8, 0x2540935746b715c7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5a016d937a8ef415
sd x10, 0(x9)
li x10, 0x462bd271d7f6b5cc
sd x10, 8(x9)
li x10, 0x193503b4948d89ad
sd x10, 16(x9)
li x10, 0xa0fdefcb8a7e1c03
sd x10, 24(x9)
li x10, 0x751ad94798f2ff85
sd x10, 32(x9)
li x10, 0xad1bf6459a910198
sd x10, 40(x9)
li x10, 0x8e5e9ee3dc7becd0
sd x10, 48(x9)
li x10, 0x5ef8be37b6b828bf
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x3ff0000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffff7f800001
fmv.d.x f17, x8
li x8, 0xc033000000000000
fmv.d.x f18, x8
li x8, 0xc1e0000000000000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x8fffffb3
li x11, 0x8fffffc0
li x12, 0x8fffffb4
li x13, 0xffffffffffffffff
li x14, 0x0
li x15, 0x7fffffff
li x16, 0x13
li x17, 0x13
li x18, 0x13
li x19, 0xffffffffffffffff
li x20, 0xfffffffffffffffe
csrrs x20, fflags, x0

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
