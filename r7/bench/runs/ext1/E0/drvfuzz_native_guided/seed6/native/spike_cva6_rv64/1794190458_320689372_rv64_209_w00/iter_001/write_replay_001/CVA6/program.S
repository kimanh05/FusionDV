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
li x13, 0x3e43876cc238602e
li x14, 0x54c00a316135751f
li x15, 0x1e177dd1ccfadcf6
li x16, 0xb6f6809f7c505a61
li x17, 0xa02122caf159cbf5
li x18, 0x6570294d1fa8d46f
li x19, 0x4bfd1ede445fc1a6
li x20, 0xdec13e390e54220f
li x8, 0xef84716a439f407f
fmv.d.x f13, x8
li x8, 0xa658bf5637444b2a
fmv.d.x f14, x8
li x8, 0x3e038960643ca864
fmv.d.x f15, x8
li x8, 0xe4eb5b4fa8d20d94
fmv.d.x f16, x8
li x8, 0xf2320310309cc72c
fmv.d.x f17, x8
li x8, 0x5bbc124c72f9cbe7
fmv.d.x f18, x8
li x8, 0x2a27e3e38321a2dc
fmv.d.x f19, x8
li x8, 0xbde582764a5ae8a2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4b05fad8b98e9c4e
sd x10, 0(x9)
li x10, 0x8dd0f5fb80352461
sd x10, 8(x9)
li x10, 0x19c4b3f130695033
sd x10, 16(x9)
li x10, 0x8310b161c6d4d56c
sd x10, 24(x9)
li x10, 0x86109bd7a6d4760e
sd x10, 32(x9)
li x10, 0xa54a82c96c6820ae
sd x10, 40(x9)
li x10, 0x89f5f55f7936bb25
sd x10, 48(x9)
li x10, 0x90eed3d9d233df4e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0xffffffff00000000
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x2a27e3e38321a2dc
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0xffffffffd93ee439
fmv.d.x f19, x8
li x8, 0xffffffff0db40658
fmv.d.x f20, x8
li x8, 0xd93ee439
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffb1
li x13, 0x13
li x14, 0x13
li x15, 0xfffffffffffffe47
li x16, 0x13
li x17, 0x1
li x18, 0x3
li x19, 0x3
li x20, 0x7fffffff
fdiv.s f16, f20, f19, dyn # Post data-sensitive cleanup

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
