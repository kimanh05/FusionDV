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
li x13, 0x99588480dd57534f
li x14, 0x74560820ab78c45c
li x15, 0xbcdf940f15ba257a
li x16, 0x87811332a8acab8f
li x17, 0xed8faace71cdcaa9
li x18, 0xb50a7d26e5f62e15
li x19, 0x807ea59f9faa7284
li x20, 0x409323e713715bc7
li x8, 0x3ead7c85225fa9b6
fmv.d.x f13, x8
li x8, 0xedaab97ffc6eaa83
fmv.d.x f14, x8
li x8, 0x19ca3df9d9955839
fmv.d.x f15, x8
li x8, 0x2f1adbb2f56f26d1
fmv.d.x f16, x8
li x8, 0xd609e64412d0bd13
fmv.d.x f17, x8
li x8, 0x263a8641916be14a
fmv.d.x f18, x8
li x8, 0x6aadf8826a6821df
fmv.d.x f19, x8
li x8, 0x15ed4ddb82066dfc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd558c72a6f8d2702
sd x10, 0(x9)
li x10, 0xa486110588c68a9f
sd x10, 8(x9)
li x10, 0x33cadcddbca9ba96
sd x10, 16(x9)
li x10, 0x16b368971f7fdd34
sd x10, 24(x9)
li x10, 0x885591504096dd57
sd x10, 32(x9)
li x10, 0x601701210b515565
sd x10, 40(x9)
li x10, 0x8098889e3fb8d903
sd x10, 48(x9)
li x10, 0x69051eef21f37cdb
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
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x69
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xaaaaaaaaaaaaaaaa
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0x6aadf8826a6821df
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffc1
li x10, 0x8fffffd0
li x11, 0x8fffffaa
li x12, 0x0
li x13, 0x11
li x14, 0x0
li x15, 0x11
li x16, 0x0
li x17, 0x11
li x18, 0xaaaaaaaaaaaaaaaa
li x19, 0x11
li x20, 0xffffffffffffffff
fdiv.s f14, f18, f16, dyn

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
