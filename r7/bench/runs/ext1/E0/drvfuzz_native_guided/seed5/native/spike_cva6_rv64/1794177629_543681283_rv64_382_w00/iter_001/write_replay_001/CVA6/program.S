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
li x13, 0x9e16893ff53a042c
li x14, 0xcd61ddba34b68713
li x15, 0xfa4c5e2ff556d14f
li x16, 0x9412f6de820a61ef
li x17, 0x6cf3ec64c4f94cd1
li x18, 0x7ee36489050d4c4c
li x19, 0xe41243ca696faba5
li x20, 0xb21e37b9d0be9366
li x8, 0x5f6b16931047fd05
fmv.d.x f13, x8
li x8, 0xf69f2ec6dab35110
fmv.d.x f14, x8
li x8, 0xf17e3e9ba1cec287
fmv.d.x f15, x8
li x8, 0x14f5401424c59e5d
fmv.d.x f16, x8
li x8, 0x410e84a1b1644f38
fmv.d.x f17, x8
li x8, 0xa9d9586af6865b68
fmv.d.x f18, x8
li x8, 0x63aaf56fec56667d
fmv.d.x f19, x8
li x8, 0xcfa695989bfad841
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5fdfaff4c934260b
sd x10, 0(x9)
li x10, 0xd11fdbad02267b01
sd x10, 8(x9)
li x10, 0xf27d86faca545966
sd x10, 16(x9)
li x10, 0x998067f0c55c8ba5
sd x10, 24(x9)
li x10, 0x8c4162aba592d69b
sd x10, 32(x9)
li x10, 0x338d28f0862cc7cc
sd x10, 40(x9)
li x10, 0x87d5b6d02ad0aaf8
sd x10, 48(x9)
li x10, 0xb0009634d1603282
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x5f6b16931047fd05
fmv.d.x f13, x8
li x8, 0xaef36df1ba856e0e
fmv.d.x f14, x8
li x8, 0x45763d103903b8aa
fmv.d.x f15, x8
li x8, 0x14f5401424c59e5d
fmv.d.x f16, x8
li x8, 0x410e84a1b1644f38
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x63aaf56fec56667d
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x45763d103903b8aa
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xaaaaaaaaaa000000
li x14, 0x753a042c
li x15, 0x0
li x16, 0xffffffff80000000
li x17, 0xffffffff80000000
li x18, 0x753a042c
li x19, 0x5555555555555555
li x20, 0xb21e37b9d0be9366
fdiv.d f17, f14, f15, rdn # Post data-sensitive cleanup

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
