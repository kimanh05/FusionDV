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
li x13, 0x1d4ee2315a807ca1
li x14, 0x610d51f3b5f34225
li x15, 0xeb916ba90cde35c2
li x16, 0x8401efbbdec55f8e
li x17, 0x8b2a7f7918abb6bf
li x18, 0x3fa51db2c7ebf761
li x19, 0x876fcd6f10388521
li x20, 0x565a819d289df77d
li x8, 0x359f5ed67c45f70f
fmv.d.x f13, x8
li x8, 0x875268e8deacb50b
fmv.d.x f14, x8
li x8, 0xa037c680da031297
fmv.d.x f15, x8
li x8, 0xf2057aec1fd1254c
fmv.d.x f16, x8
li x8, 0x2bd8f3038c3a4a8f
fmv.d.x f17, x8
li x8, 0xbf8826be4d279e03
fmv.d.x f18, x8
li x8, 0x4f95208657c322af
fmv.d.x f19, x8
li x8, 0xd47e23f2be3f8ae1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8b4ba54ea9d6b148
sd x10, 0(x9)
li x10, 0x1ffa021274e77b44
sd x10, 8(x9)
li x10, 0x8b842ee3f65dfad8
sd x10, 16(x9)
li x10, 0x22278800c2cbc90b
sd x10, 24(x9)
li x10, 0x9274b347a5e22af7
sd x10, 32(x9)
li x10, 0xde9f24c96308ccde
sd x10, 40(x9)
li x10, 0xfeba2eb9d1c5fe78
sd x10, 48(x9)
li x10, 0xa4fd54927eee2d69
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
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x6
fmv.d.x f15, x8
li x8, 0x7fffffff80000000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffffbf800000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff41d80000
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffdc
li x10, 0x0
li x11, 0x8fffffb4
li x12, 0x8fffffab
li x13, 0x555555555555
li x14, 0x22
li x15, 0xffffffffffffffff
li x16, 0xfffffffffffffff1
li x17, 0x0
li x18, 0x0
li x19, 0x0
li x20, 0x13
fdiv.s f17, f17, f20, dyn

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
