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
li x13, 0x2e81bf46813e5336
li x14, 0xc8bb79d4c2131e56
li x15, 0xf28303c98681906
li x16, 0xd96b2b428476fedd
li x17, 0xfba8ce0d21d7b3f
li x18, 0x401c6a363a42abc2
li x19, 0x9b03b785748047d
li x20, 0xabf396e145164451
li x8, 0xfa2f9e1a59274590
fmv.d.x f13, x8
li x8, 0x78a3915f3637364c
fmv.d.x f14, x8
li x8, 0xf4892261050e74
fmv.d.x f15, x8
li x8, 0x38f0429d8589b772
fmv.d.x f16, x8
li x8, 0x1e209678312b94fa
fmv.d.x f17, x8
li x8, 0x6b031e736448669d
fmv.d.x f18, x8
li x8, 0xbb5517cab804d319
fmv.d.x f19, x8
li x8, 0x86931204613ce474
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x90583da868f7050
sd x10, 0(x9)
li x10, 0x851ad459d1f698ed
sd x10, 8(x9)
li x10, 0x470f82826a1cd07
sd x10, 16(x9)
li x10, 0x17b3dc0669260d71
sd x10, 24(x9)
li x10, 0x6273c36cac8e817a
sd x10, 32(x9)
li x10, 0x452c63482108777e
sd x10, 40(x9)
li x10, 0x27475d79c3ae1c74
sd x10, 48(x9)
li x10, 0xd0ea4b6c09d77a4a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0xfa2f9e1a59274590
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffffffc00000
fmv.d.x f15, x8
li x8, 0xffffffffc252c9aa
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff7d296771
fmv.d.x f20, x8
li x8, 0x7d296771
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xb
li x14, 0x0
li x15, 0x11
li x16, 0x8000000000000000
li x17, 0x11
li x18, 0x11
li x19, 0xffffffffffffffff
li x20, 0x22
fdiv.s f19, f16, f20, rdn # Post data-sensitive cleanup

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
