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
li x13, 0x9cc44e559d10b3f
li x14, 0x6fbca40ce1c0250c
li x15, 0x971d279e5e464397
li x16, 0x9ae3c48599681de8
li x17, 0x34e80d6b84871b61
li x18, 0xd010e7f0d5364454
li x19, 0xd6224c48c514a987
li x20, 0xa23dcbd19a78acf2
li x8, 0xdc705a0384716c2f
fmv.d.x f13, x8
li x8, 0x21ceeb0ebf369072
fmv.d.x f14, x8
li x8, 0xbcd5e7fe299eb29b
fmv.d.x f15, x8
li x8, 0x995c23ee2f6722b2
fmv.d.x f16, x8
li x8, 0x10c8be1f611b41ae
fmv.d.x f17, x8
li x8, 0xc786e3f782a66a77
fmv.d.x f18, x8
li x8, 0x32a137eb60d4a951
fmv.d.x f19, x8
li x8, 0xff3835637fa233e4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1d31d3939d0dc0d7
sd x10, 0(x9)
li x10, 0x548000aabb9caa71
sd x10, 8(x9)
li x10, 0x5aa3934608ddc0f9
sd x10, 16(x9)
li x10, 0xf808c228741d97d0
sd x10, 24(x9)
li x10, 0x1360954b17e683d1
sd x10, 32(x9)
li x10, 0xf5720b0b5059b3cb
sd x10, 40(x9)
li x10, 0x221bfb30ea96abb6
sd x10, 48(x9)
li x10, 0x48427166201f153c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2649726639 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1382886245 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f15, dyn # Post data-sensitive cleanup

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
