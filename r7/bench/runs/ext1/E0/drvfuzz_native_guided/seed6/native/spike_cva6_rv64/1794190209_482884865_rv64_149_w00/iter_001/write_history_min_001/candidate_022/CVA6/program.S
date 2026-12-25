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
li x13, 0x53eba46fa9e0e2a3
li x14, 0xe1f7b590416486e4
li x15, 0xdb32aac1a8cc441f
li x16, 0xd62c52b5810aa996
li x17, 0xcae89a083292fd8a
li x18, 0xee4d8459bb3b0060
li x19, 0xcae621a628c818e1
li x20, 0xafe00443b0371831
li x8, 0xff9333c7d0da831d
fmv.d.x f13, x8
li x8, 0xdcf32474039ba5b9
fmv.d.x f14, x8
li x8, 0x2c831ddfc3d13c28
fmv.d.x f15, x8
li x8, 0x2948828621bf521f
fmv.d.x f16, x8
li x8, 0x151550aab9ae70a1
fmv.d.x f17, x8
li x8, 0xee84d2547043df28
fmv.d.x f18, x8
li x8, 0xb82c4709bd3dfc5
fmv.d.x f19, x8
li x8, 0x4a1709a1a865e5f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd5b2ddac90533233
sd x10, 0(x9)
li x10, 0x27fc326bfdf60818
sd x10, 8(x9)
li x10, 0x4b4717af29ddc45
sd x10, 16(x9)
li x10, 0x63b32eb9ad491d14
sd x10, 24(x9)
li x10, 0x9da71ba46f26b26
sd x10, 32(x9)
li x10, 0xb1d2021cb9dbd6be
sd x10, 40(x9)
li x10, 0x429f53f7f713e388
sd x10, 48(x9)
li x10, 0xa296f483f73d6116
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -196659820300289049 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -7663336031553866233 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f16, dyn # Post data-sensitive cleanup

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
