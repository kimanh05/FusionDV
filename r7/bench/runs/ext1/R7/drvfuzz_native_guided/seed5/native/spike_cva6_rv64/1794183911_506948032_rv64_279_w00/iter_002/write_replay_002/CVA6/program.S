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
li x13, 0x791b74d35c5195a
li x14, 0x5782c62e67fdb5f0
li x15, 0xfe16f0153999192e
li x16, 0x50acc79909a07354
li x17, 0x3bfabf001030674e
li x18, 0x779f0259eb00af4a
li x19, 0x6d8029b12c8b58df
li x20, 0xc0a4db4ee5b843e7
li x8, 0xd1615ddb1584beb1
fmv.d.x f13, x8
li x8, 0x5347cfa4ae4ba750
fmv.d.x f14, x8
li x8, 0x7ea0116273a76113
fmv.d.x f15, x8
li x8, 0xd3f54d632e6f0f1a
fmv.d.x f16, x8
li x8, 0x53b0a92230aa26cb
fmv.d.x f17, x8
li x8, 0xb37f4bfbf5f1055e
fmv.d.x f18, x8
li x8, 0x917fb410103c561
fmv.d.x f19, x8
li x8, 0xf55b8b075483b948
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1c7757a07461f9ca
sd x10, 0(x9)
li x10, 0x35725c17c3f59099
sd x10, 8(x9)
li x10, 0x76cf830b4e40b45f
sd x10, 16(x9)
li x10, 0xe6f82ee0e267b6d5
sd x10, 24(x9)
li x10, 0xa041d91fb3533746
sd x10, 32(x9)
li x10, 0xf99d02826410b93c
sd x10, 40(x9)
li x10, 0x592961e47a1e92c5
sd x10, 48(x9)
li x10, 0x6cccde84af4cad51
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x7fefffffffffffff
fmv.d.x f13, x8
li x8, 0x5347cfa4ae4ba750
fmv.d.x f14, x8
li x8, 0x7ea0116273a76113
fmv.d.x f15, x8
li x8, 0xd3f54d632e6f0f1a
fmv.d.x f16, x8
li x8, 0x53b0a92230aa26cb
fmv.d.x f17, x8
li x8, 0xb37f4bfbf5f1055e
fmv.d.x f18, x8
li x8, 0x917fb410103c561
fmv.d.x f19, x8
li x8, 0xf55b8b075483b948
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x791b74d35c5195a
li x14, 0x5
li x15, 0xfe16f0153999192e
li x16, 0x1d2b9764cd5491fa
li x17, 0x5555555555555555
li x18, 0x779f0259eb00af4a
li x19, 0x6d8029b12c8b58df
li x20, 0x0
fdiv.s f18, f16, f16, dyn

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
