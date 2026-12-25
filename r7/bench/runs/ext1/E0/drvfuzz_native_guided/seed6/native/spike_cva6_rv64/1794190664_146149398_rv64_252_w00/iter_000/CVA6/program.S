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
li x13, 0x75fe1f0eda74ee36
li x14, 0x1528518b4e0c4019
li x15, 0x8ee53ab8c556ffab
li x16, 0x270dd0b51d8b26c2
li x17, 0xd99891b8d199de47
li x18, 0x27ffe31e907d6a19
li x19, 0xe788d47f893781a8
li x20, 0xbb77c718f9d062f1
li x8, 0x2c8b996bfbf978bd
fmv.d.x f13, x8
li x8, 0x83cdb9a4bbc7e2bd
fmv.d.x f14, x8
li x8, 0x7b2e2e339047b7a
fmv.d.x f15, x8
li x8, 0x56520ef197d7fa13
fmv.d.x f16, x8
li x8, 0xdd9c31f3daf03257
fmv.d.x f17, x8
li x8, 0x3a27b563d2cba3bb
fmv.d.x f18, x8
li x8, 0x2050ad9bff0b9033
fmv.d.x f19, x8
li x8, 0xef2369d94c8c0318
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbe078468a83c83d5
sd x10, 0(x9)
li x10, 0x43cb6b054cb3815f
sd x10, 8(x9)
li x10, 0xb369939fc9645c85
sd x10, 16(x9)
li x10, 0x2bea332930d42a56
sd x10, 24(x9)
li x10, 0x8f0944bf83ed318c
sd x10, 32(x9)
li x10, 0x3d9ca658a4ba958d
sd x10, 40(x9)
li x10, 0x23bb0117a68275ae
sd x10, 48(x9)
li x10, 0x4f74cd6ca949b5de
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x10)
sll x19, x13, x14
li x11, 2415919070
c.lw x14, 16(x11)
c.lui x17, 0x16
fsgnj.s f19, f15, f15
csrrs x19, fflags, x0
fcvt.w.d x17, f20, rdn
csrrs x13, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x10)
li x11, 2415919053
c.lw x15, 0(x11)
fmaxm.d f18, f17, f19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f20, f19, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fround.d f13, f13, dyn
csrrs x16, fflags, x0
fsub.s f17, f19, f17, rmm
csrrs x17, fflags, x0
addw x16, x14, x18
fence.i
fsqrt.d f19, f16, dyn
csrrs x16, fflags, x0
li x18, 6707270362947984752
csrrs x19, dpc, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
c.lui x19, 0x8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x17, 0xffff3
li x11, 2415919070
lhu x19, 13(x11)
feq.d x20, f19, f13
csrrs x16, fflags, x0
fence.i
fence.tso
remu x15, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.li x13, -14
xori x13, x18, 573
mulhsu x19, x15, x16
sltiu x17, x14, 1061
mulh x17, x18, x18
li x9, 2415919050
ld x14, 9(x9)
fsgnj.d f16, f15, f13
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919043
lhu x13, 12(x8)
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x16
fcvt.d.wu f19, x13
csrrs x16, fflags, x0
fence.i
c.or x13, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, rtz
csrrs x16, fflags, x0
fadd.s f16, f16, f15, dyn
csrrs x14, fflags, x0
fminm.s f15, f13, f16
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 10(x9)
csrrs x17, fflags, x0
divu x19, x19, x15
fleq.s x19, f20, f18
csrrs x14, fflags, x0
fmul.s f18, f16, f18, dyn
csrrs x19, fflags, x0
sra x15, x18, x17
fmax.s f20, f18, f19
csrrs x15, fflags, x0
divu x14, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 8621952128699022852
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch1, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, rdn
csrrs x16, fflags, x0
li x11, 2415919063
lb x17, 3(x11)
subw x18, x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x15, 749568
fence.i
c.lui x16, 0xd
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x8)
fltq.d x16, f18, f18
csrrs x13, fflags, x0
li x2, 2415919035
c.sdsp x19, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f15, f18, f19
csrrs x14, fflags, x0
fence.i
c.sub x15, x13
fence.i
mulh x16, x20, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fnmsub.d f15, f17, f17, f18, dyn
csrrs x13, fflags, x0
li x8, 2415919040
flw f16, 16(x8)
csrrs x13, fflags, x0
divuw x15, x14, x20
fmax.d f16, f17, f15
csrrs x15, fflags, x0
fcvt.d.s f16, f20
csrrs x13, fflags, x0
fsgnj.d f13, f19, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f14, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f16, f20, f17
csrrs x17, fflags, x0
li x2, 2415919051
c.swsp x16, 16(sp)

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
