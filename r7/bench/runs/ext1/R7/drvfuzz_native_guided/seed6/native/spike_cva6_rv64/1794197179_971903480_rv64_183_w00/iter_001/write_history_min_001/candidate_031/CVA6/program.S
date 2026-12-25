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
li x13, 0x805426f3dd7db84
li x14, 0x8da61a5d0da2e1e3
li x15, 0x156b0db729b58e77
li x16, 0xc9979321e4f38d20
li x17, 0x14b22b5b9db26a7e
li x18, 0xdb1d6528a28d3dae
li x19, 0xd5ced101d5f2f9c8
li x20, 0x63c0c635039ed02d
li x8, 0x4da191e77a94a3d6
fmv.d.x f13, x8
li x8, 0xce28da09228f47c2
fmv.d.x f14, x8
li x8, 0xae812060dbab7c56
fmv.d.x f15, x8
li x8, 0xe8a368073bff1221
fmv.d.x f16, x8
li x8, 0xe3d654d211778ba7
fmv.d.x f17, x8
li x8, 0x9ee22113f66291d1
fmv.d.x f18, x8
li x8, 0x852a759359606843
fmv.d.x f19, x8
li x8, 0x9e9b0441ceb528ab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf5e16cee45361fbd
sd x10, 0(x9)
li x10, 0x444a62c03e39fcd9
sd x10, 8(x9)
li x10, 0xbc5e9062385604d8
sd x10, 16(x9)
li x10, 0xb69318a15a802fda
sd x10, 24(x9)
li x10, 0x7d50991c2b089101
sd x10, 32(x9)
li x10, 0x2e993e3b64ad6c83
sd x10, 40(x9)
li x10, 0xa4ae50b915c48b49
sd x10, 48(x9)
li x10, 0xe863673039ab8d24
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1858662436 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3763221820 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f15, dyn # Post data-sensitive cleanup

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
