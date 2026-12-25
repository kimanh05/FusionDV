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
li x13, 0x2e727beb71dbf800
li x14, 0x50d1f6771d6255fe
li x15, 0xa1388dfe8628b79b
li x16, 0xdc16dbd1379c37dc
li x17, 0xaf5b43c497911ebc
li x18, 0x8c9266b9de6d81a7
li x19, 0xd2e8522273ed84f2
li x20, 0x4fe411052f348de
li x8, 0x98e37e02c2d735ea
fmv.d.x f13, x8
li x8, 0x3a93eb1a7064438d
fmv.d.x f14, x8
li x8, 0x712d238314fd9bbb
fmv.d.x f15, x8
li x8, 0x2728ff3123816ecf
fmv.d.x f16, x8
li x8, 0x322a1e79d43175f6
fmv.d.x f17, x8
li x8, 0xcd793a7c27e920f6
fmv.d.x f18, x8
li x8, 0xc1e8ff5f4a537ad9
fmv.d.x f19, x8
li x8, 0x65591811057fd924
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb3b2de1dee5b53e9
sd x10, 0(x9)
li x10, 0xa8c553c567b9ffdb
sd x10, 8(x9)
li x10, 0x3694ca762b755671
sd x10, 16(x9)
li x10, 0x14309c42630bec78
sd x10, 24(x9)
li x10, 0xe57b735484c8c68f
sd x10, 32(x9)
li x10, 0x4c1aae20a316f425
sd x10, 40(x9)
li x10, 0x61914add5e7e1e0
sd x10, 48(x9)
li x10, 0xcb0c216a56ee7480
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -746027679471254611 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2030018159616195028 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f19, dyn # Post data-sensitive cleanup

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
