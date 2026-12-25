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
li x13, 0xcb1bf549b5db670c
li x14, 0x72285595d044134c
li x15, 0xaefbf02ce5fdd19e
li x16, 0x9db298808287f5b3
li x17, 0x6c0ba2f75c570f21
li x18, 0xd35555fd04712fa8
li x19, 0x7888ffbdcb4a632e
li x20, 0x3686019cf272319b
li x8, 0x37a400eba0f7b7d3
fmv.d.x f13, x8
li x8, 0x28fb31f8b321a3c3
fmv.d.x f14, x8
li x8, 0x7cc44a255a2faf4b
fmv.d.x f15, x8
li x8, 0x43e73072287132a0
fmv.d.x f16, x8
li x8, 0x6045805f5f4fe2f6
fmv.d.x f17, x8
li x8, 0x54190718fa10733d
fmv.d.x f18, x8
li x8, 0x75f4df53c5772c0d
fmv.d.x f19, x8
li x8, 0xa21afcdcc5074c63
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1c14002a7a695805
sd x10, 0(x9)
li x10, 0x90579367cad0d2f2
sd x10, 8(x9)
li x10, 0x3b263145ba651f1e
sd x10, 16(x9)
li x10, 0x3f9c66e64f6b5a69
sd x10, 24(x9)
li x10, 0x6a8eb1d59226456f
sd x10, 32(x9)
li x10, 0x6efd594a2658f66e
sd x10, 40(x9)
li x10, 0x4ac558a469b084a6
sd x10, 48(x9)
li x10, 0x52411ec76f55572a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.d.wu f15, x19
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, dyn
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, rtz
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x15, fflags, x0
fcvt.d.w f13, x15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x13, f20, rmm
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x18, f20, rdn
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, dyn # Post data-sensitive cleanup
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
