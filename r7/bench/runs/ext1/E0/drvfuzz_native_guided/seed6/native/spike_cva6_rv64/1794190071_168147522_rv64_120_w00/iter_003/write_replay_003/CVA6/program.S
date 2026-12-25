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
li x13, 0xe3d8aad8ada37e62
li x14, 0x7d880e958fd3d21e
li x15, 0xe85c3b03d4f3b7bc
li x16, 0x45f81b902afd02c9
li x17, 0xb655fa859d014984
li x18, 0x6ef9f5024ae8ea5
li x19, 0x9b2a25140e0f2ae8
li x20, 0xba0f18d0d5110637
li x8, 0x3090625ac0589a7c
fmv.d.x f13, x8
li x8, 0x6ab0f495d629ad66
fmv.d.x f14, x8
li x8, 0xa3fa0d88b8612e68
fmv.d.x f15, x8
li x8, 0x270b25e78910e737
fmv.d.x f16, x8
li x8, 0xd41310b6c04450e9
fmv.d.x f17, x8
li x8, 0xb2058c708f866259
fmv.d.x f18, x8
li x8, 0xf77125341a7afd88
fmv.d.x f19, x8
li x8, 0x31f713eebb0bfabd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1b8d648c035b2f8f
sd x10, 0(x9)
li x10, 0x105eb715ff706774
sd x10, 8(x9)
li x10, 0x86f96bfde40953eb
sd x10, 16(x9)
li x10, 0x9bb9642abbd130e4
sd x10, 24(x9)
li x10, 0xc2f62e6ce5a22300
sd x10, 32(x9)
li x10, 0xb0bc6343c882a91b
sd x10, 40(x9)
li x10, 0x9791906edcee4d
sd x10, 48(x9)
li x10, 0x5f5647194628c92e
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
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x5f
sb x9, 0(x8)
li x8, 0xa1e332ba5fe7e51f
fmv.d.x f13, x8
li x8, 0x4dc660bc708292a4
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff41980000
fmv.d.x f19, x8
li x8, 0xffffffff00000000
fmv.d.x f20, x8
li x8, 0x4dc660bc708292a4
li x9, 0x8fffffdd
li x10, 0x8fffffd6
li x11, 0x8fffffc3
li x12, 0x0
li x13, 0x0
li x14, 0x7fffffffffffffff
li x15, 0x0
li x16, 0x0
li x17, 0xffffffffffffffff
li x18, 0x13
li x19, 0x5555555555555555
li x20, 0x2aaaaaaaaaaaaaaa
fdiv.d f16, f13, f14, dyn # Post data-sensitive cleanup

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
