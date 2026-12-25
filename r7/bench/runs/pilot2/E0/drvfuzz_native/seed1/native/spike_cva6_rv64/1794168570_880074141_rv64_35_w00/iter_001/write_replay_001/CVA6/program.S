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
li x13, 0xd72e2393352e48b3
li x14, 0x72635b1e363bbc5e
li x15, 0x5df20d29cc7bf798
li x16, 0x61ad0f5f3b777412
li x17, 0xd8f7df756378d621
li x18, 0x51f1a7926667744b
li x19, 0xb66c217fdd1cd5f4
li x20, 0x4c4450a5b8238914
li x8, 0x2a54ee0923b03980
fmv.d.x f13, x8
li x8, 0xe7e41058b3dccb3f
fmv.d.x f14, x8
li x8, 0x910d208a0bdca125
fmv.d.x f15, x8
li x8, 0x31c5b429cbc298b8
fmv.d.x f16, x8
li x8, 0x30d75669545a3414
fmv.d.x f17, x8
li x8, 0xf28684f0f6f220f
fmv.d.x f18, x8
li x8, 0x5b861e19f634cc6f
fmv.d.x f19, x8
li x8, 0xc8febc6fb378eecd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8e4f99c538832e37
sd x10, 0(x9)
li x10, 0x8ad4e106d790bf46
sd x10, 8(x9)
li x10, 0x6fff81efc4f2018d
sd x10, 16(x9)
li x10, 0x1eac1b2b2e8e369b
sd x10, 24(x9)
li x10, 0x7d3bfab8d417986d
sd x10, 32(x9)
li x10, 0xf9bdcf4cb61483a9
sd x10, 40(x9)
li x10, 0x656e1eb7e91d0cc6
sd x10, 48(x9)
li x10, 0x6464dcbbd1ba2de5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x13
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
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x64
sb x9, 0(x8)
li x8, 0x76c836ef222c62b7
fmv.d.x f13, x8
li x8, 0xbccffffffffffffe
fmv.d.x f14, x8
li x8, 0xffffffff80000000
fmv.d.x f15, x8
li x8, 0x2f2e8b0959318cd6
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x1
fmv.d.x f19, x8
li x8, 0x7fefffffffffffff
fmv.d.x f20, x8
li x8, 0x2f2e8b0959318cd6
li x9, 0x0
li x10, 0x8fffffb8
li x11, 0x8fffffa9
li x12, 0x8fffffb3
li x13, 0x0
li x14, 0xffffffff80000000
li x15, 0x13
li x16, 0xaaaaaaaaaaaaaaaa
li x17, 0x13
li x18, 0x0
li x19, 0x13
li x20, 0x1555
fdiv.d f16, f13, f16, rdn # Post data-sensitive cleanup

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
