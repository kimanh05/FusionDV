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
li x13, 0x421a999074441c3e
li x14, 0x2ccec32378f1082a
li x15, 0xef3544db42ece023
li x16, 0x6cbd05c56264cdd6
li x17, 0x17d5ea9ffad2f3ce
li x18, 0xab6e89019f057aa0
li x19, 0xd2e387b978106eef
li x20, 0x4dff904b07c050a4
li x8, 0x76a849e4cbd63a5b
fmv.d.x f13, x8
li x8, 0xefb8ea277f1c8e9c
fmv.d.x f14, x8
li x8, 0x34638853a46d25cd
fmv.d.x f15, x8
li x8, 0x251ca386187557d0
fmv.d.x f16, x8
li x8, 0x7a4923fce42ca3f3
fmv.d.x f17, x8
li x8, 0xcee619f3b6105db2
fmv.d.x f18, x8
li x8, 0x78ab7e618dff3147
fmv.d.x f19, x8
li x8, 0x55938153e78b7500
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xae16aec82387c995
sd x10, 0(x9)
li x10, 0xcca84374ed6ffb27
sd x10, 8(x9)
li x10, 0x6f25d14c2b089f0c
sd x10, 16(x9)
li x10, 0x4d68c5ff0cea152f
sd x10, 24(x9)
li x10, 0xade19d19bdbbb574
sd x10, 32(x9)
li x10, 0xe98f1dae7e6f7d48
sd x10, 40(x9)
li x10, 0x6fa26c146fc82def
sd x10, 48(x9)
li x10, 0xe08b0fc048cd2be0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x76a849e4cbd63a5b
fmv.d.x f13, x8
li x8, 0xffffffffbb5781ce
fmv.d.x f14, x8
li x8, 0xffffffff4e85d9c1
fmv.d.x f15, x8
li x8, 0xffffffffb3c215b1
fmv.d.x f16, x8
li x8, 0x7a4923fce42ca3f3
fmv.d.x f17, x8
li x8, 0xcee619f3b6105db2
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0xb3c215b1
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x3fffff
li x14, 0xffffffffffffffff
li x15, 0xffffffffffffffff
li x16, 0xde
li x17, 0x2387c995
li x18, 0x0
li x19, 0x8000000000000000
li x20, 0x0
fdiv.s f16, f14, f16, rdn # Post data-sensitive cleanup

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
