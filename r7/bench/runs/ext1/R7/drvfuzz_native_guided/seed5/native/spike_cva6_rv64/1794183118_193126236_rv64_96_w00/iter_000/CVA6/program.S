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
li x13, 0xd4d1c6b475308519
li x14, 0x6bbcb7c1d32fd9de
li x15, 0xbd3945fa03ecfad
li x16, 0xae51827328c5b0a8
li x17, 0xb6760599acd9e67f
li x18, 0x688f5b4c87e5a997
li x19, 0xc3acd0bf251eeda1
li x20, 0xdf733013a543b2ed
li x8, 0xb92bb527c5a37787
fmv.d.x f13, x8
li x8, 0xf397df1fa25d4e08
fmv.d.x f14, x8
li x8, 0xeeece251a7f8c731
fmv.d.x f15, x8
li x8, 0x5568d104e5121126
fmv.d.x f16, x8
li x8, 0x4a0ff148c7c5b19d
fmv.d.x f17, x8
li x8, 0xe04fdeaa4dc14254
fmv.d.x f18, x8
li x8, 0x3e4bec1933aa7fe
fmv.d.x f19, x8
li x8, 0xcc22553c4364ce87
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5a76c6828a5dbde
sd x10, 0(x9)
li x10, 0x91a5a9ae36023b04
sd x10, 8(x9)
li x10, 0xb07793932e66d808
sd x10, 16(x9)
li x10, 0x758c68cd21fb3868
sd x10, 24(x9)
li x10, 0xf8bd72d99004dcf
sd x10, 32(x9)
li x10, 0x9db9493b5dcab9b2
sd x10, 40(x9)
li x10, 0x2e1420fd56020c63
sd x10, 48(x9)
li x10, 0xa27f4a71121e9f1b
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
fmv.w.x f13, x20
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x13
fence.i
fmsub.d f16, f20, f15, f15, dyn
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
fround.s f18, f20, rup
csrrs x18, fflags, x0
c.sub x13, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x16
csrrs x13, fflags, x0
froundnx.d f20, f15, rmm
csrrs x15, fflags, x0
fli.s f13, 256.0
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x14
fsgnj.d f19, f17, f20
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
fence.i
fence.i
divu x14, x14, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x20, fflags, x0
fcvt.s.l f15, x14, rne
csrrs x14, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 12(x8)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x12)
fence.i
fmul.s f17, f14, f14, dyn
csrrs x19, fflags, x0
fence.tso
sub x15, x16, x14
mulhu x17, x19, x15
fsub.d f20, f19, f13, rup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x14, x17, x17
li x11, 2415919044
c.sd x14, 0(x11)
fmadd.s f15, f13, f13, f19, rdn
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x20, x15
c.mv x15, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x18
li x2, 2415919042
c.swsp x19, 0(sp)
mulhu x17, x19, x17
fdiv.s f20, f20, f15, rne
csrrs x14, fflags, x0
fmin.s f20, f19, f19
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919051
lh x17, 11(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x15, dyn
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x15, fflags, x0
li x16, 1948744299589187873
csrrs x13, mtval2, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x9, 2415919033
fsd f17, 13(x9)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x16, x14, x14
fli.s f14, 0.25
csrrs x15, fflags, x0
fmv.w.x f20, x17
csrrs x18, fflags, x0
fcvt.d.l f18, x17, rmm
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 21
divu x15, x17, x13
li x2, 2415919066
c.sdsp x16, 8(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
and x13, x19, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
add x13, x20, x13
fle.s x17, f19, f17
csrrs x13, fflags, x0
fmaxm.d f17, f15, f15
csrrs x14, fflags, x0
xori x13, x16, 1880
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x16
li x2, 2415919046
c.lwsp x20, 12(sp)
add x15, x18, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rtz
csrrs x20, fflags, x0
fmaxm.s f20, f16, f15
csrrs x17, fflags, x0
mulhu x13, x17, x15
add x18, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 13(x9)
csrrci x17, fcsr, 14
csrrsi x16, mtval, 8
li x18, 0 # SDModel boundary_value: integer boundary operand
xor x16, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhsu x19, x18, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x17, x20, 674
fence.i
li x11, 2415919050
fsd f18, 16(x11)
csrrs x17, fflags, x0
froundnx.d f19, f19, dyn
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x17, fflags, x0
fcvt.lu.d x16, f16, rmm
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rdn
csrrs x19, fflags, x0
li x2, 2415919036
c.swsp x18, 0(sp)
fmv.x.d x20, f19
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
feq.s x17, f19, f16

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
