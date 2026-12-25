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
li x13, 0x53ee01db12680426
li x14, 0xbadcf78cb1f64106
li x15, 0x855c31ede3f9fecb
li x16, 0xa176d4456a887086
li x17, 0x8d5f2c371d0bd286
li x18, 0x5086a6fd659e7ff1
li x19, 0x9e94fc5f923bb173
li x20, 0x17d65644627d3f68
li x8, 0xf8d2a1f4ca1d6489
fmv.d.x f13, x8
li x8, 0x24458fa0b9d6c8e
fmv.d.x f14, x8
li x8, 0x2b0fa9ff39e28a76
fmv.d.x f15, x8
li x8, 0x2d9da4c7d446b632
fmv.d.x f16, x8
li x8, 0xaff8fea2708e4da0
fmv.d.x f17, x8
li x8, 0x6591f340edf5c3a3
fmv.d.x f18, x8
li x8, 0xccf508915e18df55
fmv.d.x f19, x8
li x8, 0xd1d9fa4dd7a5babf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7fbbc301773efe77
sd x10, 0(x9)
li x10, 0x67ede1b4c0d9dda4
sd x10, 8(x9)
li x10, 0xf41ca57ebd86d755
sd x10, 16(x9)
li x10, 0xc8ddd15c19646883
sd x10, 24(x9)
li x10, 0x2eaa2a15101816ab
sd x10, 32(x9)
li x10, 0x397e0a2092c74fdb
sd x10, 40(x9)
li x10, 0x5f18833062956e92
sd x10, 48(x9)
li x10, 0xf1c657b161bb2e2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xf
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7f800000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x8000000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x43efffffffffffff
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x8fffffc3
li x9, 0x8fffffc1
li x10, 0x8fffffe0
li x11, 0x8fffffd1
li x12, 0x8fffffb5
li x13, 0x13
li x14, 0xe1b4
li x15, 0xffffffffffffffec
li x16, 0x13
li x17, 0x13
li x18, 0xffffffffffff9000
li x19, 0x7fffffffffffffec
li x20, 0x8000000000000000
csrrs x18, fflags, x0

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
