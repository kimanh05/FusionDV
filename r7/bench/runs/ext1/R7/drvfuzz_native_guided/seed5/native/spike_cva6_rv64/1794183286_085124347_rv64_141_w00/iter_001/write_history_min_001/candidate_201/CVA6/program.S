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
li x13, 0x2e826735cae4589
li x14, 0x412a2c2757607d32
li x15, 0x1d5289c8a2edfe95
li x16, 0x838de3673f0bdb97
li x17, 0x8097fe4949a05bbc
li x18, 0x14e61caf55ca68b
li x19, 0x1154c4eb6f20be54
li x20, 0xd89637e7365d6c5
li x8, 0x3b5e084052dea891
fmv.d.x f13, x8
li x8, 0x1b50111e5e7a2e0f
fmv.d.x f14, x8
li x8, 0x2df73b63664cea6
fmv.d.x f15, x8
li x8, 0x31e117e85894d5ab
fmv.d.x f16, x8
li x8, 0xbca4e05e0c8b7c25
fmv.d.x f17, x8
li x8, 0x851f3e11ff1a660
fmv.d.x f18, x8
li x8, 0x8ad6a8208842d5db
fmv.d.x f19, x8
li x8, 0x6f9fd688b7e13060
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa66adc15901a983f
sd x10, 0(x9)
li x10, 0x8d2a6aa287c7efd1
sd x10, 8(x9)
li x10, 0x57f52c93ec5a2031
sd x10, 16(x9)
li x10, 0x7576ebaa909eb829
sd x10, 24(x9)
li x10, 0xa88ff2bd9633a0c
sd x10, 32(x9)
li x10, 0x28b467cc352b6d06
sd x10, 40(x9)
li x10, 0x831ff94fc28d0bca
sd x10, 48(x9)
li x10, 0x4847b88d0ff34d54
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f19, f19, f17, rdn
csrrs x16, fflags, x0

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
