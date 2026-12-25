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
li x13, 0x346e621ecaee7c20
li x14, 0x4bf65db8a34852c6
li x15, 0xfe4f32d088fdf599
li x16, 0xaed187f4aa4185c
li x17, 0xb8c47da9a4e09a94
li x18, 0x6c52d930841a233d
li x19, 0x89bed18f1bc74ebf
li x20, 0xa0efff526b464a3b
li x8, 0xdf1588c108301143
fmv.d.x f13, x8
li x8, 0x8b4e78b4de185f98
fmv.d.x f14, x8
li x8, 0xd7e29b57338a4756
fmv.d.x f15, x8
li x8, 0xff96d535caa3de92
fmv.d.x f16, x8
li x8, 0x749feb8bd66fcb98
fmv.d.x f17, x8
li x8, 0x7dbde0162e8c9986
fmv.d.x f18, x8
li x8, 0x8f146d2d53f66ee0
fmv.d.x f19, x8
li x8, 0x6c4fb786a647d60b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x62d32afe7b45def1
sd x10, 0(x9)
li x10, 0xfc800319601cdfcc
sd x10, 8(x9)
li x10, 0x933d6e36de135f5f
sd x10, 16(x9)
li x10, 0xc033b48cd18d696f
sd x10, 24(x9)
li x10, 0xf9ea6a763a129851
sd x10, 32(x9)
li x10, 0x7350a8aa0f478e04
sd x10, 40(x9)
li x10, 0xf01b76f4aeefbfe1
sd x10, 48(x9)
li x10, 0x766300539d500945
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919057
flw f19, 4(x9)
csrrs x20, fflags, x0
c.ebreak
fence.i
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x16
fcvt.d.l f16, x19, dyn
csrrs x18, fflags, x0
li x9, 2415919042
c.lw x14, 16(x9)
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f18, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 28
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x16, x17, x20
csrrsi x13, frm, 2
c.li x20, -21
li x12, 2415919051
lw x13, 14(x12)
fclass.s x20, f15
csrrs x14, fflags, x0
fli.s f19, -1.0
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 1
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x20, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x18
fence.i
li x9, 2415919039
fsd f19, 7(x9)
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x13, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x19
fence.i
fmax.d f14, f16, f15
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x15
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 11(x11)
fsub.s f13, f20, f20, rmm
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, dyn
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.or x14, x15
fence.i
fence.i
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x20, x19
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 6(x8)
fminm.d f19, f18, f15
csrrs x15, fflags, x0
fsgnjn.d f13, f17, f19
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x15, f16, f14
csrrs x18, fflags, x0
srai x19, x20, 53
srai x18, x15, 23
flt.d x13, f13, f19
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f13, f17, f17, rup
csrrs x16, fflags, x0
ori x14, x20, 775
li x17, -615327926302624293
csrrs x18, instret, x17
c.addw x15, x14
c.subw x14, x13
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x17, x18
c.srai x14, 41
fli.d f17, 0.4375
csrrs x15, fflags, x0
andi x17, x19, -393
c.xor x14, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x16, -1930
li x19, 1 # SDModel boundary_value: integer boundary operand
or x19, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x18, mtval2, 9
fcvt.s.l f13, x14, rdn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f15, f19, f13, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.wu f18, x16, rup
csrrs x19, fflags, x0
fence.i
fcvt.w.d x13, f16, rdn
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x20, x17
fsub.d f18, f17, f17, dyn
csrrs x19, fflags, x0
divuw x13, x17, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x16, x20, x15
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
sllw x18, x20, x17
csrrci x13, mtval, 18
li x2, 2415919039
c.lwsp x20, 16(sp)
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x19
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f17, 0x1.0p-3
csrrs x15, fflags, x0
fcvt.s.l f13, x16, rup
csrrs x14, fflags, x0
fence.tso
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x18, x13
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.nop
li x2, 2415919056
c.ldsp x20, 16(sp)
li x11, 2415919033
ld x19, 6(x11)
fle.s x16, f14, f19
csrrs x18, fflags, x0
fence.i
fmaxm.d f14, f17, f16
csrrs x20, fflags, x0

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
