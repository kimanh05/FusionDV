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
li x13, 0xf9d542e437c60413
li x14, 0x3155bef4d05ce634
li x15, 0xc7877898e8fc83f9
li x16, 0x432f77f7751ff074
li x17, 0xe1f1b6a1d84d6c56
li x18, 0xb2f290a5b4c10b05
li x19, 0xe4c527f30312018a
li x20, 0xad5bae6f045996d4
li x8, 0xf193088b61499a03
fmv.d.x f13, x8
li x8, 0xc9a0ad9178a0cdb5
fmv.d.x f14, x8
li x8, 0x29c94386ffcd9062
fmv.d.x f15, x8
li x8, 0x1b1300bf40a0c9cd
fmv.d.x f16, x8
li x8, 0xa18c74b04687cd81
fmv.d.x f17, x8
li x8, 0x4df4c6f268e790ab
fmv.d.x f18, x8
li x8, 0xbcc766bd987dfb42
fmv.d.x f19, x8
li x8, 0x929b00ac0461d37c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcec70c2b56772aa
sd x10, 0(x9)
li x10, 0x469b61b5e6fb901a
sd x10, 8(x9)
li x10, 0x167dce13b035dc4a
sd x10, 16(x9)
li x10, 0xbe70a5fa593599c9
sd x10, 24(x9)
li x10, 0x1114c6719c287706
sd x10, 32(x9)
li x10, 0x492c09cfe1b193a3
sd x10, 40(x9)
li x10, 0x993e6f3855e84b3a
sd x10, 48(x9)
li x10, 0x472da59c6c9aeafd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1446186815 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 357158795 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f16, dyn # Post data-sensitive cleanup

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
