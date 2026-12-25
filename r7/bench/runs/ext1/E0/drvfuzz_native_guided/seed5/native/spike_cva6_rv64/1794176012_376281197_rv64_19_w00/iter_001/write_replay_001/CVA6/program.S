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
li x13, 0x48c79ba1505fd676
li x14, 0x384e49d9ca4c07a3
li x15, 0xa9e843310ec8ff6a
li x16, 0x3eb6f2859ae70af9
li x17, 0xa10ca8922ef1d3a3
li x18, 0xc885f7a17cfaa9f1
li x19, 0xe4e7c0a8973ea7d1
li x20, 0xa7e98d3df3c7ef84
li x8, 0x1eb73a4dc1db3fb7
fmv.d.x f13, x8
li x8, 0xbe5d7c1aa5ee51cb
fmv.d.x f14, x8
li x8, 0x38ec68f68777ed64
fmv.d.x f15, x8
li x8, 0x986eead48e4b96e6
fmv.d.x f16, x8
li x8, 0x1173b77a0a4ceceb
fmv.d.x f17, x8
li x8, 0xc6749bb059e5cf77
fmv.d.x f18, x8
li x8, 0xab1093d3643db984
fmv.d.x f19, x8
li x8, 0xa056a7d1c331640d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x944afd0f35344ef9
sd x10, 0(x9)
li x10, 0x4a8f90639e8321a0
sd x10, 8(x9)
li x10, 0xe8fbb34684dcbbcf
sd x10, 16(x9)
li x10, 0x90e9d1750f81997d
sd x10, 24(x9)
li x10, 0x717e0762ff0c4410
sd x10, 32(x9)
li x10, 0xa8cf71590d7dd91
sd x10, 40(x9)
li x10, 0x6b4747fbc7e3e886
sd x10, 48(x9)
li x10, 0x734d5306904bbf25
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x73
sb x9, 0(x8)
li x8, 0x31d93274b81a0ce8
fmv.d.x f13, x8
li x8, 0x7ff0000000000000
fmv.d.x f14, x8
li x8, 0x38ec68f68777ed64
fmv.d.x f15, x8
li x8, 0x986eead48e4b96e6
fmv.d.x f16, x8
li x8, 0x748f3908e3888b93
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xab1093d3643db984
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x31d93274b81a0ce8
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x581672c20c38107c
li x14, 0x0
li x15, 0x0
li x16, 0xffffffffffffffff
li x17, 0xffffffff80000000
li x18, 0xffffffff80000671
li x19, 0x0
li x20, 0xa7e98d3df3c7ef84
csrrs x19, fflags, x0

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
