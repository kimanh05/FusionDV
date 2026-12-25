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
li x13, 0x3a7636ed102bb736
li x14, 0x934272331ebf0646
li x15, 0x6ed818c074f6adca
li x16, 0x74403bc9f119a642
li x17, 0x8ae021401e9fb57b
li x18, 0x96f410ba3fbef59e
li x19, 0xd90fa30613883f2e
li x20, 0x3e3696c34e38ffca
li x8, 0xe64bc43d8556bfa7
fmv.d.x f13, x8
li x8, 0xc1dff49836b36b27
fmv.d.x f14, x8
li x8, 0x7613942044155203
fmv.d.x f15, x8
li x8, 0x731ebaf88dc191a9
fmv.d.x f16, x8
li x8, 0x2bb452d1dd5dd280
fmv.d.x f17, x8
li x8, 0x854903dbbb7997ff
fmv.d.x f18, x8
li x8, 0xfcf13cab6dc28c19
fmv.d.x f19, x8
li x8, 0xa2d6922aed510e52
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3ffb11877d0f1c72
sd x10, 0(x9)
li x10, 0xe400ad0080165871
sd x10, 8(x9)
li x10, 0x6fa30d655595e844
sd x10, 16(x9)
li x10, 0xb9116a9080ffcb05
sd x10, 24(x9)
li x10, 0xf30f7df77270cd95
sd x10, 32(x9)
li x10, 0x7fccbc7d4774098d
sd x10, 40(x9)
li x10, 0xb681d55d8d3a0be0
sd x10, 48(x9)
li x10, 0x4f35002266ae1def
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x4f
sb x9, 0(x8)
li x8, 0xffffffffcf6adbe4
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xffffffffffc00000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffffffffffff
fmv.d.x f18, x8
li x8, 0xffffffff407fffff
fmv.d.x f19, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffae
li x10, 0x8fffffb8
li x11, 0x8fffffc6
li x12, 0x8fffffb9
li x13, 0xffffffffffffffff
li x14, 0x1
li x15, 0x0
li x16, 0x7
li x17, 0x7fffffffffffffff
li x18, 0x13
li x19, 0xffffffffffffffff
li x20, 0xaaaaaaaaaaaaaaaa
fsqrt.s f18, f19, rdn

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
