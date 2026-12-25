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
li x13, 0x97cef6cde7f80111
li x14, 0xe143521053ad3d86
li x15, 0xe37e189e81e22f4f
li x16, 0xe23e02f804444407
li x17, 0x7c361b64aa06ba7
li x18, 0x711ee9ca6150494d
li x19, 0x3497744e0c412e40
li x20, 0x71f24e40c2fbc838
li x8, 0xbcc29b137e3f4c52
fmv.d.x f13, x8
li x8, 0x9c6d1c1ccbe999d3
fmv.d.x f14, x8
li x8, 0xea75f5ce28943b05
fmv.d.x f15, x8
li x8, 0xeec2cacc66eec396
fmv.d.x f16, x8
li x8, 0xafd0f19ee99618ff
fmv.d.x f17, x8
li x8, 0x900fcabe614b251
fmv.d.x f18, x8
li x8, 0xc7cd7da77f94cc19
fmv.d.x f19, x8
li x8, 0x4382af6122c61eff
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xabb4a1ab4c415864
sd x10, 0(x9)
li x10, 0x7a2cc3b9ab367509
sd x10, 8(x9)
li x10, 0x6d83f4b2fa7a954b
sd x10, 16(x9)
li x10, 0x6323604e0c8a7368
sd x10, 24(x9)
li x10, 0x1294bad58f525cfb
sd x10, 32(x9)
li x10, 0x479c967d02c9af11
sd x10, 40(x9)
li x10, 0x499515d66fda2755
sd x10, 48(x9)
li x10, 0xa4af37335286794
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
fence.i
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x18, x18
c.mv x16, x20
ori x19, x15, 122
feq.s x19, f20, f20
csrrs x20, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 10(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x19, x14
rem x14, x19, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x18, 24
fsgnj.s f15, f15, f13
csrrs x18, fflags, x0
mulw x18, x14, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x20, fflags, x0
fmaxm.s f16, f18, f18
csrrs x14, fflags, x0
fmaxm.s f20, f20, f13
csrrs x14, fflags, x0
c.lui x17, 0xfffee
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 9
fcvt.l.d x14, f13, dyn
csrrs x19, fflags, x0
fminm.s f19, f17, f17
csrrs x13, fflags, x0
fcvt.s.lu f18, x15, rne
csrrs x16, fflags, x0
li x2, 2415919033
c.ldsp x17, 0(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x16
c.mv x20, x14
c.srai x14, 36
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2439868138 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1401523324 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f18, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x16, dpc, 9
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x16, x15, x13
fmaxm.s f18, f19, f14
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.s x13, f17, f14
csrrs x16, fflags, x0
fltq.d x14, f17, f13
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 30
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 10(x12)
fmv.d.x f18, x17
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulh x20, x17, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x19
fence.i
fence.tso
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f14, f17, f17, f19, rup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence orw, i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f14, 4.0
csrrs x14, fflags, x0
c.nop
fence.i
fence.i
srai x13, x20, 9
and x16, x17, x16
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x12)
flt.d x19, f17, f13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f20, 0.625
csrrs x13, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, -29
fence w, i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x20
feq.d x15, f17, f20
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
add x15, x14, x13
li x16, 24
csrrs x13, fflags, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f17, f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.d x13, f15, rne
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 12
c.ebreak
c.li x17, 0
c.li x16, 26
fcvt.d.w f13, x16
csrrs x13, fflags, x0
fence.i
froundnx.s f16, f18, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x16, -2
addw x20, x13, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x17, x14
fsqrt.s f18, f17, rdn
csrrs x19, fflags, x0
remuw x16, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x14, x18, x15
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1953462894 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3764487382 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup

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
