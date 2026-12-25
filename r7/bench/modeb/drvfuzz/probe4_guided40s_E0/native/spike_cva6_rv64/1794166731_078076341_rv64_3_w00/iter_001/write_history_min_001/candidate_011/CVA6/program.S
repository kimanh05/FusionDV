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
li x13, 0x2bed02fdec6d2841
li x14, 0x3227758485281e4e
li x15, 0xa7c654728676cfd6
li x16, 0x92d51a847fb84df7
li x17, 0xb41c2275e869733e
li x18, 0x9d6192bc722cfea6
li x19, 0xcf06c765645aa924
li x20, 0x3bbf4d023c069f6e
li x8, 0xd2ce8b411668641
fmv.d.x f13, x8
li x8, 0xfbdb2edd0feadc49
fmv.d.x f14, x8
li x8, 0xd9947648314ceeb9
fmv.d.x f15, x8
li x8, 0x8f10a64db03a4d41
fmv.d.x f16, x8
li x8, 0xc75a7ddf25c907ab
fmv.d.x f17, x8
li x8, 0x955f9386758430e4
fmv.d.x f18, x8
li x8, 0xa5515495568ed7aa
fmv.d.x f19, x8
li x8, 0xd997cf517767d71e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6f0d0efcdba0e1d1
sd x10, 0(x9)
li x10, 0xc07ce203247cba42
sd x10, 8(x9)
li x10, 0xf1ef335ef49167cb
sd x10, 16(x9)
li x10, 0x734ec5cb068c36fb
sd x10, 24(x9)
li x10, 0xfbb131eb347c49
sd x10, 32(x9)
li x10, 0x4ace4ad1de2df465
sd x10, 40(x9)
li x10, 0x93485246684e5194
sd x10, 48(x9)
li x10, 0x74c8e872225433ca
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.d f16, f17, f13, rtz
csrrs x17, fflags, x0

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
