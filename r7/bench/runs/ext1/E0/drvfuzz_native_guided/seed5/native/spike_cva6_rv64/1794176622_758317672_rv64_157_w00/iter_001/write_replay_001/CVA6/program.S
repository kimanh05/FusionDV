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
li x13, 0xeae2df62e56745e8
li x14, 0xac6d2bc2aae9d3f0
li x15, 0x2caf142584173f80
li x16, 0x3581373bc7cf56d6
li x17, 0xfeff8b3e3956fd3f
li x18, 0xfe8bd5da4ea6a482
li x19, 0xb819baf087ee33e8
li x20, 0x6d7489d8cf8dfdc1
li x8, 0x40ab8fde81cec287
fmv.d.x f13, x8
li x8, 0x1acc64b29033221c
fmv.d.x f14, x8
li x8, 0xf11196f64cbe4063
fmv.d.x f15, x8
li x8, 0xd3c73475db4341ba
fmv.d.x f16, x8
li x8, 0x9e9717c140b53aec
fmv.d.x f17, x8
li x8, 0x40f39ad94da1ef79
fmv.d.x f18, x8
li x8, 0x8158f94edb2bdf8d
fmv.d.x f19, x8
li x8, 0x53065bad9b61bbde
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd36cfc4facb07276
sd x10, 0(x9)
li x10, 0x6fba681d1104b034
sd x10, 8(x9)
li x10, 0x8124a9480715fd2e
sd x10, 16(x9)
li x10, 0xb5520b59f0f83d2c
sd x10, 24(x9)
li x10, 0x819fcd8e08763ccc
sd x10, 32(x9)
li x10, 0x4d5e632207103114
sd x10, 40(x9)
li x10, 0x84c87446f5a19784
sd x10, 48(x9)
li x10, 0x291872e4cf1f9a95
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
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x29
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x3ff0000000000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x8000000000000000
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffd7
li x10, 0x0
li x11, 0x8fffffb0
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x11
li x15, 0x11
li x16, 0x11
li x17, 0x0
li x18, 0x0
li x19, 0x80000010
li x20, 0x0
csrrs x17, fflags, x0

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
