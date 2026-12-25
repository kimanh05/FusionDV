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
li x13, 0x5e270824333b25bd
li x14, 0xd13e50de9a07f008
li x15, 0x23416c40704baf01
li x16, 0x2927fb7cf725fd41
li x17, 0x653f0263137fa22b
li x18, 0xb73fbec9ae691b16
li x19, 0x2f0c45a5dce4ee6a
li x20, 0xf21cfd572a4c0cab
li x8, 0xf8297b7939830069
fmv.d.x f13, x8
li x8, 0xe799832eb998be6f
fmv.d.x f14, x8
li x8, 0xed99e1abf477f19e
fmv.d.x f15, x8
li x8, 0xf29a282fc755341a
fmv.d.x f16, x8
li x8, 0xe9130fcd071827e7
fmv.d.x f17, x8
li x8, 0xad4baac4b4a37956
fmv.d.x f18, x8
li x8, 0x9f372bb62f09ddaa
fmv.d.x f19, x8
li x8, 0x850187c926f486a2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4ad2beeab90aceea
sd x10, 0(x9)
li x10, 0xaced5d577c1d6dfd
sd x10, 8(x9)
li x10, 0xdd1f13b5c99b0436
sd x10, 16(x9)
li x10, 0xe9717aa0342c3bb1
sd x10, 24(x9)
li x10, 0xa9008dcdce1815e4
sd x10, 32(x9)
li x10, 0x3751f1c81d4a8306
sd x10, 40(x9)
li x10, 0xe7d2d6813a3bcbcc
sd x10, 48(x9)
li x10, 0xf7492cf6d87344fd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1497878817 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4128123499 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0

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
