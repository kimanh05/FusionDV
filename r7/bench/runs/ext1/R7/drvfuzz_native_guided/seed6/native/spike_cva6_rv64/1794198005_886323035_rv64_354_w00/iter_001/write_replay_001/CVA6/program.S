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
li x13, 0x1b3e1a5040099525
li x14, 0xf7b100ecb24bdef2
li x15, 0x69d603720fe83858
li x16, 0xb8f470adc77ff4d5
li x17, 0xc30140efaa3b97e8
li x18, 0x371ac55baddf75a9
li x19, 0x4c15561e42cb719a
li x20, 0x2defed2c3300e09c
li x8, 0x702f898ee084ff50
fmv.d.x f13, x8
li x8, 0xb7c7cca881cd79d6
fmv.d.x f14, x8
li x8, 0x363275893aa0ea08
fmv.d.x f15, x8
li x8, 0xf334c3e9894e2b6
fmv.d.x f16, x8
li x8, 0x801971a5b5d0e72c
fmv.d.x f17, x8
li x8, 0x1b8e254d754f65d4
fmv.d.x f18, x8
li x8, 0xabd628d6f25e2a8a
fmv.d.x f19, x8
li x8, 0x5f8ebc6698eb53a7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7d847c8838305e3a
sd x10, 0(x9)
li x10, 0xb3df9633a24ae0e9
sd x10, 8(x9)
li x10, 0xcc8baaeb16c2df55
sd x10, 16(x9)
li x10, 0x137031e017ee7d25
sd x10, 24(x9)
li x10, 0xa1a4e7293f01865f
sd x10, 32(x9)
li x10, 0xb334ed94094dc33f
sd x10, 40(x9)
li x10, 0x57f2a79990c2e6fe
sd x10, 48(x9)
li x10, 0x92db9f979e2bc79e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x702f898ee084ff50
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x363275893aa0ea08
fmv.d.x f15, x8
li x8, 0xabd628d6f25e2a89
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x1b8e254d754f65d4
fmv.d.x f18, x8
li x8, 0xabd628d6f25e2a8a
fmv.d.x f19, x8
li x8, 0x5f8ebc6698eb53a7
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x1b3e1a5040099525
li x14, 0x7fffffff
li x15, 0x1619fc8df017c7a9
li x16, 0x11
li x17, 0x11
li x18, 0x7ff0000000000001
li x19, 0x4c15561e42cb719a
li x20, 0x11
fdiv.s f13, f17, f19, rmm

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
