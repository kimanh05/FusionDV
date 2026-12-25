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
li x13, 0xa92996ca0cdfc6e3
li x14, 0x8ae42318b6d49bc8
li x15, 0x6da38effe1179344
li x16, 0xe6c0842f829b49a6
li x17, 0x846d629fee4b69e2
li x18, 0xa9ae664122d07568
li x19, 0xf8bc4e00d11d0958
li x20, 0xe13d38f743728758
li x8, 0xa02f4de59fe724be
fmv.d.x f13, x8
li x8, 0xb7ce01ab66afde3
fmv.d.x f14, x8
li x8, 0x8340a612eb162d31
fmv.d.x f15, x8
li x8, 0x3eac130b66b6a20f
fmv.d.x f16, x8
li x8, 0x4811cf56c19add56
fmv.d.x f17, x8
li x8, 0x410c1b0251c727ea
fmv.d.x f18, x8
li x8, 0xac48c3af63c382d8
fmv.d.x f19, x8
li x8, 0xe43aa7cce7eb3dde
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd003f30c365125ae
sd x10, 0(x9)
li x10, 0xa9d464c453b3c179
sd x10, 8(x9)
li x10, 0x3399a24d59254b
sd x10, 16(x9)
li x10, 0x8ba80d2053be863b
sd x10, 24(x9)
li x10, 0x8e7efc2b534bd2fe
sd x10, 32(x9)
li x10, 0x5d53eafae2f94173
sd x10, 40(x9)
li x10, 0xcd474951b0b69fdd
sd x10, 48(x9)
li x10, 0x3ed2c3a3794a0283
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3e
sb x9, 0(x8)
li x8, 0xffffffff41980000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x3eac130b66b6a20f
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xac48c3af63c382d8
fmv.d.x f19, x8
li x8, 0xffffffff5f29ae66
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffc0
li x12, 0x0
li x13, 0x3
li x14, 0x8ae42318b6d49bc8
li x15, 0xffffffffffffffff
li x16, 0x8000000000000000
li x17, 0x13
li x18, 0x13
li x19, 0x0
li x20, 0x13
fsqrt.d f14, f17, rup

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
