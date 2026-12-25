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
li x13, 0x707c8f4fdd248c75
li x14, 0x49a39ee8666797f8
li x15, 0x23aae7135d9a1060
li x16, 0x3ace6c5bca3148eb
li x17, 0x88325714e760dc25
li x18, 0x3e17729dca3c5902
li x19, 0xb3b0cdd8985803ff
li x20, 0xc8508ca98bf85467
li x8, 0xeeeb9be235d62f61
fmv.d.x f13, x8
li x8, 0x7458d496e9a0c3df
fmv.d.x f14, x8
li x8, 0xf76594a5cdbea057
fmv.d.x f15, x8
li x8, 0x16a1fa5351480120
fmv.d.x f16, x8
li x8, 0x3052c641be726e72
fmv.d.x f17, x8
li x8, 0x545807680c7320
fmv.d.x f18, x8
li x8, 0xeaec0175064f26da
fmv.d.x f19, x8
li x8, 0x7381c21f18eb1879
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a9110d64128d225
sd x10, 0(x9)
li x10, 0x11e187ed17b340fd
sd x10, 8(x9)
li x10, 0x4f9f53f3793385f0
sd x10, 16(x9)
li x10, 0xc7c32b381d9f95b1
sd x10, 24(x9)
li x10, 0x5028e12c18e58119
sd x10, 32(x9)
li x10, 0x9b5a469839f84f7a
sd x10, 40(x9)
li x10, 0x150872c7c9e585a9
sd x10, 48(x9)
li x10, 0x6efd355eb11fab1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x18, x17
fence.tso
fdiv.s f15, f18, f18, rtz
csrrs x14, fflags, x0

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
