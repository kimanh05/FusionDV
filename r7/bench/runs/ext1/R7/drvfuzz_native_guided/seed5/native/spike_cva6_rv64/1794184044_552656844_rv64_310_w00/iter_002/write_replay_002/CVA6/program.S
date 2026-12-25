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
li x13, 0x24f64d801555106c
li x14, 0xd5c83b61a79fc3d
li x15, 0x19dda558d80156c9
li x16, 0xad2321c121c27bdf
li x17, 0xc843b9140747a8b3
li x18, 0x60129dd541783f30
li x19, 0x665163d5ea92130c
li x20, 0xc80b147a875c3322
li x8, 0x2cd2d4ff0ce84246
fmv.d.x f13, x8
li x8, 0xb43824a9f76d3b0b
fmv.d.x f14, x8
li x8, 0x67886d2bb1f19403
fmv.d.x f15, x8
li x8, 0xf29e94a04eda7961
fmv.d.x f16, x8
li x8, 0x37c7bca16f2855fa
fmv.d.x f17, x8
li x8, 0xb42b98a35207a6c8
fmv.d.x f18, x8
li x8, 0xc9fe99d21c8d733f
fmv.d.x f19, x8
li x8, 0x3f843d04d2f379be
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x12506100d5ff3851
sd x10, 0(x9)
li x10, 0xff8003e306f4df01
sd x10, 8(x9)
li x10, 0x155c82cbe493384
sd x10, 16(x9)
li x10, 0xeec252f93d0d19ec
sd x10, 24(x9)
li x10, 0xd2b0f25fe8b586bd
sd x10, 32(x9)
li x10, 0xa587ce7e7870887c
sd x10, 40(x9)
li x10, 0xadd8fb600ffd1ca5
sd x10, 48(x9)
li x10, 0x9cb6932d88911c2b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x2cd2d4ff0ce84246
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x67886d2bb1f19403
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x37c7bca16f2855fa
fmv.d.x f17, x8
li x8, 0xb42b98a35207a6c8
fmv.d.x f18, x8
li x8, 0xffffffff7f800001
fmv.d.x f19, x8
li x8, 0x3f843d04d2f379be
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x0
li x15, 0x10
li x16, 0x0
li x17, 0xc843b9140747a8b3
li x18, 0x1
li x19, 0x0
li x20, 0xffffffffffffffff
fsqrt.s f16, f17, rup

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
