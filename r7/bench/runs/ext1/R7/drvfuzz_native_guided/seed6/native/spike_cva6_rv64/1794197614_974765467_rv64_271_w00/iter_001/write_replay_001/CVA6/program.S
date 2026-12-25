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
li x13, 0xf5bd8ac51948d58f
li x14, 0x43056b00cc9de5
li x15, 0x2715fd7fafa473c7
li x16, 0xf1d719302e77d458
li x17, 0x981dce48a177faf4
li x18, 0xd4b94bb2f3bcf6bf
li x19, 0x2b6725443a2870e5
li x20, 0xb64ac5f8c7418d87
li x8, 0x7ba7cdfb95792b15
fmv.d.x f13, x8
li x8, 0x53632024172889b0
fmv.d.x f14, x8
li x8, 0x775962239f522b0d
fmv.d.x f15, x8
li x8, 0xfcb59c1ea34c3389
fmv.d.x f16, x8
li x8, 0x386dadc88103a13
fmv.d.x f17, x8
li x8, 0x164babf0894e1881
fmv.d.x f18, x8
li x8, 0x14e93f6785189e0a
fmv.d.x f19, x8
li x8, 0xc5ebd78dd3fcf857
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8a741acc90c45b2
sd x10, 0(x9)
li x10, 0xfa2bb137b98da53d
sd x10, 8(x9)
li x10, 0x51409fa9bcefc7f9
sd x10, 16(x9)
li x10, 0x4df361c94f8c0d13
sd x10, 24(x9)
li x10, 0x49bcc9091a9078bd
sd x10, 32(x9)
li x10, 0xc6fef6c289d407cb
sd x10, 40(x9)
li x10, 0x6ccca32459232ae0
sd x10, 48(x9)
li x10, 0x3bfb9a3bf9c76ebf
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x7ba7cdfb95792b15
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x775962239f522b0d
fmv.d.x f15, x8
li x8, 0xffffffff327b51e2
fmv.d.x f16, x8
li x8, 0xffffffff00000001
fmv.d.x f17, x8
li x8, 0xfba7cdfb95792b15
fmv.d.x f18, x8
li x8, 0xffffffff44fbc0ab
fmv.d.x f19, x8
li x8, 0xc5ebd78dd3fcf857
fmv.d.x f20, x8
li x8, 0x44fbc0ab
li x9, 0x8fffffac
li x10, 0x8fffffa9
li x11, 0x0
li x12, 0x0
li x13, 0xf5bd8ac51948d58f
li x14, 0x11
li x15, 0x0
li x16, 0x11
li x17, 0x11
li x18, 0x7ff0000000000001
li x19, 0x0
li x20, 0x0
fdiv.s f14, f16, f19, dyn # Post data-sensitive cleanup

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
