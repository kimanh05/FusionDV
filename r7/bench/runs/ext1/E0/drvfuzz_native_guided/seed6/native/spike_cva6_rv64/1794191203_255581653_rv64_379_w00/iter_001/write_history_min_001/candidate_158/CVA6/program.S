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
li x13, 0x4d29aeb036e61713
li x14, 0x5d21590f6084f56b
li x15, 0x557195992cd664be
li x16, 0x94c04af91076b3ef
li x17, 0x204952856943acef
li x18, 0xce4d26fcdae17fc
li x19, 0x2b006117ec282e62
li x20, 0xd77a11ba0685d0ad
li x8, 0x686136236a4183b3
fmv.d.x f13, x8
li x8, 0x300a7131d6123891
fmv.d.x f14, x8
li x8, 0xeb934bb046d1cdcd
fmv.d.x f15, x8
li x8, 0x7e47e3afedd65961
fmv.d.x f16, x8
li x8, 0x133f1de071015bab
fmv.d.x f17, x8
li x8, 0x80b7f8d0a9d51573
fmv.d.x f18, x8
li x8, 0xcd1ba2dc4ae8c52
fmv.d.x f19, x8
li x8, 0x9e09a5ea7e612976
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2d77aef4b2055518
sd x10, 0(x9)
li x10, 0xcdec67f1c51906fe
sd x10, 8(x9)
li x10, 0xf113dc21ea5f86c4
sd x10, 16(x9)
li x10, 0xbaf9249d24214fc7
sd x10, 24(x9)
li x10, 0xdbb47fe93d6373b9
sd x10, 32(x9)
li x10, 0xa4d3f82fe52cb030
sd x10, 40(x9)
li x10, 0x98e04118be5e8368
sd x10, 48(x9)
li x10, 0x801adb8bb555ef3b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3567123653679940704 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1734034968939783458 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f14, dyn # Post data-sensitive cleanup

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
