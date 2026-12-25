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
li x13, 0x737da87e9a9d6994
li x14, 0x5f80702bf28c0d24
li x15, 0x6917e2dfd11b339b
li x16, 0x171445430dc27531
li x17, 0x2b6c8ee2c9faed65
li x18, 0xe092a7c46577a8ea
li x19, 0x96aa8b2923b55f30
li x20, 0xd9cd8c1b7cb95387
li x8, 0x8cd4b8885a79c9c5
fmv.d.x f13, x8
li x8, 0x9df6d6a7c34280e7
fmv.d.x f14, x8
li x8, 0x63571ad9cfdde87a
fmv.d.x f15, x8
li x8, 0x9d5e12edce0c8861
fmv.d.x f16, x8
li x8, 0xbef12b300585eb89
fmv.d.x f17, x8
li x8, 0x90ca6a05f9d28896
fmv.d.x f18, x8
li x8, 0x5c6e6e77453e4970
fmv.d.x f19, x8
li x8, 0xcf04d563b3915e6f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb3b42ef8f3f18dae
sd x10, 0(x9)
li x10, 0xa19e646d4d4373dc
sd x10, 8(x9)
li x10, 0x67ebcb7240d09744
sd x10, 16(x9)
li x10, 0xc1bc343e6cc711d8
sd x10, 24(x9)
li x10, 0xcfc268193053255f
sd x10, 32(x9)
li x10, 0x813839ffdaea20f2
sd x10, 40(x9)
li x10, 0x41034611694f17ce
sd x10, 48(x9)
li x10, 0x1a1d05b213bfacc4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3462681922719213391 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -1338486229938894484 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f16, dyn # Post data-sensitive cleanup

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
