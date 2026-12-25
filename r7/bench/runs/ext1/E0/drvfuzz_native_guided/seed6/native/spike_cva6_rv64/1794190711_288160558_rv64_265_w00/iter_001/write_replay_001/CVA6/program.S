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
li x13, 0xa9f145bc907c535b
li x14, 0x565539cb5edb0a0a
li x15, 0x8c65fc23a4baf746
li x16, 0x52ad52a4e31ce3b2
li x17, 0x3fb20531efd9169
li x18, 0xd64bf518b2a64a51
li x19, 0xd2b9b4c51d61c8cd
li x20, 0x97f68ad5e1ec464f
li x8, 0xf54dc25f208c6543
fmv.d.x f13, x8
li x8, 0xb423bd7425c538
fmv.d.x f14, x8
li x8, 0xcb9cca9b741634
fmv.d.x f15, x8
li x8, 0x630fff8843f1de2a
fmv.d.x f16, x8
li x8, 0x650fd3d3ba980749
fmv.d.x f17, x8
li x8, 0x885950b4b680806d
fmv.d.x f18, x8
li x8, 0x68cc3f803d172513
fmv.d.x f19, x8
li x8, 0x978019c5f12b2f9b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf9dd860135bfbc90
sd x10, 0(x9)
li x10, 0xe068b2b705dbf52c
sd x10, 8(x9)
li x10, 0xb77b8da2c54e259d
sd x10, 16(x9)
li x10, 0xcd8e37b99b5eb298
sd x10, 24(x9)
li x10, 0x2883fe3d4c6d62e0
sd x10, 32(x9)
li x10, 0x2c1f5fe218facb06
sd x10, 40(x9)
li x10, 0xde7968430edbc91
sd x10, 48(x9)
li x10, 0x836eda23cab8e89a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0xffffffffd7ea702e
fmv.d.x f13, x8
li x8, 0xffffffff38c91729
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x7fffffff7fc00000
fmv.d.x f16, x8
li x8, 0xdbe95f685c487981
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xa4069a58584109a3
fmv.d.x f19, x8
li x8, 0xffffffff5f564bf5
fmv.d.x f20, x8
li x8, 0xa4069a58584109a3
li x9, 0x8fffffb6
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0xffffffffffffffff
li x15, 0x13
li x16, 0x13
li x17, 0x0
li x18, 0x13
li x19, 0x8000000000000000
li x20, 0x13
fdiv.d f16, f17, f19, dyn # Post data-sensitive cleanup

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
