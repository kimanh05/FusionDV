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
li x13, 0x1fb4a1cabecf026
li x14, 0x3046f9d8f406b62e
li x15, 0xf03aaacfaa1109dd
li x16, 0xd8ddbf25f6c7e710
li x17, 0xd237ce95727d0841
li x18, 0x4ecff61850f1a8cc
li x19, 0xde746a2eef873af1
li x20, 0xeea7e29c9ae67c90
li x8, 0xd978e11972c8485f
fmv.d.x f13, x8
li x8, 0xf667f6b273a36ef3
fmv.d.x f14, x8
li x8, 0xa8ca31177bb17c94
fmv.d.x f15, x8
li x8, 0x2231d93513006a45
fmv.d.x f16, x8
li x8, 0x1c54af345f307c87
fmv.d.x f17, x8
li x8, 0x32e7e55c68faac27
fmv.d.x f18, x8
li x8, 0x21c1c223d7cc8a59
fmv.d.x f19, x8
li x8, 0x8ceaa48c202708e3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x63372a4d22451f7b
sd x10, 0(x9)
li x10, 0x9b00640b38dd279
sd x10, 8(x9)
li x10, 0xc74daaafacb5d63
sd x10, 16(x9)
li x10, 0x30d3e90cf5b5a7ee
sd x10, 24(x9)
li x10, 0xc45a472a566e00ad
sd x10, 32(x9)
li x10, 0x23f7e0e69515f027
sd x10, 40(x9)
li x10, 0x9eadfd1d1e7060f4
sd x10, 48(x9)
li x10, 0x5fe1a729659b9d67
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f14, f16, dyn # Post data-sensitive cleanup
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
