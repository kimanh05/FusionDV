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
li x13, 0x4c4dae2921ab6771
li x14, 0x83f4c2d254c3124b
li x15, 0xe253d13bf26f14cf
li x16, 0xf4a0819a78f04482
li x17, 0xbed9bcc12f727175
li x18, 0xe2f50dbcdf76fcb1
li x19, 0x9974dfa149cf542b
li x20, 0x778c2318a695ea81
li x8, 0xcdeb3b59f5aaf81c
fmv.d.x f13, x8
li x8, 0x4f2372d1f7e9ab90
fmv.d.x f14, x8
li x8, 0x4980808f707e92e8
fmv.d.x f15, x8
li x8, 0x1bf4e3be6b6dbac
fmv.d.x f16, x8
li x8, 0xb582dabf1ed9d5ec
fmv.d.x f17, x8
li x8, 0xa11a33663dcc5cc4
fmv.d.x f18, x8
li x8, 0x6a76485148a0fd47
fmv.d.x f19, x8
li x8, 0xccbfb2540663ff32
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x41eb4f0d5972c31
sd x10, 0(x9)
li x10, 0x5d9c2d0c92dc202a
sd x10, 8(x9)
li x10, 0x1577868a0139068
sd x10, 16(x9)
li x10, 0x2016704c3f1074a0
sd x10, 24(x9)
li x10, 0x7ee024c6cda67b76
sd x10, 32(x9)
li x10, 0x52c5eff5308993f0
sd x10, 40(x9)
li x10, 0xf02028a63e164e75
sd x10, 48(x9)
li x10, 0xc56adcee658992e7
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
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, rtz
csrrs x17, fflags, x0
li x8, 2415919043
c.sd x15, 0(x8)
mulhu x17, x15, x20
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x10)
fsgnj.d f13, f19, f14
csrrs x19, fflags, x0
fence.i
li x19, 26
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x16, fflags, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
srliw x18, x13, 4
fmin.s f13, f16, f16
csrrs x20, fflags, x0
mulhu x18, x19, x14
fmadd.d f16, f15, f16, f15, rne
csrrs x13, fflags, x0
c.addi x13, -25
c.andi x14, -30
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f18, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x13, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919039
c.sd x15, 8(x12)
fle.d x16, f17, f13
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919033
c.swsp x13, 12(sp)
fcvt.s.wu f14, x15, rdn
csrrs x19, fflags, x0
li x11, 2415919060
sh x19, 2(x11)
fcvt.s.w f17, x17, rne
csrrs x14, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 6(x11)
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x17, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x15, x20, 1359
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
divuw x14, x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x13
li x13, -6975739206280073520
csrrs x16, mtval, x13
c.subw x15, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x19, x17, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1413653048641190890 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -2394881303860603918 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
srai x14, x13, 46
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
mulw x14, x20, x14
li x15, 5957369200102085354
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrw x14, instret, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2565732470 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3734912262 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919060
fld f13, 13(x11)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, dyn
csrrs x15, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
fence.i
divuw x13, x14, x19
fence.i
csrrsi x13, frm, 31
li x12, 2415919059
sh x17, 15(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x15, 0xfffe2
divw x14, x20, x15
fli.d f18, 0x1.0p-4
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x19, x13
fence.i
fcvt.lu.d x17, f20, rne
csrrs x18, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 4(x12)
fmadd.d f19, f16, f13, f13, dyn
csrrs x20, fflags, x0
fadd.s f13, f19, f19, rmm
csrrs x19, fflags, x0
fsgnjn.s f13, f14, f14
csrrs x13, fflags, x0
c.addw x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x20, x16, x15
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x13, x17
fnmsub.s f16, f13, f16, f15, rup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x14, -462
li x15, 4178125317480103918
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x17, mscratch, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 543749291 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1198469704 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.lu f17, x15, rtz
csrrs x15, fflags, x0
c.addw x14, x15
mulhsu x20, x13, x17
fsqrt.d f17, f15, dyn
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 6(x10)
fle.s x14, f13, f13
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x20
addw x17, x13, x14
li x2, 2415919040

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
