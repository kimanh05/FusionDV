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
li x13, 0x5454f08ac8d874b6
li x14, 0xcdedaa15a3925e97
li x15, 0x8f6557add668237a
li x16, 0x6bf7498ee562df32
li x17, 0x1ea1973865546ef3
li x18, 0xe6245a98cb25fe37
li x19, 0xfbe322059ed6e11b
li x20, 0x2fa6694c84ba7bd0
li x8, 0xd34343d26dbfce2d
fmv.d.x f13, x8
li x8, 0xff5b5c82ad67cefd
fmv.d.x f14, x8
li x8, 0x3cab7cc9f119cb5a
fmv.d.x f15, x8
li x8, 0xa5567ceaf24eb331
fmv.d.x f16, x8
li x8, 0xf30b4ccbb084955f
fmv.d.x f17, x8
li x8, 0x1a7005a19f5b11f7
fmv.d.x f18, x8
li x8, 0x65802b3698c7ae58
fmv.d.x f19, x8
li x8, 0xc910843848d996c4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x91d2d64d5df87c63
sd x10, 0(x9)
li x10, 0xdd6b65e13e0dfcc4
sd x10, 8(x9)
li x10, 0x2ddc82b60d99dad0
sd x10, 16(x9)
li x10, 0x67fcb2ba101be066
sd x10, 24(x9)
li x10, 0x1cbf10f316920e90
sd x10, 32(x9)
li x10, 0xcbd08409cdc4c91
sd x10, 40(x9)
li x10, 0xa8ceb212d7ce77cb
sd x10, 48(x9)
li x10, 0x6c1cdafccb748e5d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x6c
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffffceaaaaab
fmv.d.x f14, x8
li x8, 0x7ff0000000000000
fmv.d.x f15, x8
li x8, 0x43f0000000000000
fmv.d.x f16, x8
li x8, 0xfff0000000000000
fmv.d.x f17, x8
li x8, 0xfff0000000000000
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0xfff0000000000000
fmv.d.x f20, x8
li x8, 0xfff0000000000000
li x9, 0x0
li x10, 0x8fffffaf
li x11, 0x0
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x7fffffffffffffff
li x15, 0x0
li x16, 0x0
li x17, 0x11
li x18, 0xffffffffffffffff
li x19, 0x0
li x20, 0x11
fdiv.s f18, f14, f17, rmm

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
