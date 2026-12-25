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
li x13, 0x552e81b30af8749d
li x14, 0xb77d134a7332b0eb
li x15, 0x28abc840fd93fff3
li x16, 0x8bd147df1ea81e4
li x17, 0xbd29abd59ee9ef1f
li x18, 0x526b2a7219a020a2
li x19, 0x96c4ba69eaede00
li x20, 0xa3ae5e35563f7eb4
li x8, 0xe403fab5ace5a96a
fmv.d.x f13, x8
li x8, 0x1709c43f87928032
fmv.d.x f14, x8
li x8, 0x5628957d7f820537
fmv.d.x f15, x8
li x8, 0x822a098f3b1ba7e7
fmv.d.x f16, x8
li x8, 0xa3dea863be55df0a
fmv.d.x f17, x8
li x8, 0x8d2256f72a063207
fmv.d.x f18, x8
li x8, 0xe41d3e97d71ff72
fmv.d.x f19, x8
li x8, 0x644669a8bcbe978b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x54a95a52f339f38c
sd x10, 0(x9)
li x10, 0x18a24e81e0b2f69b
sd x10, 8(x9)
li x10, 0x2d7428d7b7076a85
sd x10, 16(x9)
li x10, 0xbec3aed62f7055e6
sd x10, 24(x9)
li x10, 0x1373a20a56266cfd
sd x10, 32(x9)
li x10, 0x293ee2f591f435bb
sd x10, 40(x9)
li x10, 0x9ad9495c41ab1468
sd x10, 48(x9)
li x10, 0x4d3ab1ca508c32dc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.d f17, f18, f14, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4913619076999780486 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -928576598848360050 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x17, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, dyn
csrrs x20, fflags, x0
c.lui x20, 0x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
fcvt.s.d f16, f17, rmm
csrrs x13, fflags, x0
sraw x17, x15, x20
fmv.x.w x13, f16
csrrs x14, fflags, x0
c.andi x14, -12
sraw x13, x14, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
slti x18, x13, 1517
fmul.s f16, f17, f18, rtz
csrrs x20, fflags, x0
fsub.s f18, f16, f16, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f20, 0.625
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x17
fence.i
remu x18, x14, x20
li x9, 2415919051
fsd f19, 6(x9)
csrrs x16, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 13(x12)
fle.s x13, f18, f17
csrrs x15, fflags, x0
c.and x15, x14
li x9, 2415919036
c.ld x13, 0(x9)
fsgnj.s f20, f16, f16
csrrs x15, fflags, x0
fmax.d f18, f18, f17
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x17
fclass.d x19, f20
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x20, x17
c.addi16sp sp, 16
li x16, 0 # SDModel boundary_value: integer boundary operand
and x14, x16, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 8
li x2, 2415919053
c.lwsp x14, 12(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f15, f19, f13
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sub x13, x13, x20
fence.i
remu x19, x13, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x13, fcsr, 14
fclass.s x13, f15
csrrs x19, fflags, x0
fle.s x18, f18, f17
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 5(x9)
csrrs x13, fflags, x0
fsqrt.d f15, f15, rtz
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x19, x20, 537
fminm.d f17, f16, f13
csrrs x15, fflags, x0
li x8, 2415919033
lh x17, 11(x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
divuw x19, x14, x20
csrrci x18, dscratch1, 19
fence.i
fnmadd.s f18, f18, f15, f14, rup
csrrs x19, fflags, x0
fltq.d x17, f17, f14
csrrs x16, fflags, x0
fmin.s f19, f20, f13
csrrs x16, fflags, x0
remw x17, x19, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 25
fence.i
fsgnj.d f13, f13, f15
csrrs x20, fflags, x0
li x12, 2415919059
sb x16, 2(x12)
remu x16, x15, x15
fmadd.s f18, f14, f19, f17, rmm
csrrs x16, fflags, x0
fence.i
fadd.s f17, f17, f17, rne
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.nop
fence.i
li x10, 2415919052
c.sw x14, 8(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x20, x13, 43
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rup
csrrs x20, fflags, x0
addi x18, x15, 1053
li x8, 2415919039
sw x13, 7(x8)
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x17, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -32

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
