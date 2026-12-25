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
li x13, 0xf513055cb8a1e60c
li x14, 0x3eda3170790a4c38
li x15, 0xe4f0bc94e2727d3c
li x16, 0xbf1e3e9428637193
li x17, 0xe3d4535a65de8232
li x18, 0x2f10a7038c2c5082
li x19, 0x4405a406c81d14df
li x20, 0xd0d20c70a1f8fb87
li x8, 0xf8e567e7526514ba
fmv.d.x f13, x8
li x8, 0xc6239322acd9fc2e
fmv.d.x f14, x8
li x8, 0xd42bdbbbd4f9eb7f
fmv.d.x f15, x8
li x8, 0x666c21694f42bdff
fmv.d.x f16, x8
li x8, 0x23515086df3a3a01
fmv.d.x f17, x8
li x8, 0x7e8b86bc2024e203
fmv.d.x f18, x8
li x8, 0x8afcfd60d02b7abb
fmv.d.x f19, x8
li x8, 0x299a290c746b555e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x56b5c00dc51868eb
sd x10, 0(x9)
li x10, 0xa1512ab6dd6031b3
sd x10, 8(x9)
li x10, 0xebaf92d5cc4e2b0c
sd x10, 16(x9)
li x10, 0x2d055192e070bd3b
sd x10, 24(x9)
li x10, 0xb43a560e888ec0e1
sd x10, 32(x9)
li x10, 0x1a504b5558219c1e
sd x10, 40(x9)
li x10, 0x68ad5f36a5944a7d
sd x10, 48(x9)
li x10, 0xac87e9a53c61deaa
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.d f20, f13, f14
csrrs x15, fflags, x0
fdiv.d f16, f18, f17, rtz
csrrs x17, fflags, x0
fcvt.l.d x20, f17, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
c.mv x19, x14
divu x15, x15, x13
fmin.s f17, f18, f20
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, rtz
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, dyn
csrrs x19, fflags, x0
fmv.w.x f16, x20
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 58
c.addi x15, -18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x20, -21
c.nop
li x9, 2415919063
flw f20, 11(x9)
csrrs x13, fflags, x0
fence.i
c.addi x20, 17
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x15, x18
c.subw x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x13, x17
fence.i
fence.i
fmax.d f17, f18, f18
csrrs x16, fflags, x0
c.and x15, x13
sltu x19, x13, x20
fmin.s f18, f17, f16
csrrs x19, fflags, x0
li x16, -5813972385839551569
li x16, -1 # SDModel boundary_value: integer boundary operand
csrrw x14, dscratch0, x16
li x8, 2415919070
fsw f19, 8(x8)
csrrs x17, fflags, x0
csrrsi x17, cycle, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x19, x15, 13
c.addw x14, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.lu f14, x15, rup
csrrs x15, fflags, x0
c.xor x14, x15
or x13, x19, x14
li x16, -3408059373035181657
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, dscratch0, x16
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x20
c.addw x14, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x16, x20
fsgnjx.d f18, f19, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.d x18, f15, rtz
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x13, 57
fsgnjx.d f13, f16, f14
csrrs x14, fflags, x0
c.nop
li x9, 2415919068
lbu x18, 10(x9)
csrrwi x20, instret, 29
mulhsu x15, x13, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919065
sd x19, 6(x12)
fsub.s f16, f15, f17, dyn
csrrs x17, fflags, x0
srl x15, x18, x14
slli x20, x20, 24
fence.i
c.sub x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x19
li x13, -8273962118591734999
csrrw x17, dscratch1, x13
fmaxm.d f19, f16, f18
csrrs x16, fflags, x0
srlw x18, x13, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, rmm
csrrs x14, fflags, x0
fsgnj.s f14, f19, f19
csrrs x15, fflags, x0
mulw x13, x14, x14
fcvt.s.wu f16, x15, rtz
csrrs x13, fflags, x0
mulw x19, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 47
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence ow, ir
fence.i
fmsub.s f17, f20, f20, f16, dyn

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
