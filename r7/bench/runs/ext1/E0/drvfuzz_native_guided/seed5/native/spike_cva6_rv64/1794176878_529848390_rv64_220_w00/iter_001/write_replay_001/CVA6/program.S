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
li x13, 0x746c140c3ada0095
li x14, 0xbabebb13e37c2608
li x15, 0xcee373ee894fd05d
li x16, 0x6ee62547882c5bfe
li x17, 0xfab4c94b1adc0d28
li x18, 0xdaba21f1433c11c0
li x19, 0xa1d95164a635f76
li x20, 0x9404c8f03153bae6
li x8, 0x3793a68fa2193a5c
fmv.d.x f13, x8
li x8, 0xa931c1a3f03c85f4
fmv.d.x f14, x8
li x8, 0x786a1834344698b
fmv.d.x f15, x8
li x8, 0x8eb3d3fe7987158c
fmv.d.x f16, x8
li x8, 0x4911dd7e5e72c48b
fmv.d.x f17, x8
li x8, 0x279a432dd3f55105
fmv.d.x f18, x8
li x8, 0x151fb8ccc569ed89
fmv.d.x f19, x8
li x8, 0xdd6dc70597bb7180
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf1fabfbc3f24b9d3
sd x10, 0(x9)
li x10, 0x72e57e7225452a8
sd x10, 8(x9)
li x10, 0x92dcdca618403071
sd x10, 16(x9)
li x10, 0xfe169cc9efad103e
sd x10, 24(x9)
li x10, 0x1dec8c897b400f3c
sd x10, 32(x9)
li x10, 0x4c71e91ef428dd7b
sd x10, 40(x9)
li x10, 0x64d6a231c73d4faa
sd x10, 48(x9)
li x10, 0x70478cf06511ea0b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x70
sb x9, 0(x8)
li x8, 0x43e0000000000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff7f800001
fmv.d.x f15, x8
li x8, 0xfffffffffffff
fmv.d.x f16, x8
li x8, 0xffffffff02b622bd
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffffb569b7f5
fmv.d.x f19, x8
li x8, 0x1
fmv.d.x f20, x8
li x8, 0x2b622bd
li x9, 0x0
li x10, 0x8fffffb3
li x11, 0x0
li x12, 0x8fffffc8
li x13, 0x1d
li x14, 0x11
li x15, 0x1d
li x16, 0x11
li x17, 0xffffffffffffffff
li x18, 0x11
li x19, 0x1d
li x20, 0x11
fdiv.s f20, f19, f17, dyn # Post data-sensitive cleanup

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
