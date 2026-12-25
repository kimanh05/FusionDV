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
li x13, 0x222e5b204c4b6acc
li x14, 0x9181aaf88d6bcc2b
li x15, 0xd4894bdfb05d6d24
li x16, 0x89d1f0ce7a7f5635
li x17, 0x7aca8b270b1cd152
li x18, 0xda6f0ec36c1af2aa
li x19, 0x1c7613ee499bd861
li x20, 0x45157ed0e3817847
li x8, 0xc58bfaaf0fb59d4d
fmv.d.x f13, x8
li x8, 0x45c7f4f47483cf87
fmv.d.x f14, x8
li x8, 0x3277e2ae2f24494e
fmv.d.x f15, x8
li x8, 0x3e3ed2c5717960e1
fmv.d.x f16, x8
li x8, 0xbeca15d6ea946e60
fmv.d.x f17, x8
li x8, 0xb90d45bad22f7ba4
fmv.d.x f18, x8
li x8, 0x9721d5f3745cc0f0
fmv.d.x f19, x8
li x8, 0xbc1c6d2210dc1fc8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6ab23d8129c73202
sd x10, 0(x9)
li x10, 0x446a547608d378fd
sd x10, 8(x9)
li x10, 0x570388d342df442a
sd x10, 16(x9)
li x10, 0x55134957a5b4bd14
sd x10, 24(x9)
li x10, 0x7d77c26c3c9672ca
sd x10, 32(x9)
li x10, 0x8135ee10c2411cfe
sd x10, 40(x9)
li x10, 0xb89e84b2da7a06b5
sd x10, 48(x9)
li x10, 0x9af5ac0079a48bf5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff5f000000
fmv.d.x f15, x8
li x8, 0xc3f9e04bbed1f5
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xb90d45bad22f7ba4
fmv.d.x f18, x8
li x8, 0xfff0000000000000
fmv.d.x f19, x8
li x8, 0xc3fd0bc7988aaf6f
fmv.d.x f20, x8
li x8, 0xc3f9e04bbed1f5
li x9, 0x0
li x10, 0x8fffffd3
li x11, 0x8fffffb7
li x12, 0x0
li x13, 0x0
li x14, 0x0
li x15, 0x0
li x16, 0x8000000000000000
li x17, 0xffffffffffffffff
li x18, 0xffffffffffffffff
li x19, 0x0
li x20, 0x0
csrrs x15, fflags, x0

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
