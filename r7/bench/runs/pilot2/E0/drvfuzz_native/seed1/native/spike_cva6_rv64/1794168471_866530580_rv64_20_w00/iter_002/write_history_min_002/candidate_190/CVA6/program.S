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
li x13, 0xb3540ef3c987c0f3
li x14, 0x543b14a5b16fd8ac
li x15, 0xefa5be0e140f08be
li x16, 0xe926fcd370630f74
li x17, 0xef09a608bf58d68
li x18, 0x304c6f5cd8c6f25c
li x19, 0xf048cf4562de4577
li x20, 0x7f33e16091aba690
li x8, 0xb1b295183159517f
fmv.d.x f13, x8
li x8, 0x613faa5d2a7abb64
fmv.d.x f14, x8
li x8, 0x6d61a149fadc66b3
fmv.d.x f15, x8
li x8, 0xae6e84bde234a269
fmv.d.x f16, x8
li x8, 0x6fc4b084b984cf56
fmv.d.x f17, x8
li x8, 0x6f4d1169ab51fd07
fmv.d.x f18, x8
li x8, 0xc54850f9e65e1f12
fmv.d.x f19, x8
li x8, 0x915ce31ab522043e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x81eb944d17fcafca
sd x10, 0(x9)
li x10, 0x3262fbfaaff15822
sd x10, 8(x9)
li x10, 0x195c29a1d34c6fe7
sd x10, 16(x9)
li x10, 0x63057764373ce1
sd x10, 24(x9)
li x10, 0xaa0a637727727214
sd x10, 32(x9)
li x10, 0x89efeb6baa53fd94
sd x10, 40(x9)
li x10, 0x52b6a60ce7e2a3b3
sd x10, 48(x9)
li x10, 0x84818ac383f6b0d3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f19, dyn # Post data-sensitive cleanup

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
