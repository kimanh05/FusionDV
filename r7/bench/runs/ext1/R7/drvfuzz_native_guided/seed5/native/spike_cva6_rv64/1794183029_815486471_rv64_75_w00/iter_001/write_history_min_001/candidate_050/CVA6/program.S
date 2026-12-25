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
li x13, 0xe407455daec25d83
li x14, 0x91dfdecaa7179a26
li x15, 0x9fd3e5b68d95f5f7
li x16, 0x513e9d828942a269
li x17, 0x27d9ee9b1fa5535d
li x18, 0x3de8eaa0a737e36c
li x19, 0x4e92ed716e1a8786
li x20, 0x5fd57965add5f1e0
li x8, 0x3957bcaa69b160c4
fmv.d.x f13, x8
li x8, 0x3705aed6eff52054
fmv.d.x f14, x8
li x8, 0xfef713032b03838f
fmv.d.x f15, x8
li x8, 0x34339b34ef5a547e
fmv.d.x f16, x8
li x8, 0x8b39b7f3b5fb04f4
fmv.d.x f17, x8
li x8, 0x51452a9f930661f8
fmv.d.x f18, x8
li x8, 0x31876f96ee0c4bd5
fmv.d.x f19, x8
li x8, 0xb457a0c77837d8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9d38bccc81e3fb84
sd x10, 0(x9)
li x10, 0x8bd74846e47a364b
sd x10, 8(x9)
li x10, 0xb14e1bba0cbb7371
sd x10, 16(x9)
li x10, 0x177d9063f0b43e64
sd x10, 24(x9)
li x10, 0x59850447c76c2f35
sd x10, 32(x9)
li x10, 0xce506fa5a5a3de26
sd x10, 40(x9)
li x10, 0x50587e601793b762
sd x10, 48(x9)
li x10, 0xcf393d9f32803694
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsqrt.s f20, f15, dyn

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
