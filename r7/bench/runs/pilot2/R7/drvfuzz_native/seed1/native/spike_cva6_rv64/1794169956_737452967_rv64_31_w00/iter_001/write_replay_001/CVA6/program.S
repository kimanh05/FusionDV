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
li x13, 0x61f9bfee92d4039c
li x14, 0x612c4b61d45dc902
li x15, 0xda2db0157a0e27aa
li x16, 0x9a6909701a36f267
li x17, 0xfc6c910715430b59
li x18, 0x8cad43bbd5aaec60
li x19, 0x65fe08ddf68b6e41
li x20, 0x9259b5ffec2e54e3
li x8, 0xc44f5fcd49d9f941
fmv.d.x f13, x8
li x8, 0x12e6f4cc41f6d3d1
fmv.d.x f14, x8
li x8, 0xfd56278dcb655741
fmv.d.x f15, x8
li x8, 0x7642b41774f4209a
fmv.d.x f16, x8
li x8, 0x50cd7c977238ae56
fmv.d.x f17, x8
li x8, 0x6e6bdaaada17d86c
fmv.d.x f18, x8
li x8, 0x74947e8fc93d0ba2
fmv.d.x f19, x8
li x8, 0x19a1bb767ade0c80
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x47b02839d5f4729b
sd x10, 0(x9)
li x10, 0xb6deff2cf47e3dec
sd x10, 8(x9)
li x10, 0x87cc4fc229861871
sd x10, 16(x9)
li x10, 0xbb32d84dc969f5b4
sd x10, 24(x9)
li x10, 0x3186a4a95eca8778
sd x10, 32(x9)
li x10, 0xacf8bc9d610272af
sd x10, 40(x9)
li x10, 0x45f07a8befdf504d
sd x10, 48(x9)
li x10, 0x9ccfff0c26c6f16
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x9
sb x9, 0(x8)
li x8, 0xffffffff007fffff
fmv.d.x f13, x8
li x8, 0xffffffff80000000
fmv.d.x f14, x8
li x8, 0xffffffffffffffff
fmv.d.x f15, x8
li x8, 0xffffffff00000000
fmv.d.x f16, x8
li x8, 0x6e6bdaaada17d86c
fmv.d.x f17, x8
li x8, 0xfffffffffab5ba84
fmv.d.x f18, x8
li x8, 0xffffffff5a673271
fmv.d.x f19, x8
li x8, 0x19a1bb767ade0c80
fmv.d.x f20, x8
li x8, 0x5a673271
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffd0
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x0
li x15, 0xda2db0157a0e27aa
li x16, 0x0
li x17, 0x0
li x18, 0xffffffffffffffff
li x19, 0x0
li x20, 0x0
fdiv.s f19, f18, f19, dyn # Post data-sensitive cleanup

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
