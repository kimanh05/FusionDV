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
li x13, 0xa1afa12433df366
li x14, 0x8752c26b43d3cd3d
li x15, 0x3392288a84893cf6
li x16, 0x99a443c46ae2955b
li x17, 0x8b4ee4e9124ec616
li x18, 0xe049a404614db506
li x19, 0xa336356f0dd18818
li x20, 0xde643744c63be7a9
li x8, 0x7a3d37b8af8990c3
fmv.d.x f13, x8
li x8, 0x4d5d857e88861782
fmv.d.x f14, x8
li x8, 0xac7866d385611d08
fmv.d.x f15, x8
li x8, 0x848a7a039899eb2e
fmv.d.x f16, x8
li x8, 0x4a38dc99082b18b2
fmv.d.x f17, x8
li x8, 0x342b0fd26a5de839
fmv.d.x f18, x8
li x8, 0xff9a7ff8b1629acd
fmv.d.x f19, x8
li x8, 0xde20c1f693c60c51
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15e55414549f8ef0
sd x10, 0(x9)
li x10, 0x2e2549b809de8b0e
sd x10, 8(x9)
li x10, 0xd3eca307dd617e2a
sd x10, 16(x9)
li x10, 0x16c80ae0ba9e56bf
sd x10, 24(x9)
li x10, 0xd5777e68c5e1778d
sd x10, 32(x9)
li x10, 0x2b0416a09d2e23a4
sd x10, 40(x9)
li x10, 0xa4a4c53947c2730f
sd x10, 48(x9)
li x10, 0xf58580ee12045ef3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7f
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
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0xffffffff8b2c65ae
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff4f000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffffffc00000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffffdcdf26d0
fmv.d.x f20, x8
li x8, 0xdcdf26d0
li x9, 0x0
li x10, 0x8fffffcf
li x11, 0x8fffffa8
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x11
li x15, 0x1
li x16, 0x7fffffffffffffff
li x17, 0x11
li x18, 0x1
li x19, 0xaaaaaaaaaaaaaaaa
li x20, 0x0
fdiv.s f19, f13, f20, dyn # Post data-sensitive cleanup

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
