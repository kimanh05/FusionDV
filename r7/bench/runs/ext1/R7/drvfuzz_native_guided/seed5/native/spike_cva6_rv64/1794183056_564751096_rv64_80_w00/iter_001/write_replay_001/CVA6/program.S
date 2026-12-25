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
li x13, 0xb6a248e7d5f5ae27
li x14, 0x8bdf486facdb174
li x15, 0x146a350f0e77695d
li x16, 0x209e63da0dba36dd
li x17, 0x229ef405a37e3be6
li x18, 0x68b29a8e9d8dc80b
li x19, 0x3f34e688c0ca7c7
li x20, 0x8563d60b62dd8317
li x8, 0xcf82a844dd836655
fmv.d.x f13, x8
li x8, 0x840ec57bcb5afc9
fmv.d.x f14, x8
li x8, 0x19c085509863ae6b
fmv.d.x f15, x8
li x8, 0xd4ee2e51d7c0b6b2
fmv.d.x f16, x8
li x8, 0x5b31f6eb693ed6ea
fmv.d.x f17, x8
li x8, 0x3218d7e7e7442614
fmv.d.x f18, x8
li x8, 0xabfb34857a5a6a3
fmv.d.x f19, x8
li x8, 0x829581f0a4d2bfae
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x97af64f4dd440709
sd x10, 0(x9)
li x10, 0xbbbfde08e6f872a7
sd x10, 8(x9)
li x10, 0x211a1cfd7594c66a
sd x10, 16(x9)
li x10, 0xb819db0f0cc7ed9c
sd x10, 24(x9)
li x10, 0x26ef8d91205f3560
sd x10, 32(x9)
li x10, 0x54a302da16534690
sd x10, 40(x9)
li x10, 0x578c39e99138dff1
sd x10, 48(x9)
li x10, 0x7d529cc957a42df2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x1b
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
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7d
sb x9, 0(x8)
li x8, 0xffffffffdeaaaaab
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x5bc1f6eb693ed6ea
fmv.d.x f15, x8
li x8, 0xd4ee2e51d7c0b6b2
fmv.d.x f16, x8
li x8, 0xffffffff4eaaaaaa
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x4080000000000000
fmv.d.x f19, x8
li x8, 0xe9ec771c80a6f289
fmv.d.x f20, x8
li x8, 0x8fffffb7
li x9, 0x8fffffbe
li x10, 0x8fffffaf
li x11, 0x8fffffb8
li x12, 0x8fffffdd
li x13, 0x0
li x14, 0x7fffffe9
li x15, 0x1
li x16, 0x7f800001
li x17, 0xaaaaaaaaaaaaaaaa
li x18, 0x1b
li x19, 0x1
li x20, 0x6f2
fdiv.s f18, f18, f16, rup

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
