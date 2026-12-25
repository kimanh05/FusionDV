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
li x13, 0x593b4d4fd7035b9e
li x14, 0x77c83f91489498e7
li x15, 0xaaaa92b9559052a3
li x16, 0xb82093c2f157c65b
li x17, 0xaf2defacd0c14c61
li x18, 0xfce4599aee2e01b9
li x19, 0x16e8f59562d25319
li x20, 0x1f90a41debd34a3
li x8, 0xad1f90e81575565e
fmv.d.x f13, x8
li x8, 0x8a50c33ba5c6c69f
fmv.d.x f14, x8
li x8, 0xbd01a18a9ffc58b2
fmv.d.x f15, x8
li x8, 0x6038fa8d04eabca0
fmv.d.x f16, x8
li x8, 0xd3ad2141f3964ca8
fmv.d.x f17, x8
li x8, 0xa719368dd5addc7c
fmv.d.x f18, x8
li x8, 0xdbbd05ce786d0d13
fmv.d.x f19, x8
li x8, 0xef5e7db715903c47
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2e6afe49ff33907f
sd x10, 0(x9)
li x10, 0xfa3c006d5c3090e1
sd x10, 8(x9)
li x10, 0xf181bde8b681862f
sd x10, 16(x9)
li x10, 0x3a20e70b0a405828
sd x10, 24(x9)
li x10, 0x718cfa1b227e7654
sd x10, 32(x9)
li x10, 0x7e86c6bab49305ea
sd x10, 40(x9)
li x10, 0x801ef069b0c601e5
sd x10, 48(x9)
li x10, 0x6f4e0793141057cb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4094336288 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2992837315 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f19, dyn # Post data-sensitive cleanup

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
