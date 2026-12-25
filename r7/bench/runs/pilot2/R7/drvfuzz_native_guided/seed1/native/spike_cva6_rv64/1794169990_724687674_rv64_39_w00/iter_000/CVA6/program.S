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
li x13, 0xb3962ffa5f7fbad0
li x14, 0xb0ad971e22ca24b3
li x15, 0xd52f1c30cecdab4a
li x16, 0x9e83193f1de9df38
li x17, 0xa95096d84e4cba30
li x18, 0x9140f3749a89807d
li x19, 0x727a09db741b3b51
li x20, 0x72c2ed8a47639d4
li x8, 0xcc9f19647bc23bab
fmv.d.x f13, x8
li x8, 0x82c8be67971cc597
fmv.d.x f14, x8
li x8, 0xda3881f1785ba7e4
fmv.d.x f15, x8
li x8, 0x136764d6161c951b
fmv.d.x f16, x8
li x8, 0xce570061bb6e4de3
fmv.d.x f17, x8
li x8, 0xf32fd607786aa28f
fmv.d.x f18, x8
li x8, 0xe94fe696c27e5f72
fmv.d.x f19, x8
li x8, 0xfa4ac5452e76fc20
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe953a2425c40ed4b
sd x10, 0(x9)
li x10, 0xba53d78471f6b418
sd x10, 8(x9)
li x10, 0xa7e5699a0d90d86e
sd x10, 16(x9)
li x10, 0x5f9bc718e6a908a7
sd x10, 24(x9)
li x10, 0x4cda54b87e0d3233
sd x10, 32(x9)
li x10, 0x8bfd3f71224e7da9
sd x10, 40(x9)
li x10, 0xbeb55c82077cc2d0
sd x10, 48(x9)
li x10, 0xaa5c9039985a4e02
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
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
addi x18, x19, 1583
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
fence.i
fcvt.wu.s x16, f18, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x19
c.andi x15, 22
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 9(x11)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x18, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
divu x13, x17, x18
fnmsub.d f16, f16, f13, f13, rdn
csrrs x18, fflags, x0
fsgnj.d f13, f19, f14
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x15
fnmsub.s f19, f17, f13, f17, dyn
csrrs x13, fflags, x0
xori x20, x13, -1559
fence.i
fcvt.l.s x16, f15, dyn
csrrs x19, fflags, x0
c.ebreak
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x19, x15
c.nop
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 41
mulhu x15, x16, x15
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 6(x8)
csrrs x18, fflags, x0
fmadd.d f20, f14, f20, f18, dyn
csrrs x14, fflags, x0
c.lui x16, 0x13
fcvt.w.d x15, f14, dyn
csrrs x15, fflags, x0
fence.i
fmax.d f19, f13, f18
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x20
slt x17, x17, x16
mulh x16, x14, x13
fdiv.s f18, f18, f16, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 0(sp)
c.ebreak
li x11, 2415919044
c.lw x15, 12(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f16, f18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x16, x20
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 15(x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x16
fminm.d f14, f14, f13
csrrs x16, fflags, x0
fnmsub.d f17, f13, f13, f15, dyn
csrrs x19, fflags, x0
csrrwi x19, fflags, 12
li x12, 2415919058
lhu x14, 10(x12)
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 3(x8)
csrrsi x14, instret, 30
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x16, fflags, x0
fmadd.s f14, f17, f17, f20, rne
csrrs x17, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x8)
csrrs x15, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 2
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x13, x19
li x12, 2415919070
flw f19, 13(x12)
csrrs x19, fflags, x0
fmin.d f18, f13, f14
csrrs x17, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 2(x10)
fence.i
fmadd.d f17, f16, f15, f18, rdn
csrrs x17, fflags, x0
fnmadd.s f17, f17, f16, f15, rne
csrrs x20, fflags, x0
mulh x15, x15, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 2(x10)
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, 10
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x19, x14, 7
fmv.w.x f20, x14
csrrs x19, fflags, x0
remu x16, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f17, f20, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.s x15, f18
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x20, x20
li x8, 2415919046
sb x18, 0(x8)
fle.s x20, f14, f17
csrrs x18, fflags, x0
li x8, 2415919067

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
