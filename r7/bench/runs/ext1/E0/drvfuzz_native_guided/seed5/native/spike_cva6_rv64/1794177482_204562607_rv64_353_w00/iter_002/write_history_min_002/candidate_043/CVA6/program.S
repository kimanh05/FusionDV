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
li x13, 0x1b47bbc66be5bc4c
li x14, 0xa677e9759b2521d3
li x15, 0x33d36f0e143a034e
li x16, 0xdfeda6b8a61fe0c4
li x17, 0xbb386909e527fbf4
li x18, 0xc2916dcafcdad042
li x19, 0xb39bba9f9c2be56e
li x20, 0x52abea8777df566a
li x8, 0xe5f4bd74f74e72cb
fmv.d.x f13, x8
li x8, 0x910b9d14313389b5
fmv.d.x f14, x8
li x8, 0x9b19720e4cd667ea
fmv.d.x f15, x8
li x8, 0xc1f7a586871987b9
fmv.d.x f16, x8
li x8, 0x57a9ad6f63d0cd1d
fmv.d.x f17, x8
li x8, 0xd31819016942ac11
fmv.d.x f18, x8
li x8, 0xae0812e773db23cb
fmv.d.x f19, x8
li x8, 0x27adea689d79cf09
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x52a6dea78612724f
sd x10, 0(x9)
li x10, 0x568795df3caff6ea
sd x10, 8(x9)
li x10, 0x9ce5038491f3b893
sd x10, 16(x9)
li x10, 0x4bcae285aa7a6d6f
sd x10, 24(x9)
li x10, 0xa44a48c2efab4f15
sd x10, 32(x9)
li x10, 0x65af8378126961e9
sd x10, 40(x9)
li x10, 0xfe884687ac5ecee
sd x10, 48(x9)
li x10, 0xe2472587a84f83ab
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2044910806 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2695432051 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f17, dyn # Post data-sensitive cleanup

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
