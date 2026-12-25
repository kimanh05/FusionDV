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
li x13, 0xb7524a5a1bb2f92a
li x14, 0x71a4bf3e1413e4ba
li x15, 0x283185bcdf9cddb7
li x16, 0xf1ecbc394b17032e
li x17, 0xd59b726521ecef2e
li x18, 0x3221c0e14b205d1c
li x19, 0xe73bec14fccc302b
li x20, 0x452ab840baec8ede
li x8, 0x372cdfe0a3684dbd
fmv.d.x f13, x8
li x8, 0x40a2aa7cb74a1711
fmv.d.x f14, x8
li x8, 0x8cef1e6100e626d2
fmv.d.x f15, x8
li x8, 0xcd79b34dcfe832d3
fmv.d.x f16, x8
li x8, 0xc2ff85496ed8d0b3
fmv.d.x f17, x8
li x8, 0xc0fc8bb6e49b7db2
fmv.d.x f18, x8
li x8, 0x289dd9b52854a6f0
fmv.d.x f19, x8
li x8, 0xde89c238668fafd9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7e97bfb21099cfb1
sd x10, 0(x9)
li x10, 0x7d0f60dec3e6c852
sd x10, 8(x9)
li x10, 0xfa705a78f6586ae4
sd x10, 16(x9)
li x10, 0xa7765e4d76b67ea8
sd x10, 24(x9)
li x10, 0xf14939b9bb5e0faa
sd x10, 32(x9)
li x10, 0x7902cf2c30f1e89b
sd x10, 40(x9)
li x10, 0x153a734fdfbb9153
sd x10, 48(x9)
li x10, 0x8061f59de22d812a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, dyn # Post data-sensitive cleanup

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
