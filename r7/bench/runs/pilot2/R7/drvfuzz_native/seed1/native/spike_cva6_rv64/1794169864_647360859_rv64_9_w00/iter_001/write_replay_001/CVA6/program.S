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
li x13, 0x95c0f0fd9206ac7f
li x14, 0x2839b4f21d8e73bb
li x15, 0xd182086b48d79858
li x16, 0xe569821af341368
li x17, 0xbdec109c41cda521
li x18, 0x8fc61334d080febe
li x19, 0x99a3abfd8e827b7a
li x20, 0x7aa8b8e7b6c53bce
li x8, 0x146c5b266414f40
fmv.d.x f13, x8
li x8, 0xe862c75c4ca198ce
fmv.d.x f14, x8
li x8, 0x6a139b7c096f6576
fmv.d.x f15, x8
li x8, 0x217e98d5919c91b2
fmv.d.x f16, x8
li x8, 0x1fe1f1b0d42f2f36
fmv.d.x f17, x8
li x8, 0x5542e88c303270fd
fmv.d.x f18, x8
li x8, 0xd4da9def5bec7748
fmv.d.x f19, x8
li x8, 0x42daf4098a3cf4bc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3d5791285797b6f8
sd x10, 0(x9)
li x10, 0x77793052d700c64f
sd x10, 8(x9)
li x10, 0x215b0707eeb8a5ca
sd x10, 16(x9)
li x10, 0xea2f8c3c078cdb3e
sd x10, 24(x9)
li x10, 0xac81c83f43d095ba
sd x10, 32(x9)
li x10, 0xa42f02a78bb15917
sd x10, 40(x9)
li x10, 0x9c6f1f97897b21
sd x10, 48(x9)
li x10, 0xbda7e3cbd88f593e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x7ff0000000000001
fmv.d.x f13, x8
li x8, 0xe862c75c4ca198ce
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x217e98d5919c91b2
fmv.d.x f16, x8
li x8, 0x1fe1f1b0d42f2f36
fmv.d.x f17, x8
li x8, 0x5542e88c303270fd
fmv.d.x f18, x8
li x8, 0xd4da9def5bec7748
fmv.d.x f19, x8
li x8, 0x42eaf4098a3cf4bc
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x95c0f0fd9206ac7f
li x14, 0x10
li x15, 0x10
li x16, 0xe569821af341368
li x17, 0xbdec109c41cda521
li x18, 0x8fc61334d080febe
li x19, 0x99a3abfd8e827b7a
li x20, 0x7aa8b8e7b6c53bce
fdiv.d f14, f14, f19, rmm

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
