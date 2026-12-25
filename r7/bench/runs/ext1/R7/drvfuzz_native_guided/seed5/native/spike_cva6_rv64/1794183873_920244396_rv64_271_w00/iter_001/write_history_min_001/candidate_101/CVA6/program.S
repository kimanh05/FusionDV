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
li x13, 0xc3e3941f7028e4e3
li x14, 0xf7b2b8c3ee41ba80
li x15, 0x182566fda77dfba4
li x16, 0xa07949816f9a11f3
li x17, 0xc09bda1a7eaf57ca
li x18, 0x10eba27e2106b72f
li x19, 0xbf6ff2ab7fa07cf1
li x20, 0x92173bac84fecbc3
li x8, 0x95a66c489a0c04ae
fmv.d.x f13, x8
li x8, 0x2e20c59f65e01293
fmv.d.x f14, x8
li x8, 0x858b18208d4d35a8
fmv.d.x f15, x8
li x8, 0xb00de2e02f94de88
fmv.d.x f16, x8
li x8, 0xd20f463c8219ddc6
fmv.d.x f17, x8
li x8, 0x6ab2484a8cb5ccbc
fmv.d.x f18, x8
li x8, 0x6ea85422bda40bc8
fmv.d.x f19, x8
li x8, 0x3c3afd8ad1549728
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x94d0983ef7b371a9
sd x10, 0(x9)
li x10, 0x8961470463b6fa94
sd x10, 8(x9)
li x10, 0x391937819a927179
sd x10, 16(x9)
li x10, 0x9fc7c18bbd9ee72d
sd x10, 24(x9)
li x10, 0xf850f14b1c8d1ab6
sd x10, 32(x9)
li x10, 0xba070fba0e4b4c02
sd x10, 40(x9)
li x10, 0xeee40c66f038f556
sd x10, 48(x9)
li x10, 0x910a9ad4af741614
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1096657130 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 928328852 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f16, dyn # Post data-sensitive cleanup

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
