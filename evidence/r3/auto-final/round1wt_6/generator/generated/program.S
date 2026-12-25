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
li x13, 0x40ccb86e3ad7e15f
li x14, 0x1e37e66dd5979019
li x15, 0x9dc2f65d39debcc4
li x16, 0x757290b5f03298fc
li x17, 0x237d4d5e59c09e38
li x18, 0xec7cdfea3287d65e
li x19, 0xc1ef4bf08e4330be
li x20, 0x17443148d9ad842e
li x8, 0x3c2f49914b68bc95
fmv.d.x f13, x8
li x8, 0x2c3e96a798abc858
fmv.d.x f14, x8
li x8, 0x1a9206321dbee12d
fmv.d.x f15, x8
li x8, 0xb63b0f870537bbd9
fmv.d.x f16, x8
li x8, 0xb6c7a650e0d96162
fmv.d.x f17, x8
li x8, 0xfa13437d80191c35
fmv.d.x f18, x8
li x8, 0x6e390c6a82656cc2
fmv.d.x f19, x8
li x8, 0x2bbc5396ab8c1117
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9de79a36c923531a
sd x10, 0(x9)
li x10, 0x320cb6fb40e41c6a
sd x10, 8(x9)
li x10, 0x6bffe2e0dac6b2c
sd x10, 16(x9)
li x10, 0xb33afc84ea0a2030
sd x10, 24(x9)
li x10, 0x12ed211d7fd9e40
sd x10, 32(x9)
li x10, 0xd96a17064eee4a4d
sd x10, 40(x9)
li x10, 0xa0b4ad75a18b4c22
sd x10, 48(x9)
li x10, 0x8e8226eb6f64cdae
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x19, f18, rdn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.d x13, f14, dyn
csrrs x13, fflags, x0
fcvt.lu.d x18, f16, rup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x16, f14, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0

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
