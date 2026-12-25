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
li x13, 0xa250c99f2a4855e7
li x14, 0x440fa9353f9ba51e
li x15, 0xeb3b44d5dddaa19a
li x16, 0xcd7d58fa9d86d1fd
li x17, 0xd7969a3a2036d2aa
li x18, 0xb38d694aa4ab6789
li x19, 0x43a493a536f22f08
li x20, 0x74da9adfd648187b
li x8, 0xb9b46a5986c62846
fmv.d.x f13, x8
li x8, 0x1314b98bb3ce9f42
fmv.d.x f14, x8
li x8, 0xf57385a7fad1aec0
fmv.d.x f15, x8
li x8, 0xe79aaf1eed93757a
fmv.d.x f16, x8
li x8, 0xde38cc2b20fc3fd5
fmv.d.x f17, x8
li x8, 0x4c5946ffc8910615
fmv.d.x f18, x8
li x8, 0x2581d6916e687caf
fmv.d.x f19, x8
li x8, 0xe3d926e494af5724
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4bd8a4fc43ecdad8
sd x10, 0(x9)
li x10, 0x18d9c1b0c9235e4b
sd x10, 8(x9)
li x10, 0x484bca27498717a9
sd x10, 16(x9)
li x10, 0xf87dc77517d822ba
sd x10, 24(x9)
li x10, 0xda7400d02f34f990
sd x10, 32(x9)
li x10, 0x8bf4faf9eedd66f9
sd x10, 40(x9)
li x10, 0x5ede3fc7c93c3c45
sd x10, 48(x9)
li x10, 0x39a9d98779d52e46
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x39
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x196a14eff467d6cf
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x1
fmv.d.x f16, x8
li x8, 0x10000000000000
fmv.d.x f17, x8
li x8, 0xfffffffffffff
fmv.d.x f18, x8
li x8, 0xa39bdcb6f8549d40
fmv.d.x f19, x8
li x8, 0xffffffff5f338d69
fmv.d.x f20, x8
li x8, 0x196a14eff467d6cf
li x9, 0x8fffffba
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x3
li x14, 0x3
li x15, 0x0
li x16, 0x0
li x17, 0xd7969a3a2036d2aa
li x18, 0x0
li x19, 0x3
li x20, 0x3
fdiv.d f17, f19, f14, dyn # Post data-sensitive cleanup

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
