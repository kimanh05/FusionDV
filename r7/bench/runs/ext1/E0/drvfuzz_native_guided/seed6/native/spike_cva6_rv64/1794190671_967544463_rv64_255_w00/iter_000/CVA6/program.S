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
li x13, 0xe97efd46e70a0d31
li x14, 0xb73701c175acf5b5
li x15, 0x5715fcd949104fab
li x16, 0x89ed4d365c44bb6c
li x17, 0x6be4e049be5d02cb
li x18, 0xf5085446d85c4d84
li x19, 0x7847017290558264
li x20, 0xff77aef5d4368902
li x8, 0x7deff15eec7f35bc
fmv.d.x f13, x8
li x8, 0x8de03feb4e357dcc
fmv.d.x f14, x8
li x8, 0x3a09ee233a0d2f31
fmv.d.x f15, x8
li x8, 0x2b4ec5fae82ad288
fmv.d.x f16, x8
li x8, 0x2af24c3f8070fa8d
fmv.d.x f17, x8
li x8, 0x63fa4d12a97aa579
fmv.d.x f18, x8
li x8, 0xcf8b6b20521004b8
fmv.d.x f19, x8
li x8, 0x2b1528211ace9541
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xba7fa9f7c6a3d1d0
sd x10, 0(x9)
li x10, 0x238b97c9861c16b8
sd x10, 8(x9)
li x10, 0x932ec64eee003ba2
sd x10, 16(x9)
li x10, 0x8dad82281817fb2e
sd x10, 24(x9)
li x10, 0x46a7ae80b1b75e42
sd x10, 32(x9)
li x10, 0x17cbc20d4787bcc5
sd x10, 40(x9)
li x10, 0xf78b5ffff2ca198a
sd x10, 48(x9)
li x10, 0xa1977ac5a4dee2e1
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
li x18, 0 # SDModel boundary_value: integer boundary operand
add x15, x18, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x14, x17
li x9, 2415919038
sb x18, 10(x9)
fsub.s f15, f16, f16, rdn
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x15, x16
remu x13, x16, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
xori x15, x15, -26
c.srli x15, 60
fsub.d f20, f19, f14, rup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919044
c.ldsp x19, 0(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x15
fcvtmod.w.d x16, f16, rtz
csrrs x13, fflags, x0
remu x18, x15, x16
remuw x16, x13, x16
fmin.d f16, f20, f15
csrrs x19, fflags, x0
or x20, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919070
lh x15, 6(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
mulw x19, x16, x18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x16
fence.i
fli.s f17, 8.0
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 14
fmv.x.d x14, f14
csrrs x17, fflags, x0
rem x18, x16, x13
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
andi x15, x19, 830
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x19
fcvt.w.d x17, f17, dyn
csrrs x14, fflags, x0
c.li x17, -21
fminm.d f19, f20, f13
csrrs x13, fflags, x0
csrrci x19, dscratch0, 16
subw x13, x13, x18
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 11(x11)
fltq.s x14, f18, f17
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.s f18, f16, f18
csrrs x17, fflags, x0
c.addiw x16, -31
c.srai x15, 1
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x15, fflags, x0
fmadd.s f20, f16, f17, f14, dyn
csrrs x20, fflags, x0
rem x14, x13, x17
c.ebreak
fence.i
c.and x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f18, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sub x20, x19, x15
li x10, 2415919055
lb x18, 10(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1918475913 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3537128969 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x19, x20, x14
li x20, -2696483948046701552
csrrc x19, dpc, x20
fclass.s x18, f14
csrrs x14, fflags, x0
fminm.s f13, f20, f14
csrrs x19, fflags, x0
li x9, 2415919070
c.ld x15, 8(x9)
fleq.s x14, f20, f15
csrrs x19, fflags, x0
fence.i
li x12, 2415919045
fld f13, 16(x12)
csrrs x20, fflags, x0
fcvt.wu.s x13, f20, dyn
csrrs x17, fflags, x0
li x2, 2415919036
c.swsp x20, 0(sp)
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fmaxm.s f19, f13, f16
csrrs x18, fflags, x0
c.addi x16, 31
fnmadd.d f15, f13, f20, f15, dyn
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 2
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x17, fflags, x0
c.addw x14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x18, x19
li x14, 3992435225348901716
csrrw x17, time, x14
li x9, 2415919060
flw f15, 0(x9)
csrrs x18, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 3(x9)
csrrs x14, fflags, x0
fsub.d f13, f13, f18, rup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand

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
