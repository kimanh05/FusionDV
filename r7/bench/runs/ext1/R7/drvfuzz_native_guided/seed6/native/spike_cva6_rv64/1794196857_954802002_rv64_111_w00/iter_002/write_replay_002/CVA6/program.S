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
li x13, 0x14ccfe1b3101c964
li x14, 0x1e4cb58676701781
li x15, 0x85848ec602745691
li x16, 0x210b4e450eab5b78
li x17, 0xe07fa8203626a799
li x18, 0x94898593cfd349c2
li x19, 0x59d6f614568b29b3
li x20, 0xb9d36065e6317622
li x8, 0xb7da123164600ed7
fmv.d.x f13, x8
li x8, 0xaf7e474401482568
fmv.d.x f14, x8
li x8, 0x8c5993a4533bdb01
fmv.d.x f15, x8
li x8, 0x8183f524bdb717b7
fmv.d.x f16, x8
li x8, 0xbbda26b271641f4d
fmv.d.x f17, x8
li x8, 0xba57b4504b7f9800
fmv.d.x f18, x8
li x8, 0x17f5e3bd7b4c73e7
fmv.d.x f19, x8
li x8, 0xaa1f3d08a82c93cb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ded9f6f4a90e16d
sd x10, 0(x9)
li x10, 0xc25bacfc1f3f1e3e
sd x10, 8(x9)
li x10, 0x7935f5bc516aa43e
sd x10, 16(x9)
li x10, 0x4e3484694aee41bf
sd x10, 24(x9)
li x10, 0x637b08c942b8d462
sd x10, 32(x9)
li x10, 0x91c180cc78e7f0d
sd x10, 40(x9)
li x10, 0xcbd40de100d138f9
sd x10, 48(x9)
li x10, 0xfb47dc6e541e3917
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0xb7da123164600ed7
fmv.d.x f13, x8
li x8, 0xaf7e474401482568
fmv.d.x f14, x8
li x8, 0x8c5993a4533bdb01
fmv.d.x f15, x8
li x8, 0x8183f524bdb717b7
fmv.d.x f16, x8
li x8, 0xbbda26b271641f4d
fmv.d.x f17, x8
li x8, 0xba57b4504b7f9800
fmv.d.x f18, x8
li x8, 0x17f5e3bd7b4c73e7
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x8fffffc1
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x14ccfe1b3101c95b
li x14, 0x3c996b
li x15, 0x85848ec602745691
li x16, 0x210b4e450eab5b78
li x17, 0xb279fa693840000
li x18, 0x94898593cfd349c2
li x19, 0x7935f5bc516aa43e
li x20, 0xb9d36065e6317622
fdiv.s f15, f19, f15, rne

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
