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
li x13, 0x72be2094c52e7fd2
li x14, 0xd96f66a08562c7a6
li x15, 0x1f4766a7966513fd
li x16, 0x1562451157d48988
li x17, 0x8f3932f9a6951723
li x18, 0xd75f4b5b1d4b0eca
li x19, 0x68a99906fab70ed
li x20, 0xeb150f4cdeed49c
li x8, 0xa98c1965cd153d56
fmv.d.x f13, x8
li x8, 0x12c071746ebf62b3
fmv.d.x f14, x8
li x8, 0x79abccbb7425b253
fmv.d.x f15, x8
li x8, 0xa084af588b8c82bf
fmv.d.x f16, x8
li x8, 0xae26efe8a031f6a1
fmv.d.x f17, x8
li x8, 0x657d04b97f203ca4
fmv.d.x f18, x8
li x8, 0x796122b2d83c975d
fmv.d.x f19, x8
li x8, 0x1127f05d9afc05af
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcbbc451388320027
sd x10, 0(x9)
li x10, 0xc767c5d8cf9bce4c
sd x10, 8(x9)
li x10, 0x85db64a16038b046
sd x10, 16(x9)
li x10, 0xc5259702300da2e6
sd x10, 24(x9)
li x10, 0x65a5691cad9c348
sd x10, 32(x9)
li x10, 0x70e149ef855b0de5
sd x10, 40(x9)
li x10, 0xc5c5dc175db20003
sd x10, 48(x9)
li x10, 0xb2371d7c1e77d6b1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1737369085 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2789669859 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f15, dyn # Post data-sensitive cleanup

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
