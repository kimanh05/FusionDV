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
li x13, 0x9a16a9afce3951f8
li x14, 0xda72c4e6ec8d49ad
li x15, 0xa4d9d8c2f9b9efdc
li x16, 0x73fe473f41047116
li x17, 0x2a7daff412973e72
li x18, 0x17d2204b238a5744
li x19, 0x8901d89deee91e26
li x20, 0x2c5672fee76af5b4
li x8, 0x5c5a1d0d209faef2
fmv.d.x f13, x8
li x8, 0x2e01eae1747dc715
fmv.d.x f14, x8
li x8, 0x82054707330a5d5c
fmv.d.x f15, x8
li x8, 0x58a0ae65629df575
fmv.d.x f16, x8
li x8, 0x14dfd6daf1fe6839
fmv.d.x f17, x8
li x8, 0x5133839b1efd2a84
fmv.d.x f18, x8
li x8, 0x6b7372e6a14abf31
fmv.d.x f19, x8
li x8, 0x272a973a289adef6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8ef78e0eb13a279a
sd x10, 0(x9)
li x10, 0x7e5a626c85b2d134
sd x10, 8(x9)
li x10, 0x64007ea062f8e671
sd x10, 16(x9)
li x10, 0x9ac34d8deea4a9ba
sd x10, 24(x9)
li x10, 0x8f1203d8f1a71e49
sd x10, 32(x9)
li x10, 0x31fe5e17f67cf0fd
sd x10, 40(x9)
li x10, 0x6a679be7bb34d7c6
sd x10, 48(x9)
li x10, 0x31665635a4adaf00
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -901321305376216411 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4523415155683089541 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f18, dyn # Post data-sensitive cleanup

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
