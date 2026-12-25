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
li x13, 0xd0bc4494384cde5
li x14, 0x22ee68584c9bd85c
li x15, 0x98af78962026d4fd
li x16, 0x81fb2339a09926f0
li x17, 0xbc63c062ee80291e
li x18, 0x4bffc008522f1a68
li x19, 0x4cd4aecc4581405e
li x20, 0xe2b1bd5a9610b399
li x8, 0x2e7855558b1ecd9d
fmv.d.x f13, x8
li x8, 0xf50e0fc9974a11a1
fmv.d.x f14, x8
li x8, 0x94441ad29c743eb9
fmv.d.x f15, x8
li x8, 0x92e911dd33aefffc
fmv.d.x f16, x8
li x8, 0x7c3a45dcfb20c0f8
fmv.d.x f17, x8
li x8, 0x56fc57998ffe38df
fmv.d.x f18, x8
li x8, 0xe0bb694eac3d282
fmv.d.x f19, x8
li x8, 0xdd654039fdb6131e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1703cb5fe2a025c
sd x10, 0(x9)
li x10, 0xbfface4460c339a6
sd x10, 8(x9)
li x10, 0x4ccc332c5de2abc8
sd x10, 16(x9)
li x10, 0x93bc574c50612d55
sd x10, 24(x9)
li x10, 0xe5254a2b9ad8d785
sd x10, 32(x9)
li x10, 0x24a75e9b978c6f76
sd x10, 40(x9)
li x10, 0x7564ba364fd127aa
sd x10, 48(x9)
li x10, 0x7f482d8f9dc44218
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3671128877 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 788716558 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f15, dyn # Post data-sensitive cleanup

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
