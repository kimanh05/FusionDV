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
li x13, 0xc2332090a49ac0f1
li x14, 0x684bd7a90cbdc35
li x15, 0x4a284dde4a54c975
li x16, 0x12121dd0fded86bd
li x17, 0x5d40e80a346989a7
li x18, 0x9d9ef2324dc34ffe
li x19, 0x376f37a9a1eb5fee
li x20, 0xea4552d25255ea30
li x8, 0x4808a8816abf851f
fmv.d.x f13, x8
li x8, 0x201ea0b03b03242d
fmv.d.x f14, x8
li x8, 0x1be71abf4773d899
fmv.d.x f15, x8
li x8, 0x2f50b268ed2c3188
fmv.d.x f16, x8
li x8, 0xaca6e539f0ee98dd
fmv.d.x f17, x8
li x8, 0x248e5830a3951028
fmv.d.x f18, x8
li x8, 0x68fbf7691230abb1
fmv.d.x f19, x8
li x8, 0x57cf09dc1d2390dc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1885fdcbad99621
sd x10, 0(x9)
li x10, 0xb0c3956d3453de13
sd x10, 8(x9)
li x10, 0x71f71a057a7b24e9
sd x10, 16(x9)
li x10, 0x259364b8b2bd4100
sd x10, 24(x9)
li x10, 0xd3a792a3043004ab
sd x10, 32(x9)
li x10, 0xa2256e0343e459af
sd x10, 40(x9)
li x10, 0xc8d9c51dcbdbad2c
sd x10, 48(x9)
li x10, 0xeec65e1b5a748098
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x4000000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x68fbf7691230abb1
fmv.d.x f16, x8
li x8, 0xffffffff41880000
fmv.d.x f17, x8
li x8, 0xfff0000000000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xfff0000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffb0
li x10, 0x8fffffd9
li x11, 0x8fffffe0
li x12, 0x0
li x13, 0x0
li x14, 0x11
li x15, 0x11
li x16, 0x11
li x17, 0x11
li x18, 0xffffffffffffffff
li x19, 0x11
li x20, 0x0
fdiv.s f17, f20, f17, dyn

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
