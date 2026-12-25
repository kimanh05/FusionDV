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
li x13, 0xbc201e8de06fcf70
li x14, 0xeabd68f3df484084
li x15, 0xedb228efb802a450
li x16, 0x63e7ea3ba91eaa3f
li x17, 0x8d32ba6aecc53807
li x18, 0x466643424634fee
li x19, 0x722df68671d55240
li x20, 0xda6ccdfc204abebe
li x8, 0x483aaafdcdd3bc10
fmv.d.x f13, x8
li x8, 0x8673b4df654374e1
fmv.d.x f14, x8
li x8, 0xfebf45627f79160d
fmv.d.x f15, x8
li x8, 0x251cec5e4d2fd5c5
fmv.d.x f16, x8
li x8, 0x2c141ea071497ab6
fmv.d.x f17, x8
li x8, 0x156b4e33d3467b27
fmv.d.x f18, x8
li x8, 0x33c055eee3dfd559
fmv.d.x f19, x8
li x8, 0x3086dfd8ac74bbb7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x44a9f609b19e529e
sd x10, 0(x9)
li x10, 0x32081db05deb62f5
sd x10, 8(x9)
li x10, 0xf85477aba98b512d
sd x10, 16(x9)
li x10, 0xddef58b4556437b5
sd x10, 24(x9)
li x10, 0x7c5a96b0dd9428b6
sd x10, 32(x9)
li x10, 0x690e48b733794da9
sd x10, 40(x9)
li x10, 0xa467b3b94839d503
sd x10, 48(x9)
li x10, 0xa602f22f0e7fab40
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x2c141ea071497ab6
fmv.d.x f13, x8
li x8, 0x3ff0000000000000
fmv.d.x f14, x8
li x8, 0xffffffff4f7b9a7a
fmv.d.x f15, x8
li x8, 0x251cec5e4d2fd5c5
fmv.d.x f16, x8
li x8, 0x2c141ea071497ab6
fmv.d.x f17, x8
li x8, 0x156b4e33d3467b27
fmv.d.x f18, x8
li x8, 0x33c055eee3dfd559
fmv.d.x f19, x8
li x8, 0x41dfffffffc00000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x8fffffa9
li x10, 0x8fffffd1
li x11, 0x0
li x12, 0x0
li x13, 0xfffffffffffffffe
li x14, 0xfffffffffffff90e
li x15, 0x1
li x16, 0x1
li x17, 0x1
li x18, 0x0
li x19, 0xffffffffffffffff
li x20, 0x0
fdiv.s f17, f17, f15, dyn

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
