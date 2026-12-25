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
li x13, 0xa9f145bc907c535b
li x14, 0x565539cb5edb0a0a
li x15, 0x8c65fc23a4baf746
li x16, 0x52ad52a4e31ce3b2
li x17, 0x3fb20531efd9169
li x18, 0xd64bf518b2a64a51
li x19, 0xd2b9b4c51d61c8cd
li x20, 0x97f68ad5e1ec464f
li x8, 0xf54dc25f208c6543
fmv.d.x f13, x8
li x8, 0xb423bd7425c538
fmv.d.x f14, x8
li x8, 0xcb9cca9b741634
fmv.d.x f15, x8
li x8, 0x630fff8843f1de2a
fmv.d.x f16, x8
li x8, 0x650fd3d3ba980749
fmv.d.x f17, x8
li x8, 0x885950b4b680806d
fmv.d.x f18, x8
li x8, 0x68cc3f803d172513
fmv.d.x f19, x8
li x8, 0x978019c5f12b2f9b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf9dd860135bfbc90
sd x10, 0(x9)
li x10, 0xe068b2b705dbf52c
sd x10, 8(x9)
li x10, 0xb77b8da2c54e259d
sd x10, 16(x9)
li x10, 0xcd8e37b99b5eb298
sd x10, 24(x9)
li x10, 0x2883fe3d4c6d62e0
sd x10, 32(x9)
li x10, 0x2c1f5fe218facb06
sd x10, 40(x9)
li x10, 0xde7968430edbc91
sd x10, 48(x9)
li x10, 0x836eda23cab8e89a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -2600442408000259711 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6627440097400649309 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f17, f19, dyn # Post data-sensitive cleanup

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
