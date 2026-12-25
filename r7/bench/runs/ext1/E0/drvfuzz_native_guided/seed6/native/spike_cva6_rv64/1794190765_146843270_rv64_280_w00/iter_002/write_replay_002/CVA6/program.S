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
li x13, 0xacd28e06798400c5
li x14, 0x240b332319b4deec
li x15, 0xff50e4913ec932d5
li x16, 0x4e8a9dc8799740b7
li x17, 0x79d5e758c7428f77
li x18, 0x3498c29319aec1bb
li x19, 0x7465f80adb963d43
li x20, 0xd2c12a4fa0df11cd
li x8, 0xbf1d37f1913651ce
fmv.d.x f13, x8
li x8, 0x750c8a28ea58d124
fmv.d.x f14, x8
li x8, 0x815f6fd45fb278d1
fmv.d.x f15, x8
li x8, 0x5cd124c2838fc4d4
fmv.d.x f16, x8
li x8, 0x1fbb44e4dacabe49
fmv.d.x f17, x8
li x8, 0x7c2b3287bad20fa9
fmv.d.x f18, x8
li x8, 0x62f58aafb8fc2aa2
fmv.d.x f19, x8
li x8, 0x79f0201d28f25c41
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xae2629a3c022a72
sd x10, 0(x9)
li x10, 0xc3cfe73ac32e8f49
sd x10, 8(x9)
li x10, 0x14f1c5d1bb05a733
sd x10, 16(x9)
li x10, 0x408f478796324ede
sd x10, 24(x9)
li x10, 0x90a43aca5c9608dd
sd x10, 32(x9)
li x10, 0x1605b7206c8f22ac
sd x10, 40(x9)
li x10, 0x81c3f0211b6ec89a
sd x10, 48(x9)
li x10, 0xabe25c20d7742c8d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x1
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
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x800fffffffffffff
fmv.d.x f15, x8
li x8, 0xffffffff14f1c5d1
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffbc
li x10, 0x8fffffbd
li x11, 0x8fffffda
li x12, 0x0
li x13, 0x5555555555555555
li x14, 0x0
li x15, 0xffffffffffffffff
li x16, 0x1f
li x17, 0x15
li x18, 0xffffffff80000000
li x19, 0xf80000000000
li x20, 0xffffffff80000000
csrrci x17, cycle, 0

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
