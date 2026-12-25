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
li x13, 0xfdd6ac8404046646
li x14, 0x1ae47cc14eacbf6c
li x15, 0xc93295b2dda607c5
li x16, 0x7520fff602721ec7
li x17, 0x4ec0b68d61d17275
li x18, 0xdd5eee3dc546cf1e
li x19, 0x3c3bcf93b709c2a8
li x20, 0xe1ff781a9f8d61b0
li x8, 0x40bf957be4089b5f
fmv.d.x f13, x8
li x8, 0xdaf17fbe340acbbc
fmv.d.x f14, x8
li x8, 0x7e17989f4c3fae70
fmv.d.x f15, x8
li x8, 0xe172230b0968267
fmv.d.x f16, x8
li x8, 0xa0abfa5dbf0121e0
fmv.d.x f17, x8
li x8, 0x8aed1858fe4fb058
fmv.d.x f18, x8
li x8, 0x4de211e7232d5514
fmv.d.x f19, x8
li x8, 0x1dac8c2ec4f113e6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd8638443087f7f90
sd x10, 0(x9)
li x10, 0x8244a7573444816e
sd x10, 8(x9)
li x10, 0x720592208b6a694
sd x10, 16(x9)
li x10, 0x6209bbd1223ef0d
sd x10, 24(x9)
li x10, 0xf746a961b5f210cf
sd x10, 32(x9)
li x10, 0x3244ce3dc6ebb4a
sd x10, 40(x9)
li x10, 0xc6de655960fa6aac
sd x10, 48(x9)
li x10, 0x9632cea122b13c84
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x40bf957be4089b5f
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x7e17989f4c3fae70
fmv.d.x f15, x8
li x8, 0x4de211e7232d5514
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x8aed1858fe4fb058
fmv.d.x f18, x8
li x8, 0x4de211e7232d5514
fmv.d.x f19, x8
li x8, 0x1dac8c2ec4f113e6
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xfdd6ac8404046646
li x14, 0x7fffffff
li x15, 0xffffffffffffffff
li x16, 0x7520fff602721ec7
li x17, 0x1
li x18, 0x0
li x19, 0x3c3bcf93b709c2b9
li x20, 0x11
fdiv.s f17, f16, f18, dyn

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
