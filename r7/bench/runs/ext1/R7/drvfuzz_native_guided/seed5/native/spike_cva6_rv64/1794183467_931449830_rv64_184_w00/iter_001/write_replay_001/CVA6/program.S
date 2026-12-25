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
li x13, 0x356ef1230c03bf8
li x14, 0xcb1c86cf4525d5cc
li x15, 0x80b0c2e796fe5c1d
li x16, 0x60cda8916eb4bba2
li x17, 0x1b678b1ebae0affd
li x18, 0xfdbe35e360de23c0
li x19, 0xedd64ac13584a2ba
li x20, 0x910fb9a4f3ea93db
li x8, 0xfa7136eec6e97fbc
fmv.d.x f13, x8
li x8, 0xc9959d650fcbeced
fmv.d.x f14, x8
li x8, 0x77b89acbcf0655fc
fmv.d.x f15, x8
li x8, 0xccd08dbcc81d1a63
fmv.d.x f16, x8
li x8, 0x5f70d982fe20e548
fmv.d.x f17, x8
li x8, 0xc698e26ee035e917
fmv.d.x f18, x8
li x8, 0xc0a73233856f08dd
fmv.d.x f19, x8
li x8, 0x37bda46859bbf193
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x81ce713c7e49ba53
sd x10, 0(x9)
li x10, 0xc6e0603f3bd46e1e
sd x10, 8(x9)
li x10, 0x26b07cc9bb7691e0
sd x10, 16(x9)
li x10, 0xe8aa03b91f807596
sd x10, 24(x9)
li x10, 0x6e019ed8b09fba2f
sd x10, 32(x9)
li x10, 0xd800abfba562f45
sd x10, 40(x9)
li x10, 0x68c80b63ab20b8ff
sd x10, 48(x9)
li x10, 0xd69ba7e1a80c42ef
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
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0xffffffff5c83f688
fmv.d.x f13, x8
li x8, 0x81ce713c7e49ba00
fmv.d.x f14, x8
li x8, 0xffffffff591d3879
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xfff0000000000000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff00000000
fmv.d.x f20, x8
li x8, 0x5c83f688
li x9, 0x8fffffbc
li x10, 0x8fffffb7
li x11, 0x8fffffa9
li x12, 0x8fffffcd
li x13, 0x5555555555555555
li x14, 0x11
li x15, 0x11
li x16, 0x11
li x17, 0x11
li x18, 0x0
li x19, 0x0
li x20, 0x7fffffff
fdiv.s f15, f15, f13, dyn # Post data-sensitive cleanup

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
