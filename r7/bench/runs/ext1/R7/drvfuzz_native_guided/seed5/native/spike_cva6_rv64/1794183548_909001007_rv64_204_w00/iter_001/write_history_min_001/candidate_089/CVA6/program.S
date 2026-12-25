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
li x13, 0x69a138bc1f2f1cc
li x14, 0x87fb36c8b34a80d5
li x15, 0xffac3c4a797d793a
li x16, 0xa627f2ddffd4452c
li x17, 0xbba13ff4407eef0
li x18, 0xc2bef81d04d8436
li x19, 0xda22731de75b9078
li x20, 0x6ff1b8ff187257c2
li x8, 0x878565c5cfd2efb3
fmv.d.x f13, x8
li x8, 0xec5ec0c035a6b9f5
fmv.d.x f14, x8
li x8, 0xae0ecc99e0641242
fmv.d.x f15, x8
li x8, 0xffb37fa892beff75
fmv.d.x f16, x8
li x8, 0xd9ea51de1022b29a
fmv.d.x f17, x8
li x8, 0xcaaa9b1ae5c95f46
fmv.d.x f18, x8
li x8, 0xb0a577aefb32074e
fmv.d.x f19, x8
li x8, 0x6352ee41825fe632
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9c5c1e280764567d
sd x10, 0(x9)
li x10, 0x25026ae0be861a60
sd x10, 8(x9)
li x10, 0xe90d377e95c1645d
sd x10, 16(x9)
li x10, 0xdc714abd0afd6a18
sd x10, 24(x9)
li x10, 0x9921b73e2146d117
sd x10, 32(x9)
li x10, 0xee3e7a180ef21bef
sd x10, 40(x9)
li x10, 0x97f3fb00f514dc3a
sd x10, 48(x9)
li x10, 0xfe62e58b22adf67d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -5040383407401878287 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7902577782629702459 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f18, dyn # Post data-sensitive cleanup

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
