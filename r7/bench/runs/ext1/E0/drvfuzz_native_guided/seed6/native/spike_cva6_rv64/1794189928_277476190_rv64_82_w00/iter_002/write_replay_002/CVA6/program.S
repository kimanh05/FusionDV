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
li x13, 0x504fa9f491084b80
li x14, 0xfcb701c6f3ea50a8
li x15, 0x8fb41f35c9e31aff
li x16, 0xb1624591197d687f
li x17, 0xe3bff9d2c410b525
li x18, 0xc07061a7fa0ea877
li x19, 0x22c02b93463e47ce
li x20, 0xd4d241775ce30d83
li x8, 0x79e7d85adb900c54
fmv.d.x f13, x8
li x8, 0x110c731622eb347c
fmv.d.x f14, x8
li x8, 0x21dad9a33691af7a
fmv.d.x f15, x8
li x8, 0xc415b9b7d0e11cf9
fmv.d.x f16, x8
li x8, 0x6ee9fd33dbe62d76
fmv.d.x f17, x8
li x8, 0xb093be181c230b74
fmv.d.x f18, x8
li x8, 0xb2c1f7c7fdaf2d12
fmv.d.x f19, x8
li x8, 0x2b8443f32069a4a1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa7b368a357d11ed1
sd x10, 0(x9)
li x10, 0xec26ac06014920cf
sd x10, 8(x9)
li x10, 0x2c3119937b0becbf
sd x10, 16(x9)
li x10, 0x5adc05dacf5cf77b
sd x10, 24(x9)
li x10, 0x39bc83b14c95228f
sd x10, 32(x9)
li x10, 0xa4d3b12079066398
sd x10, 40(x9)
li x10, 0x15e5b6c010b5147d
sd x10, 48(x9)
li x10, 0x179ec6f9364653f8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x17
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xfffffffffffff
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffffdf4c869d
fmv.d.x f18, x8
li x8, 0xfffffffffffff
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x8fffffb1
li x9, 0x0
li x10, 0x8fffffd2
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x7fffffe1
li x15, 0x1d
li x16, 0x1d
li x17, 0x1d
li x18, 0x7fffffff
li x19, 0xffffffffffffffff
li x20, 0x1d
fsqrt.s f20, f17, dyn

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
