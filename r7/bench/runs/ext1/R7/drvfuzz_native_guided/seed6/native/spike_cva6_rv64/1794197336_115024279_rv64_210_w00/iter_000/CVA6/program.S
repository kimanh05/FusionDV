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
li x13, 0xc88c0923d6cba495
li x14, 0xefd37b5031ba499a
li x15, 0x1eeadaee53611c3f
li x16, 0xf3d35953b322f57a
li x17, 0xa3606afde4421fe5
li x18, 0x1b7e50855de831bd
li x19, 0x2e8e37bb0cfcb600
li x20, 0x9401d0b031653505
li x8, 0x6abc04052ef07639
fmv.d.x f13, x8
li x8, 0xbc090f36088ef725
fmv.d.x f14, x8
li x8, 0x70e8feb267b8efb8
fmv.d.x f15, x8
li x8, 0xfa7171ff44849f54
fmv.d.x f16, x8
li x8, 0x75fa33040bfc3271
fmv.d.x f17, x8
li x8, 0x806f91ff9b5044d8
fmv.d.x f18, x8
li x8, 0x8a73f7c53367c843
fmv.d.x f19, x8
li x8, 0x25050bfcfedc9a03
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x98e5ed165f8e93f0
sd x10, 0(x9)
li x10, 0xfa7d77c785b049af
sd x10, 8(x9)
li x10, 0x2eefaea24494da3c
sd x10, 16(x9)
li x10, 0xa4edd21634a3cfc4
sd x10, 24(x9)
li x10, 0x35e96efb7413d598
sd x10, 32(x9)
li x10, 0xe6b8f7954b1973d1
sd x10, 40(x9)
li x10, 0xf21c11e9b59d8350
sd x10, 48(x9)
li x10, 0xb0feae683d6b29f8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x13, x17
c.mv x13, x19
fclass.s x14, f14
csrrs x19, fflags, x0
csrrsi x16, dcsr, 16
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x17, x14, 1152
fltq.s x14, f16, f19
csrrs x20, fflags, x0
fsgnjx.s f18, f16, f18
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x9)
remu x20, x16, x18
remuw x17, x13, x17
froundnx.d f15, f13, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence orw, w
fli.d f19, 0x1.0p-7
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slliw x14, x19, 17
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 9(x8)
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x13, x18, x16
mulh x17, x18, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f17, f18, f18
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f13, f15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919065
lh x15, 16(x10)
li x8, 2415919070
flw f17, 2(x8)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x13, x17, x18
mulhsu x13, x18, x16
li x2, 2415919038
c.sdsp x17, 16(sp)
csrrsi x20, frm, 17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 21
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, dyn
csrrs x20, fflags, x0
fcvt.lu.s x16, f20, rdn
csrrs x19, fflags, x0
srl x18, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.mv x18, x16
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 15(x9)
fnmsub.s f20, f15, f15, f19, rmm
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x16, x20
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
subw x19, x17, x18
fmv.d.x f18, x15
csrrs x15, fflags, x0
fence.i
fminm.s f13, f14, f13
csrrs x19, fflags, x0
fminm.d f16, f20, f17
csrrs x13, fflags, x0
fmadd.d f20, f20, f17, f18, dyn
csrrs x19, fflags, x0
xori x17, x16, 427
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f18, x18, dyn
csrrs x16, fflags, x0
sub x19, x17, x16
remw x18, x17, x16
li x17, 1
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x18, frm, x17
c.slli x18, 2
c.mv x14, x19
feq.s x13, f16, f19
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x15
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x13
fence.i
and x19, x14, x14
fmv.d.x f15, x16
csrrs x20, fflags, x0
c.xor x13, x14
divuw x19, x13, x20
fsgnj.d f13, f20, f20
csrrs x13, fflags, x0
li x20, 2038744863123539949
csrrc x13, dscratch1, x20
fcvt.d.l f14, x17, rdn
csrrs x14, fflags, x0
fmadd.s f16, f14, f15, f14, dyn
csrrs x14, fflags, x0
remuw x19, x19, x14
fmadd.s f19, f15, f14, f20, dyn
csrrs x13, fflags, x0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
fmin.s f15, f20, f18
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 49
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x18
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x15, x18, x14
li x8, 2415919070
lh x19, 0(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x10, 2415919033
c.sd x13, 16(x10)
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, rmm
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
