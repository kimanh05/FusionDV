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
li x13, 0xfbc0d115a6baf2b3
li x14, 0x84ff5e9bddfc00ff
li x15, 0x2e643e340ae3f19e
li x16, 0xf84e0d9fc632a035
li x17, 0xce3249ab996d7fa2
li x18, 0x109a715b367a72e
li x19, 0xa29de027f0e71cd4
li x20, 0xa158a38ac9406658
li x8, 0xf8ac624efe2f8463
fmv.d.x f13, x8
li x8, 0x63b10ecdc58d154e
fmv.d.x f14, x8
li x8, 0xbd820a6f7b47c2c5
fmv.d.x f15, x8
li x8, 0x612b9367432b8f6c
fmv.d.x f16, x8
li x8, 0xa0a2bbb06ac1f03c
fmv.d.x f17, x8
li x8, 0x911ae060d786e0ba
fmv.d.x f18, x8
li x8, 0x39f339d5874e3657
fmv.d.x f19, x8
li x8, 0x3a9fe1f14eb303e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb1289c5d4c58a1a0
sd x10, 0(x9)
li x10, 0x31127b4941efde59
sd x10, 8(x9)
li x10, 0xde775f49449e342
sd x10, 16(x9)
li x10, 0x3c7559f7ad5430cb
sd x10, 24(x9)
li x10, 0xde14e274f255498d
sd x10, 32(x9)
li x10, 0x8fc67978392ae78e
sd x10, 40(x9)
li x10, 0x388e64b1b9f35cb8
sd x10, 48(x9)
li x10, 0x2088063a081fff88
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x20
sb x9, 0(x8)
li x8, 0x0
fmv.d.x f13, x8
li x8, 0xffffffff007fffff
fmv.d.x f14, x8
li x8, 0x5555555555555555
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffffffc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x39f339d5874e3657
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x8fffffbf
li x9, 0x8fffffcf
li x10, 0x8fffffb8
li x11, 0x8fffffae
li x12, 0x0
li x13, 0x200
li x14, 0x0
li x15, 0x0
li x16, 0xffffffffffffffff
li x17, 0xb000
li x18, 0x0
li x19, 0x0
li x20, 0x0
fdiv.s f15, f16, f19, rup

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
