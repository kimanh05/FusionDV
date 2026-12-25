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
li x13, 0x2d3ca6997cf9bda7
li x14, 0x39f4eb728492ef88
li x15, 0xf9c2dfad9aacb8f4
li x16, 0x4d1ae19e291f8e5
li x17, 0xd1e060b454a6cea6
li x18, 0xb9112f027de1e12
li x19, 0xd54197c228d17201
li x20, 0x61e003befef41954
li x8, 0xf7d3a53319e819c2
fmv.d.x f13, x8
li x8, 0xdb27cbf1a9be4641
fmv.d.x f14, x8
li x8, 0xfbcc19dbc814cadb
fmv.d.x f15, x8
li x8, 0xb1db92a3377045f
fmv.d.x f16, x8
li x8, 0x6c5ec6d9f41256f
fmv.d.x f17, x8
li x8, 0xfc23870d72f51120
fmv.d.x f18, x8
li x8, 0x4e82622ecb7314f9
fmv.d.x f19, x8
li x8, 0x9416e13b8fe4bd17
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x22fef2bec1a2acb1
sd x10, 0(x9)
li x10, 0xccaddd949eb0afed
sd x10, 8(x9)
li x10, 0xe6de6cba6c00604a
sd x10, 16(x9)
li x10, 0x5d753720caef670e
sd x10, 24(x9)
li x10, 0x80b04ba909d8e6e3
sd x10, 32(x9)
li x10, 0xedb3a6a7b2fe70a7
sd x10, 40(x9)
li x10, 0x9c9494ba063f4e54
sd x10, 48(x9)
li x10, 0x58eacb388aa1b02e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f16, f15, rup
csrrs x14, fflags, x0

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
