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
li x13, 0x751ceb10af182e36
li x14, 0x483b1d10c83d42bd
li x15, 0x28802b30d7599f56
li x16, 0x9d3efee5cb53dfb1
li x17, 0xf1df3e605576a1f0
li x18, 0x42c7b0a8f5fa346f
li x19, 0x8bd8d8c2776789e3
li x20, 0xe5b83d8b23ec2617
li x8, 0x97c772ab38169c08
fmv.d.x f13, x8
li x8, 0xf7042edda8b9058c
fmv.d.x f14, x8
li x8, 0x9224ee2afd3b14c6
fmv.d.x f15, x8
li x8, 0x20f2cd7be5754b79
fmv.d.x f16, x8
li x8, 0xdcf636e095abbb3
fmv.d.x f17, x8
li x8, 0x74dd1a256ebccc64
fmv.d.x f18, x8
li x8, 0x6d614498b4b2695a
fmv.d.x f19, x8
li x8, 0x8db1891779131ca2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xde4eab919f1f1181
sd x10, 0(x9)
li x10, 0x5804dacc8003cd92
sd x10, 8(x9)
li x10, 0xe9f5ebc2f78c59f0
sd x10, 16(x9)
li x10, 0xdb57a7bc2c4aeb7d
sd x10, 24(x9)
li x10, 0x783306458dddc865
sd x10, 32(x9)
li x10, 0x5f102389f33433af
sd x10, 40(x9)
li x10, 0x1b552a833e494a08
sd x10, 48(x9)
li x10, 0xe731ccbf29ce4b73
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1185386843 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1759863944 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f17, dyn # Post data-sensitive cleanup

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
