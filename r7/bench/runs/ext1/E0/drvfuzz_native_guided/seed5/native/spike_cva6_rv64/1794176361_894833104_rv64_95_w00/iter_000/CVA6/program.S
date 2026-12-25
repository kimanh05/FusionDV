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
li x13, 0xffa01bad71694f68
li x14, 0xd520811779a135bf
li x15, 0x498a509491c48abe
li x16, 0xaa93dba4665f901a
li x17, 0x50bc1043b2027a9f
li x18, 0xa389f554ce8ccf3f
li x19, 0xbb400ea61157872
li x20, 0xba3480b93a673854
li x8, 0x22f508425bfd8de7
fmv.d.x f13, x8
li x8, 0x46b4eb384e360428
fmv.d.x f14, x8
li x8, 0x4b2519876fb9dadd
fmv.d.x f15, x8
li x8, 0x2ef17431d3b45652
fmv.d.x f16, x8
li x8, 0xc52bd0a9b4c2b98d
fmv.d.x f17, x8
li x8, 0x95c72e2e20724566
fmv.d.x f18, x8
li x8, 0xededbd6ee711b48
fmv.d.x f19, x8
li x8, 0xcaa96d8871841576
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7e8ade460d21a500
sd x10, 0(x9)
li x10, 0x5a3423442cd91113
sd x10, 8(x9)
li x10, 0xfe5ca91357034bcf
sd x10, 16(x9)
li x10, 0xc7695940ff719854
sd x10, 24(x9)
li x10, 0xf064b8e64cbe6260
sd x10, 32(x9)
li x10, 0x8ccb8f0278ad203a
sd x10, 40(x9)
li x10, 0x57ead9e285c0f16a
sd x10, 48(x9)
li x10, 0x1d7f054dff778e4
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
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x17, x15
c.addiw x15, -27
fcvt.s.d f14, f18, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f18, f19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x13, x17, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
li x11, 2415919045
lh x17, 8(x11)
srlw x16, x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.s f13, f18, f13
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x20, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3895562167 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.d x14, f19, rne
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x18, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x15, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x18, x20
li x9, 2415919049
fld f19, 15(x9)
csrrs x20, fflags, x0
fli.s f14, 65536.0
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x18
divuw x19, x15, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 0(x9)
slliw x13, x16, 8
c.nop
fence.i
sltu x17, x19, x20
fence.i
li x8, 2415919068
lwu x14, 5(x8)
li x10, 2415919038
ld x18, 9(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
lui x17, 786432
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x8)
fence.i
csrrsi x14, dpc, 3
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x15
fcvt.l.s x16, f15, rne
csrrs x19, fflags, x0
fcvt.d.lu f13, x16, rup
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f20, f16, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
divuw x20, x20, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, -1
fmin.d f16, f17, f13
csrrs x17, fflags, x0
fcvt.s.w f17, x19, rtz
csrrs x17, fflags, x0
li x13, 13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x19, fflags, x13
csrrwi x14, instret, 30
c.xor x13, x13
c.addw x13, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
fdiv.d f19, f13, f13, rdn
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x13
fsgnjx.s f13, f17, f13
csrrs x16, fflags, x0
rem x16, x14, x14
fmax.d f15, f19, f17
csrrs x16, fflags, x0
rem x16, x14, x19
fcvt.wu.d x14, f19, dyn
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x14, fflags, x0
li x2, 2415919042
c.ldsp x18, 16(sp)
fltq.s x19, f17, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.srai x14, 58
c.addi x16, -21
fmaxm.d f14, f17, f18
csrrs x17, fflags, x0
fltq.s x20, f13, f13
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x19, f13, f14
csrrs x18, fflags, x0
fcvt.d.l f20, x18, dyn
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x19
fround.s f14, f15, dyn
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x14
fence.i
fadd.s f15, f16, f13, dyn
csrrs x16, fflags, x0
fcvt.s.l f17, x17, rdn
csrrs x15, fflags, x0
fcvt.d.s f15, f20
csrrs x15, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x15
divw x19, x18, x15
fdiv.s f17, f13, f14, dyn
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
