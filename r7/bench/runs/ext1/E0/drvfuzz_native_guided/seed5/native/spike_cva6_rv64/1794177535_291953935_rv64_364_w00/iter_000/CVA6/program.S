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
li x13, 0x59c70582a735b582
li x14, 0xf301b7a907f390d8
li x15, 0xb52a25b0f7c95f4
li x16, 0x79cd2068c5cb440a
li x17, 0xa8bd992478356bff
li x18, 0xc361798e92666041
li x19, 0x16b3b04271ec0c90
li x20, 0xc710e201f32e3c51
li x8, 0xb2cd4e74a8dc98ed
fmv.d.x f13, x8
li x8, 0xbdc5e34fc0321e66
fmv.d.x f14, x8
li x8, 0xe44bc9449c0acd11
fmv.d.x f15, x8
li x8, 0x4ef2c759f53cb30d
fmv.d.x f16, x8
li x8, 0x290d43c00123837c
fmv.d.x f17, x8
li x8, 0xd3cfe372dd51f16b
fmv.d.x f18, x8
li x8, 0x81ac7a9695e33e3a
fmv.d.x f19, x8
li x8, 0x972b033f9041080c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xba4edd7a54172082
sd x10, 0(x9)
li x10, 0xdbea342b879bd687
sd x10, 8(x9)
li x10, 0x37587ee35828755e
sd x10, 16(x9)
li x10, 0xd0872f4ced9795dc
sd x10, 24(x9)
li x10, 0x8d6100eb68b936f2
sd x10, 32(x9)
li x10, 0x1c59c5764caeb619
sd x10, 40(x9)
li x10, 0x8785d3c8c28a2e54
sd x10, 48(x9)
li x10, 0x54f760e05cc9a4b0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
fsgnjx.d f18, f16, f16
csrrs x15, fflags, x0
li x11, 2415919063
lhu x19, 6(x11)
li x10, 2415919067
c.sw x13, 4(x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f19, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
add x18, x15, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3693596067 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4120739102 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sraiw x15, x15, 8
c.addw x14, x13
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
andi x18, x17, -839
c.mv x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x18, x19, x13
li x8, 2415919058
flw f19, 16(x8)
csrrs x19, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 10(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919039
lb x17, 5(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x15, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x14
feq.d x13, f18, f13
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 12
fence.i
fence.i
fcvt.s.l f16, x16, rup
csrrs x13, fflags, x0
li x8, 2415919033
lwu x20, 3(x8)
li x10, 2415919035
sb x14, 13(x10)
fcvt.l.d x17, f17, dyn
csrrs x13, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, rup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f13, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
slt x16, x18, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x15, x13, -1905
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x16
fence.i
c.subw x15, x14
li x8, 2415919044
c.ld x13, 16(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x13
csrrs x16, fflags, x0
fmadd.d f13, f13, f17, f18, dyn
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, rne
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7352801057272398399 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2163028608362927796 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x18, x14, x17
fnmsub.d f15, f20, f18, f19, rdn
csrrs x18, fflags, x0
c.ebreak
fminm.s f18, f18, f14
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x19, x19, x13
srlw x15, x20, x14
srlw x19, x17, x16
li x16, 4
csrrw x20, fflags, x16
c.nop
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x20, 608
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3970189935018196006 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919047
fld f13, 12(x11)
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 8(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fcvt.d.lu f16, x20, rtz
csrrs x18, fflags, x0
mulw x17, x19, x14
fmaxm.s f20, f20, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919049
c.sd x13, 16(x12)
fence.i
fcvt.d.w f15, x18
csrrs x15, fflags, x0
or x19, x13, x19
fmul.d f20, f13, f19, rmm
csrrs x17, fflags, x0
c.andi x14, -11
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, rmm
csrrs x15, fflags, x0
div x15, x19, x20
fsgnjn.s f20, f15, f17
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x13, x17
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
fclass.d x13, f20
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x13, x20
mulh x17, x15, x14
li x18, -4311803116175986420
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, dpc, x18
ori x13, x15, -1338
and x18, x14, x15
fcvt.d.l f19, x16, dyn
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x18, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x19, x14
fli.s f13, 0.25
csrrs x14, fflags, x0
fmul.s f13, f19, f17, dyn
csrrs x16, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 0(x10)
csrrs x19, fflags, x0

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
