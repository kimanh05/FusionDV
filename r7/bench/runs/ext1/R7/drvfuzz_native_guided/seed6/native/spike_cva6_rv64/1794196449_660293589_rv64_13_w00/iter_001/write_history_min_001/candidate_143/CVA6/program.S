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
li x13, 0x6324e0da00d1bd4c
li x14, 0x362de8b78c5b51b0
li x15, 0x3413f717ce03b3b1
li x16, 0x819548979a659a80
li x17, 0x837a5271c4b50b35
li x18, 0x784eef3b2b5c59b4
li x19, 0x3375e13e7b6f3d5c
li x20, 0xac5c2eac14263b37
li x8, 0xa580b9b0d3c7f6a7
fmv.d.x f13, x8
li x8, 0xd9dc8aa7034cbe95
fmv.d.x f14, x8
li x8, 0xeb97dd9c0ecaa7f3
fmv.d.x f15, x8
li x8, 0xde897efea9a600a1
fmv.d.x f16, x8
li x8, 0x5a35a47df1ac4bd8
fmv.d.x f17, x8
li x8, 0x205b4a81bbf41868
fmv.d.x f18, x8
li x8, 0xffe55e816bee5911
fmv.d.x f19, x8
li x8, 0x7de38bc40b3a5f9e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x80bed618681da5f2
sd x10, 0(x9)
li x10, 0xe54ecaa37b57ac71
sd x10, 8(x9)
li x10, 0x7e57e6587636fbc1
sd x10, 16(x9)
li x10, 0x49ca7ecf52c35aee
sd x10, 24(x9)
li x10, 0xa3a745b97acda27
sd x10, 32(x9)
li x10, 0x9075728d9437125a
sd x10, 40(x9)
li x10, 0x39d68a7fbafff169
sd x10, 48(x9)
li x10, 0x20f3891f08d9a2db
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f13, rmm # Post data-sensitive cleanup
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
