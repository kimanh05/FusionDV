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
li x13, 0x1d867d51a7ec423e
li x14, 0xfccc83adcf658719
li x15, 0xe25690960602af73
li x16, 0x42d83e3f350579bc
li x17, 0xe176ff96edfdc1fc
li x18, 0x2c19e3d8398e9192
li x19, 0x766401bf022d76cc
li x20, 0xeb85cf10e096bd3c
li x8, 0x53104c53db83a429
fmv.d.x f13, x8
li x8, 0xf2a64751c4d381d0
fmv.d.x f14, x8
li x8, 0xca86a8d58336c109
fmv.d.x f15, x8
li x8, 0x17e19bcec9e10f82
fmv.d.x f16, x8
li x8, 0x1e838ce2c5cbf488
fmv.d.x f17, x8
li x8, 0x44a93e47e75fc3c8
fmv.d.x f18, x8
li x8, 0x8f1a4e787b7ba8a9
fmv.d.x f19, x8
li x8, 0xe448e407256856f5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcd16c8eb5a3a1743
sd x10, 0(x9)
li x10, 0xc7fe199b826a1d67
sd x10, 8(x9)
li x10, 0xef3f707f89d80d88
sd x10, 16(x9)
li x10, 0x1c5bb26531f221f2
sd x10, 24(x9)
li x10, 0xb5ff63ac619d872
sd x10, 32(x9)
li x10, 0x8dcc124bc6404119
sd x10, 40(x9)
li x10, 0x6119f0f3183f425e
sd x10, 48(x9)
li x10, 0x4066c50c87d99b6a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
slli x17, x16, 32
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, dyn # Post data-sensitive cleanup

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
