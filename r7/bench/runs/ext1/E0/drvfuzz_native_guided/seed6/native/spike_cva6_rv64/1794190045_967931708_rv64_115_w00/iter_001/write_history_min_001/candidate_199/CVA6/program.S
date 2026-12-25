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
li x13, 0xab4a8ddabef091be
li x14, 0x1b9d4d60fab25644
li x15, 0xb2861862abb3ab4
li x16, 0x5ccd2ddd0373d7de
li x17, 0xe3b0c6cd898a2297
li x18, 0x64827ea401d2b195
li x19, 0x21b292f535483d84
li x20, 0xa3c7accb07666578
li x8, 0xb20f1fe0f9cad6ab
fmv.d.x f13, x8
li x8, 0x443eec341ae0ed3
fmv.d.x f14, x8
li x8, 0xf13f5c93241104e2
fmv.d.x f15, x8
li x8, 0x97a71636c9e4265c
fmv.d.x f16, x8
li x8, 0x649e48852e3cb9f3
fmv.d.x f17, x8
li x8, 0xd591e8a1234f2b4a
fmv.d.x f18, x8
li x8, 0x75e4eb50d2d8f279
fmv.d.x f19, x8
li x8, 0x5e26db91b52b9295
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x727ab0070374538b
sd x10, 0(x9)
li x10, 0xd62590a2eefc3350
sd x10, 8(x9)
li x10, 0x19e8cda4c5dd7c7
sd x10, 16(x9)
li x10, 0x54f1ffa3b2760331
sd x10, 24(x9)
li x10, 0x7426b480832be8e6
sd x10, 32(x9)
li x10, 0xfa61be32579ef60b
sd x10, 40(x9)
li x10, 0x992790dd928effd4
sd x10, 48(x9)
li x10, 0x6d51139ce4316cd8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 753498597 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2420978850 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f15, dyn # Post data-sensitive cleanup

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
