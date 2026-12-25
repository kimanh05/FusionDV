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
li x13, 0xe3d8aad8ada37e62
li x14, 0x7d880e958fd3d21e
li x15, 0xe85c3b03d4f3b7bc
li x16, 0x45f81b902afd02c9
li x17, 0xb655fa859d014984
li x18, 0x6ef9f5024ae8ea5
li x19, 0x9b2a25140e0f2ae8
li x20, 0xba0f18d0d5110637
li x8, 0x3090625ac0589a7c
fmv.d.x f13, x8
li x8, 0x6ab0f495d629ad66
fmv.d.x f14, x8
li x8, 0xa3fa0d88b8612e68
fmv.d.x f15, x8
li x8, 0x270b25e78910e737
fmv.d.x f16, x8
li x8, 0xd41310b6c04450e9
fmv.d.x f17, x8
li x8, 0xb2058c708f866259
fmv.d.x f18, x8
li x8, 0xf77125341a7afd88
fmv.d.x f19, x8
li x8, 0x31f713eebb0bfabd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1b8d648c035b2f8f
sd x10, 0(x9)
li x10, 0x105eb715ff706774
sd x10, 8(x9)
li x10, 0x86f96bfde40953eb
sd x10, 16(x9)
li x10, 0x9bb9642abbd130e4
sd x10, 24(x9)
li x10, 0xc2f62e6ce5a22300
sd x10, 32(x9)
li x10, 0xb0bc6343c882a91b
sd x10, 40(x9)
li x10, 0x9791906edcee4d
sd x10, 48(x9)
li x10, 0x5f5647194628c92e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -6781520837835496161 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5604273148766884516 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f14, dyn # Post data-sensitive cleanup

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
