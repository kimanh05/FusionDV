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
li x13, 0x3c51b86711881a88
li x14, 0xb3d763cd60010f0e
li x15, 0x82794b53ac31e8cc
li x16, 0xfe1af8e2c4f59501
li x17, 0x52938c612d77b921
li x18, 0x112d0804b4bdd324
li x19, 0x862dfbfaa031f1c0
li x20, 0x9fbaf81e74652c8a
li x8, 0x46736ea097c65aff
fmv.d.x f13, x8
li x8, 0x620287feb9eb5615
fmv.d.x f14, x8
li x8, 0x7b48ba2227e332fc
fmv.d.x f15, x8
li x8, 0x18c9c5e3802d1cde
fmv.d.x f16, x8
li x8, 0xab036b9ac45033f3
fmv.d.x f17, x8
li x8, 0xbe3532fcd7a18979
fmv.d.x f18, x8
li x8, 0xc28695703a88eeed
fmv.d.x f19, x8
li x8, 0x7d92275d5e8bcf4a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9b6e897d21ecae79
sd x10, 0(x9)
li x10, 0x2bf21ce9c71c7fe7
sd x10, 8(x9)
li x10, 0x6422dea715a77737
sd x10, 16(x9)
li x10, 0x1f87389e15b85a0
sd x10, 24(x9)
li x10, 0xbdca3e0d3ec392cd
sd x10, 32(x9)
li x10, 0xeb1d34c6c760f791
sd x10, 40(x9)
li x10, 0xf2c42477052a7ddb
sd x10, 48(x9)
li x10, 0x308c2b75d529444e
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
fltq.d x15, f20, f19
csrrs x14, fflags, x0
divu x18, x14, x13
li x9, 2415919043
lb x18, 10(x9)
c.and x14, x13
fence.i
and x17, x19, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x14, x20
slliw x19, x15, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.d f19, f19, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, rup
csrrs x20, fflags, x0
fence.i
slt x14, x15, x14
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
li x9, 2415919048
c.lw x13, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f17, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x13, f18, f18
csrrs x15, fflags, x0
c.and x13, x15
li x13, 237384359731479660
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x13
fsgnj.s f17, f13, f16
csrrs x15, fflags, x0
c.slli x18, 19
fadd.s f17, f18, f19, rtz
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x16
csrrwi x18, dscratch0, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x20
fcvt.s.wu f18, x17, rne
csrrs x20, fflags, x0
sub x18, x13, x17
csrrwi x19, dscratch0, 25
li x20, 1141026008
csrrw x16, dcsr, x20
fcvt.s.l f18, x13, dyn
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x17, x19, x14
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x13, x20
fence.i
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 15(x11)
csrrs x20, fflags, x0
fli.d f13, 0.25
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f14, f19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f13, f20, f18
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.s f16, f20, f20, dyn
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 4
c.srai x15, 47
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
fence.i
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x17, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, 23
li x11, 2415919054
sd x17, 12(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.s x15, f16, dyn
csrrs x19, fflags, x0
flt.d x18, f14, f15
csrrs x13, fflags, x0
li x15, 28
csrrs x13, fflags, x15
rem x19, x17, x14
fmax.s f16, f16, f13
csrrs x17, fflags, x0
flt.d x17, f17, f14
csrrs x14, fflags, x0
fminm.s f15, f14, f16
csrrs x13, fflags, x0
csrrci x14, dpc, 4
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x18
fli.d f17, inf
csrrs x16, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 9(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rdn
csrrs x18, fflags, x0
c.lui x14, 0xffff4
fmax.s f20, f16, f19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.d.w f16, x15
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x14
mulh x19, x15, x13
fminm.d f17, f15, f19
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x16, x15, x13
addiw x14, x16, 1433
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x18
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x14
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup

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
