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
li x13, 0xca2692baa7a09ff4
li x14, 0x900dd3df89067f2d
li x15, 0xff2919721d1e0cb3
li x16, 0x6a9931ec8ae383f0
li x17, 0xf18ed2b6b3297d83
li x18, 0xb4e0600010c7dc23
li x19, 0xd7c3805c4d2acd31
li x20, 0x3d9a1281558a7fcb
li x8, 0x852db578326c8f89
fmv.d.x f13, x8
li x8, 0x649585625649168c
fmv.d.x f14, x8
li x8, 0x94a5f63bd4384c1d
fmv.d.x f15, x8
li x8, 0x9b19c8b1bb4032db
fmv.d.x f16, x8
li x8, 0xa78cc95f27b2fe1e
fmv.d.x f17, x8
li x8, 0x7db0a4586296d0d4
fmv.d.x f18, x8
li x8, 0xfbca5d71b131c45b
fmv.d.x f19, x8
li x8, 0xbce08903f59b075
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x34ab928dfa4d9604
sd x10, 0(x9)
li x10, 0xe7e017203bb17371
sd x10, 8(x9)
li x10, 0x463681cf52ab2f7e
sd x10, 16(x9)
li x10, 0x4b096c01bc1c5da4
sd x10, 24(x9)
li x10, 0x770df194e8b3be90
sd x10, 32(x9)
li x10, 0x15d2803f04320fb3
sd x10, 40(x9)
li x10, 0x877605bf0d774bec
sd x10, 48(x9)
li x10, 0xd915f80fb0eaa0dc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x13, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x13
c.lui x17, 0xfffe5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x17, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f17, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x15
c.nop
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x18, f20, rup
csrrs x15, fflags, x0
fcvt.s.lu f16, x20, rtz
csrrs x15, fflags, x0
fdiv.s f13, f18, f16, dyn
csrrs x13, fflags, x0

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
