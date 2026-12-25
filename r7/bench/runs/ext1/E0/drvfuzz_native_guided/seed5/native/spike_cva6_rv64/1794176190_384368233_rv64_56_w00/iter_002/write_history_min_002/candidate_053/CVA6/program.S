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
li x13, 0x10c2653cd29905bf
li x14, 0x29347ecf00ed2731
li x15, 0x69e3551136b1b2d9
li x16, 0x304a70affd0415
li x17, 0xf88cdd5303af154
li x18, 0xc3a1d9f3669c7e66
li x19, 0xd3720e2e975048fd
li x20, 0x260c723d1bbfc37e
li x8, 0x4fa1e9eb777a5aab
fmv.d.x f13, x8
li x8, 0xce83a3e56be6f870
fmv.d.x f14, x8
li x8, 0xff89bd01dabae589
fmv.d.x f15, x8
li x8, 0x46441d2a1f173e34
fmv.d.x f16, x8
li x8, 0x22b2b32c1d128115
fmv.d.x f17, x8
li x8, 0xb41c8a345892d5b0
fmv.d.x f18, x8
li x8, 0x8464915e898b470c
fmv.d.x f19, x8
li x8, 0x3727fac6fd9e4762
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xca79172e7038fad9
sd x10, 0(x9)
li x10, 0xc222d4cd918bb1fd
sd x10, 8(x9)
li x10, 0x1c92595de5c4abc9
sd x10, 16(x9)
li x10, 0x908ecf909e00bb3b
sd x10, 24(x9)
li x10, 0x8100fce2a579d629
sd x10, 32(x9)
li x10, 0xb5fea0ace4c606e0
sd x10, 40(x9)
li x10, 0x992e1f7f82169984
sd x10, 48(x9)
li x10, 0x516e50ad09e07b81
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3945109257 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2699326511 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0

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
