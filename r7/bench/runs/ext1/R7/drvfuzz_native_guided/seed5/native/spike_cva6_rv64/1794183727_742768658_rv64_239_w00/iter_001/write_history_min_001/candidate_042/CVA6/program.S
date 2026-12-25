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
li x13, 0xe21b09ad78941994
li x14, 0x362efdbc2446a8fd
li x15, 0x20e5ecfa76bd211f
li x16, 0x264b010944f56bf7
li x17, 0x4dbcce171dc5e18c
li x18, 0x86cbd54df1f6dc1e
li x19, 0x946fe923b5b27c63
li x20, 0x9ba761f534df1d45
li x8, 0x74cde79dd496ef95
fmv.d.x f13, x8
li x8, 0x323768fe4d9260e6
fmv.d.x f14, x8
li x8, 0x4633df83fd15e424
fmv.d.x f15, x8
li x8, 0xa4a16c3e04e9aac4
fmv.d.x f16, x8
li x8, 0x8855ba37697696c8
fmv.d.x f17, x8
li x8, 0x3d4e67e2fdb07cf0
fmv.d.x f18, x8
li x8, 0x183ed3351970a529
fmv.d.x f19, x8
li x8, 0x58920adda6459c44
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xaac40978d441207e
sd x10, 0(x9)
li x10, 0xfdd34b67605c1919
sd x10, 8(x9)
li x10, 0x172c0b488c19e4bb
sd x10, 16(x9)
li x10, 0x25bb72c9bc29ed73
sd x10, 24(x9)
li x10, 0x9cf59e1521187220
sd x10, 32(x9)
li x10, 0x52e3f8a4dc8a0674
sd x10, 40(x9)
li x10, 0x12fee61f118176d6
sd x10, 48(x9)
li x10, 0x1abf23552f1dbf9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -1336677817827481398 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 7157443111771108404 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f20, dyn # Post data-sensitive cleanup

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
