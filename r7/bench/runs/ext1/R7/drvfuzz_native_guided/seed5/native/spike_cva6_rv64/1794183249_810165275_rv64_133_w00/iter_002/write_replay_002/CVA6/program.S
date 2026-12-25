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
li x13, 0xe8de997cc8a51507
li x14, 0x96bb5a65662562ff
li x15, 0x9fcfa76629fd1a47
li x16, 0x984fc22340cfe39a
li x17, 0xeb4c58941e2e4eac
li x18, 0x49f7217208a4b6a4
li x19, 0x6380bbbc4f81437
li x20, 0xbb0572358cff
li x8, 0x2fa420eacca88bb5
fmv.d.x f13, x8
li x8, 0xd43d4934f8c17438
fmv.d.x f14, x8
li x8, 0x3f124d05acaf97a2
fmv.d.x f15, x8
li x8, 0x1a8d2f4a139fc7ee
fmv.d.x f16, x8
li x8, 0xb9d721b2e6f82b05
fmv.d.x f17, x8
li x8, 0x8dec6214b7d5bc2d
fmv.d.x f18, x8
li x8, 0xd7252be42e53317c
fmv.d.x f19, x8
li x8, 0xb8b81dbf64f0764b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd02262fa8c4a37dd
sd x10, 0(x9)
li x10, 0xa87489bdacb1b52a
sd x10, 8(x9)
li x10, 0x65b00adc16e56092
sd x10, 16(x9)
li x10, 0x389ace251ee4bbb8
sd x10, 24(x9)
li x10, 0xb77e5d3f97dad2fb
sd x10, 32(x9)
li x10, 0x78f1fa73fff42ffc
sd x10, 40(x9)
li x10, 0x501b16c64de4a73c
sd x10, 48(x9)
li x10, 0xe337af11debabdf5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x2fa420eacca88bb5
fmv.d.x f13, x8
li x8, 0xd43d4934f8c17438
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffff864ea0b3
fmv.d.x f17, x8
li x8, 0xffffffff80000000
fmv.d.x f18, x8
li x8, 0xd7252be42e53317c
fmv.d.x f19, x8
li x8, 0xffffffff8c6cfe44
fmv.d.x f20, x8
li x8, 0x864ea0b3
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x200
li x14, 0x11
li x15, 0x7fffffff
li x16, 0x11
li x17, 0x11
li x18, 0x1
li x19, 0x0
li x20, 0xffffffffffffffff
fdiv.s f15, f20, f17, rup # Post data-sensitive cleanup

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
