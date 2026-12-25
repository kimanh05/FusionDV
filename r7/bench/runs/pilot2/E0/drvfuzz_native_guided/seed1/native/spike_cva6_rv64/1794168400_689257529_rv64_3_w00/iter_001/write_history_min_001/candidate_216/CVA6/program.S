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
li x13, 0x948faf0fe0981e72
li x14, 0x6612ccc06c760947
li x15, 0x56c05454c3a26604
li x16, 0x83b25aef81ede0ab
li x17, 0x4f9884dbcc06f3c0
li x18, 0x67aa93d60e023d30
li x19, 0x6afc637c28d35838
li x20, 0x41e72e3dce19b676
li x8, 0xf9b2a3a383a43a61
fmv.d.x f13, x8
li x8, 0x41d69cf253b4f993
fmv.d.x f14, x8
li x8, 0x672afdb15619913f
fmv.d.x f15, x8
li x8, 0x4185483a02397cea
fmv.d.x f16, x8
li x8, 0xb611fb71d0da04b7
fmv.d.x f17, x8
li x8, 0xa81146e0e5744e9f
fmv.d.x f18, x8
li x8, 0x4fbcaeab9e5a2bfe
fmv.d.x f19, x8
li x8, 0xcd44a43eb8362a6f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4d5fa698cff991fb
sd x10, 0(x9)
li x10, 0xc3202f3f9e2a9edc
sd x10, 8(x9)
li x10, 0xd198ffe0713f47a1
sd x10, 16(x9)
li x10, 0x4046a8e488fb3d25
sd x10, 24(x9)
li x10, 0xa9e6fb40c996f05a
sd x10, 32(x9)
li x10, 0x28c928619408a96a
sd x10, 40(x9)
li x10, 0xc4d16466015e23ff
sd x10, 48(x9)
li x10, 0x8ee54b0501f223b2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 272126572 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2439070029 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f14, dyn # Post data-sensitive cleanup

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
