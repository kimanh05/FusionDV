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
li x13, 0x3e28c0232852e49f
li x14, 0xfaa8132525fbae87
li x15, 0x6174c322b8e83247
li x16, 0xa4efaeacb657e48a
li x17, 0xca670a764046c9df
li x18, 0x81608da9a3d651e3
li x19, 0x99ea12bd972b02bd
li x20, 0xe82b1afe940b7948
li x8, 0x7d476f36a5e50690
fmv.d.x f13, x8
li x8, 0x9edffa8ca0593c4
fmv.d.x f14, x8
li x8, 0xa381c25ced68c303
fmv.d.x f15, x8
li x8, 0x723d67fcf7c2d8b6
fmv.d.x f16, x8
li x8, 0xce2590ec0e660f29
fmv.d.x f17, x8
li x8, 0xc60bc7f98ab5b3e0
fmv.d.x f18, x8
li x8, 0x3b96aea3e87cad24
fmv.d.x f19, x8
li x8, 0xffef0cca39700d5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2998240ff7832e4e
sd x10, 0(x9)
li x10, 0xfdc8e4e341f3fcaf
sd x10, 8(x9)
li x10, 0xc5157be1c3e095ff
sd x10, 16(x9)
li x10, 0x643569bacee6dd65
sd x10, 24(x9)
li x10, 0xcd808b4947be3487
sd x10, 32(x9)
li x10, 0x4151d97ad0f1d2d1
sd x10, 40(x9)
li x10, 0x8e269b0200ead7c4
sd x10, 48(x9)
li x10, 0x4fcea34641c4cb12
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
fmul.s f17, f14, f17, dyn
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x14
fadd.s f15, f17, f16, rtz
csrrs x17, fflags, x0
fround.d f20, f13, rtz
csrrs x19, fflags, x0
fmsub.d f14, f15, f15, f18, rtz
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x18
sll x13, x17, x19
fmadd.s f14, f13, f15, f15, dyn
csrrs x17, fflags, x0
remu x18, x15, x19
fence.tso
fcvt.d.lu f20, x17, dyn
csrrs x19, fflags, x0
fence.i
srli x13, x16, 11
fence.i
fence.i
fence.i
c.ebreak
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x14, 35
fcvt.s.wu f15, x17, rne
csrrs x17, fflags, x0
mulh x18, x15, x19
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x16
csrrci x19, instret, 24
fminm.d f14, f14, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f13, f19, f15
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x13
fence.i
fltq.s x13, f13, f16
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, -22
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x20, x15, x14
li x2, 2415919064
c.sdsp x13, 0(sp)
fcvt.w.s x18, f15, rne
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
xori x15, x15, -338
fcvt.d.s f18, f19
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x14, -797
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x17
srai x15, x20, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f18, 0.5
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fmax.s f19, f13, f20
csrrs x13, fflags, x0
addi x15, x17, 1020
fmin.d f20, f15, f18
csrrs x20, fflags, x0
fclass.s x14, f17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919054
sw x20, 10(x9)
fence.i
c.xor x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srai x13, 15
li x2, 2415919051
c.lwsp x13, 8(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
add x15, x20, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x15, f20, f13
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 7380351543551585149
csrrs x16, dscratch0, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x14, x14
li x12, 2415919033
c.sw x14, 16(x12)
c.li x15, 11
fence.i
flt.s x18, f16, f15
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x15, x13
fmin.s f14, f19, f17
csrrs x19, fflags, x0
fsgnj.d f13, f20, f13
csrrs x17, fflags, x0
divw x16, x14, x15
c.or x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x18, fflags, 30
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -1176
csrrci x20, dcsr, 8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f17, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x18
flt.d x18, f18, f20
csrrs x17, fflags, x0
divuw x13, x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x19
fsub.s f16, f18, f19, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup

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
