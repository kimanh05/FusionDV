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
li x13, 0xddd3660a479c4ecb
li x14, 0x88665448f42a236a
li x15, 0xf41c9e93065f8840
li x16, 0x4befcab5e0800800
li x17, 0x71e5319b973855d6
li x18, 0xe20159c2a2e9b05b
li x19, 0x7a22114bbe29ea1f
li x20, 0x78f6c2017cbef180
li x8, 0x526f8e9653928d9a
fmv.d.x f13, x8
li x8, 0x2449dfe5a6d3d4ce
fmv.d.x f14, x8
li x8, 0xdc46655c473a56c
fmv.d.x f15, x8
li x8, 0xf04fc753950944c6
fmv.d.x f16, x8
li x8, 0xea277c9a15973765
fmv.d.x f17, x8
li x8, 0xc1f65c3ae0f50412
fmv.d.x f18, x8
li x8, 0x6a022a997021da77
fmv.d.x f19, x8
li x8, 0xbe97f5a3f82c6b2b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf6043c335db5e3d
sd x10, 0(x9)
li x10, 0x65448f0a834bcd68
sd x10, 8(x9)
li x10, 0xb21e048283f2e554
sd x10, 16(x9)
li x10, 0x6c0868e5307d98ed
sd x10, 24(x9)
li x10, 0xbe4853f87244a0c5
sd x10, 32(x9)
li x10, 0x73bdaee09dd5e719
sd x10, 40(x9)
li x10, 0x741f2ba091368249
sd x10, 48(x9)
li x10, 0x9ca4a7ee9d8a4e0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x9
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff80000000
fmv.d.x f14, x8
li x8, 0xc3e0000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff00000000
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x0
li x10, 0x8fffffcd
li x11, 0x0
li x12, 0x0
li x13, 0x8000000000000000
li x14, 0xffffffffffffffff
li x15, 0x1
li x16, 0x13
li x17, 0x10
li x18, 0x13
li x19, 0xffffffffffffffff
li x20, 0x5555555555555555
fsqrt.s f15, f15, rne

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
