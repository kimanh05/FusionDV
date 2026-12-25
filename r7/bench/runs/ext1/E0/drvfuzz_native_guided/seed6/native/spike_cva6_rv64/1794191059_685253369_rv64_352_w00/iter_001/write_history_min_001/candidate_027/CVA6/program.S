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
li x13, 0x531c2bf7087ff520
li x14, 0x1421144a473ee94d
li x15, 0x1a2ed37468a2beff
li x16, 0x73268ee8d086d5a5
li x17, 0xb533df547b174382
li x18, 0x43300190268b517b
li x19, 0x6044495f5bf95451
li x20, 0xa890382b676bcd6b
li x8, 0x76faf43aa804b5bc
fmv.d.x f13, x8
li x8, 0x3e7856cc4ac95b45
fmv.d.x f14, x8
li x8, 0xddb36a42889d39cc
fmv.d.x f15, x8
li x8, 0x31371f8d256a2480
fmv.d.x f16, x8
li x8, 0x7d4d07bf4ccb18f7
fmv.d.x f17, x8
li x8, 0x5038d226c9b91350
fmv.d.x f18, x8
li x8, 0xbc6d50324c0474a4
fmv.d.x f19, x8
li x8, 0x21879de6b689a7bc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4137f3f4bd2e4732
sd x10, 0(x9)
li x10, 0xae4d4b015d0aaf6f
sd x10, 8(x9)
li x10, 0xb07416e698e8c7fa
sd x10, 16(x9)
li x10, 0x1c70eaa5bc31ea77
sd x10, 24(x9)
li x10, 0x8980275dafbc497b
sd x10, 32(x9)
li x10, 0xfedeca9e12f64930
sd x10, 40(x9)
li x10, 0x73b33cb018b0458b
sd x10, 48(x9)
li x10, 0xf91a05094be5f934
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3074872477 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 87240334 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f17, dyn # Post data-sensitive cleanup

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
