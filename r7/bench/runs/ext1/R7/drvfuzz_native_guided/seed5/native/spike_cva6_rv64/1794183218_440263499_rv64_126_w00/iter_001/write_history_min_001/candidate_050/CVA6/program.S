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
li x13, 0xfb7d38307e6d7730
li x14, 0x3a76e799a6867e1a
li x15, 0xf7f258d96faf0698
li x16, 0xc03b003e119060e2
li x17, 0x9f585f2d913ec82e
li x18, 0xb597054e8ec03cd5
li x19, 0xb9d84e4e69c6e386
li x20, 0xd79c5c8a9b9bad2c
li x8, 0x50343fe392e7f321
fmv.d.x f13, x8
li x8, 0xc9357cef6779de65
fmv.d.x f14, x8
li x8, 0xd8cce0581d055acc
fmv.d.x f15, x8
li x8, 0xdddca61611d96bdc
fmv.d.x f16, x8
li x8, 0xf12490cd458d174c
fmv.d.x f17, x8
li x8, 0x59e4dc2932dd7d3
fmv.d.x f18, x8
li x8, 0xcc5432044f047178
fmv.d.x f19, x8
li x8, 0x98750f1ba990e32f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3fba848b2bc43ab6
sd x10, 0(x9)
li x10, 0x10a3e7df643b74b8
sd x10, 8(x9)
li x10, 0x7c23b89a8b570a32
sd x10, 16(x9)
li x10, 0xc19162a7b1afa8dc
sd x10, 24(x9)
li x10, 0x5b8bda06763c2d8a
sd x10, 32(x9)
li x10, 0x79bdad1cc2b68f3c
sd x10, 40(x9)
li x10, 0x64361a5fe635a90d
sd x10, 48(x9)
li x10, 0x7a82e1d9cdc5d5c9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, -1974014888739336666 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3811923418199608046 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f19, rtz # Post data-sensitive cleanup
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
