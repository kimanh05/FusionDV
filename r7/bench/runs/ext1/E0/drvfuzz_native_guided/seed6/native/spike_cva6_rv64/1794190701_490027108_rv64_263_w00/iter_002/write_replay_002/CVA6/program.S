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
li x13, 0x9a54b54709126745
li x14, 0x735aef58ba5359fe
li x15, 0x10ab09c7a2dbd5ee
li x16, 0xf887e82700a05065
li x17, 0xa8a8a3768c920490
li x18, 0x5508232c26ad4d44
li x19, 0x2bb5f5ec79f51009
li x20, 0xe91a4aca538b3251
li x8, 0xbe2195b8c2595f7b
fmv.d.x f13, x8
li x8, 0x896e9444144c09f2
fmv.d.x f14, x8
li x8, 0x81753dd2db042d7e
fmv.d.x f15, x8
li x8, 0x5dc6432964972e3a
fmv.d.x f16, x8
li x8, 0xe6a1e1ae20865c70
fmv.d.x f17, x8
li x8, 0xd70037d70ceac17d
fmv.d.x f18, x8
li x8, 0x942a9d18e331bcdf
fmv.d.x f19, x8
li x8, 0xfefbf19717ab4a52
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6109838602eb362b
sd x10, 0(x9)
li x10, 0x504ea8d574c8dbc0
sd x10, 8(x9)
li x10, 0xed10d0971631612c
sd x10, 16(x9)
li x10, 0x43c354dcc557a9de
sd x10, 24(x9)
li x10, 0xecb4d69be9819dfd
sd x10, 32(x9)
li x10, 0x33b46f6dac81f069
sd x10, 40(x9)
li x10, 0x3650a93358c8566b
sd x10, 48(x9)
li x10, 0xd9b14dfad8c977b0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x17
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0xffffffff4f800000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x7ff0000000000000
fmv.d.x f17, x8
li x8, 0x43d5555555555555
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffad
li x10, 0x8fffffab
li x11, 0x8fffffb5
li x12, 0x0
li x13, 0x17
li x14, 0x17
li x15, 0xffffffff80800000
li x16, 0x17
li x17, 0x7fffffffffffffff
li x18, 0x17
li x19, 0x7fffffffffffffff
li x20, 0x17
fsqrt.d f20, f14, rdn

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
