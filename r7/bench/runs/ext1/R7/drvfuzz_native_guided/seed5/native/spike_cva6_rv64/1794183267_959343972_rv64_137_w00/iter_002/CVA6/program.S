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
li x13, 0xe8e1b9d73fc4e783
li x14, 0x954b8f0850f580c
li x15, 0x176f01fa184db28c
li x16, 0x8700d23b50e92a96
li x17, 0xd6c93178961578d6
li x18, 0xb3bee8f093f519f
li x19, 0x771db702d10cc2be
li x20, 0xc4e64420f445ad56
li x8, 0x5ac1ad2a0934645d
fmv.d.x f13, x8
li x8, 0x860080007ef4c728
fmv.d.x f14, x8
li x8, 0xdbc026b830f4d68f
fmv.d.x f15, x8
li x8, 0x7cd78b557f478ba8
fmv.d.x f16, x8
li x8, 0x883422ebd2c271a1
fmv.d.x f17, x8
li x8, 0x7a89b7e753972249
fmv.d.x f18, x8
li x8, 0x51bb839cfaa741c1
fmv.d.x f19, x8
li x8, 0x4a1726a28b86c284
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5d8370b68288fe30
sd x10, 0(x9)
li x10, 0xa94c52ab917f7a65
sd x10, 8(x9)
li x10, 0x4c53009bcec3b096
sd x10, 16(x9)
li x10, 0x9e8315ab6fc7cb51
sd x10, 24(x9)
li x10, 0x43a4475a9ba7a4a5
sd x10, 32(x9)
li x10, 0xfc86c5c7cc08be23
sd x10, 40(x9)
li x10, 0xa6eae1f43227ff8e
sd x10, 48(x9)
li x10, 0x8049e6e4180d35d2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x13, x18
srli x14, x19, 44
fdiv.s f16, f18, f17, rdn
csrrs x20, fflags, x0
csrrs x19, fflags, x0
c.ebreak
fadd.d f16, f16, f18, rup
csrrs x18, fflags, x0
fence.i
andi x13, x14, 584
csrrci x18, mscratch, 6
fsgnjx.d f14, f16, f16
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
