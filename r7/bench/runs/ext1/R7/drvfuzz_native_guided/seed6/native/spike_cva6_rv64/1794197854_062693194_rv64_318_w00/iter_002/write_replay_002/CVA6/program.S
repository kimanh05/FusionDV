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
li x13, 0x6e46ca374c92e2c3
li x14, 0x8520abe1fe31394e
li x15, 0x4d9208bf8e811a5
li x16, 0x3cc1a1681e59e5dd
li x17, 0xd74574043adbe0a4
li x18, 0x8bf9c9c790a6a9b4
li x19, 0xcf23711959f48d5b
li x20, 0x6196be8fad2ce23d
li x8, 0x7a0a144e4bcd5361
fmv.d.x f13, x8
li x8, 0xe67281c94be4f705
fmv.d.x f14, x8
li x8, 0x5aaa39f06626ed40
fmv.d.x f15, x8
li x8, 0xa87ab5fc36654a0f
fmv.d.x f16, x8
li x8, 0x1dd3bdce50ceb4b
fmv.d.x f17, x8
li x8, 0x85912b132ecdf0c6
fmv.d.x f18, x8
li x8, 0x5f3dfdaefe9779d8
fmv.d.x f19, x8
li x8, 0x46dbbda1d16e7a46
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7f9fd7be8d0d9da4
sd x10, 0(x9)
li x10, 0xbd6ef2505bb097a3
sd x10, 8(x9)
li x10, 0xb5f67c79c2bd5cf4
sd x10, 16(x9)
li x10, 0xd4953720e510fe71
sd x10, 24(x9)
li x10, 0x41c005dc241da237
sd x10, 32(x9)
li x10, 0xe81ebdee423155de
sd x10, 40(x9)
li x10, 0x119d8f1a6208a97b
sd x10, 48(x9)
li x10, 0xf126904fa8cfe261
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0xffffffff80000000
fmv.d.x f13, x8
li x8, 0xffffffff80000000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xa87ab5fc36654a0f
fmv.d.x f16, x8
li x8, 0x1dd3bdce50ceb4b
fmv.d.x f17, x8
li x8, 0x41efffffffe00000
fmv.d.x f18, x8
li x8, 0x5f3dfdaefe9779d8
fmv.d.x f19, x8
li x8, 0xffffffff00000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x8520abe1fe31394e
li x15, 0xffffffffffffffff
li x16, 0x3cc1a1681e59e5dd
li x17, 0x0
li x18, 0x7fffffffffffffff
li x19, 0xcf23711959f48d5b
li x20, 0x10
fdiv.s f16, f17, f16, rmm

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
