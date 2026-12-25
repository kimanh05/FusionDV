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
li x13, 0xe68fc5f81e2c9213
li x14, 0x9809630431c23521
li x15, 0x199f3e371ae628c3
li x16, 0xcf65525972f4bc9d
li x17, 0x78dcfcbeb3618396
li x18, 0xb7e92ebad204479f
li x19, 0x30ba5754c700b55b
li x20, 0xef6b609e4f9f8349
li x8, 0x7dfd274cf98bd0bc
fmv.d.x f13, x8
li x8, 0x47873400109244ce
fmv.d.x f14, x8
li x8, 0x3fcd2bdf7e8d3672
fmv.d.x f15, x8
li x8, 0xde2e51fa57d7e9f0
fmv.d.x f16, x8
li x8, 0xb9cc1d9ba34de063
fmv.d.x f17, x8
li x8, 0xf3f533ea95ea7ff3
fmv.d.x f18, x8
li x8, 0x19940c1f7c4bcade
fmv.d.x f19, x8
li x8, 0x934429683e04bc7f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1e3cb985158111f
sd x10, 0(x9)
li x10, 0xc96a23533d70a133
sd x10, 8(x9)
li x10, 0x28ea41cd280e00de
sd x10, 16(x9)
li x10, 0x3496242c8d45fcb0
sd x10, 24(x9)
li x10, 0xa52a1702ed791c66
sd x10, 32(x9)
li x10, 0x6e2ef76673cb16b1
sd x10, 40(x9)
li x10, 0x575cbd7f56734676
sd x10, 48(x9)
li x10, 0x9f67adad9f36a37c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fdiv.s f20, f19, f13, dyn # Post data-sensitive cleanup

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
