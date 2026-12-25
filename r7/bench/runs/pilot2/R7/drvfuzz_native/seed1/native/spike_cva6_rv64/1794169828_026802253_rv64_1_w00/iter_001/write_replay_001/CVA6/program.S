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
li x13, 0xedc16501b70a5681
li x14, 0x1afa199d1e969f1c
li x15, 0x9f0228e1f6bc6c18
li x16, 0xda80411c723e9c89
li x17, 0x90fb1c9c062d0a46
li x18, 0x44224109561de801
li x19, 0x8134abaa3bda7b22
li x20, 0xf5a98a1dfaa77b56
li x8, 0x87e393af3e2ae7e
fmv.d.x f13, x8
li x8, 0xf49c840a26fba1c4
fmv.d.x f14, x8
li x8, 0xd1b74d4becfbe4
fmv.d.x f15, x8
li x8, 0xa2c5d47acaa0f6c
fmv.d.x f16, x8
li x8, 0x3828ec7a1a4054ab
fmv.d.x f17, x8
li x8, 0xf4887c26ab222599
fmv.d.x f18, x8
li x8, 0xfd38a596400a75c9
fmv.d.x f19, x8
li x8, 0xedd33560972699ef
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x457c1ded3dccffe2
sd x10, 0(x9)
li x10, 0x612e5ac7e43520ed
sd x10, 8(x9)
li x10, 0xdf05192fbee6289a
sd x10, 16(x9)
li x10, 0x51d90840c7df1ba6
sd x10, 24(x9)
li x10, 0x245b9a522f4408d5
sd x10, 32(x9)
li x10, 0x8d5d10cfe759b448
sd x10, 40(x9)
li x10, 0x8e7f83e969fa0e77
sd x10, 48(x9)
li x10, 0x95b799c845e48f45
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x87e393af3e2ae7e
fmv.d.x f13, x8
li x8, 0xf49c840a26fba1c4
fmv.d.x f14, x8
li x8, 0xffffffffbf800000
fmv.d.x f15, x8
li x8, 0xa2c5d47acaa0f6c
fmv.d.x f16, x8
li x8, 0x3828ec7a1a4054ab
fmv.d.x f17, x8
li x8, 0xf4887c26ab222599
fmv.d.x f18, x8
li x8, 0xfd38a596400a75c9
fmv.d.x f19, x8
li x8, 0xedd33560972699ef
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x8fffffc7
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x1afa199d1e969f1c
li x15, 0x9f0228e1f6bc6c18
li x16, 0x1000
li x17, 0x7fffffffffffffff
li x18, 0x7fffffffffffffff
li x19, 0x8134abaa3bda7b22
li x20, 0xf5a98a1dfaa77b56
fsqrt.s f19, f14, dyn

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
