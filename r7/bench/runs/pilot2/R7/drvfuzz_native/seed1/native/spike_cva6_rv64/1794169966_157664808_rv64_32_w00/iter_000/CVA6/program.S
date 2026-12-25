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
li x13, 0x8aaf28ca9d0e7d45
li x14, 0x42478c0e1933c64f
li x15, 0xbcf5d48eff2194ac
li x16, 0xe3b27915a8fd221d
li x17, 0x387f6e47e26514d3
li x18, 0xd1cfcadd4507859d
li x19, 0xcf3c298f073aa1b1
li x20, 0x7a6e1699630abb00
li x8, 0x11aa519d3fe73f0b
fmv.d.x f13, x8
li x8, 0x5dc70e258d7c8a58
fmv.d.x f14, x8
li x8, 0xc90526923751cd58
fmv.d.x f15, x8
li x8, 0x2e40f89dc4eb19d7
fmv.d.x f16, x8
li x8, 0xb35e3e65adf61fd0
fmv.d.x f17, x8
li x8, 0xb5373b7aae21d4f1
fmv.d.x f18, x8
li x8, 0x61ce5d7d5dae39e4
fmv.d.x f19, x8
li x8, 0x2013fc32775edfd4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5cc8e7030e18741c
sd x10, 0(x9)
li x10, 0x2f2d08f8da855667
sd x10, 8(x9)
li x10, 0x202d0cbf5bb46849
sd x10, 16(x9)
li x10, 0xf0ea2ffda64aa5de
sd x10, 24(x9)
li x10, 0x7a64a227991851e
sd x10, 32(x9)
li x10, 0x11de66a702603583
sd x10, 40(x9)
li x10, 0x15723c379d5efad9
sd x10, 48(x9)
li x10, 0x816e12377283738b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x15
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x15, -19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x14, x18
divuw x16, x20, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x18
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 2(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 28
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2942666250443262620 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2131546634915391126 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x14, f15, f19
csrrs x20, fflags, x0
addw x18, x13, x16
srlw x15, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.s x16, f16, rdn
csrrs x14, fflags, x0
fcvt.d.w f19, x14
csrrs x16, fflags, x0
fsgnjx.d f19, f14, f19
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3138961173 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 407420006 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 26
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 16
fcvt.l.d x13, f15, rtz
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f14, f16, f16, f17, rdn
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
froundnx.d f15, f15, dyn
csrrs x16, fflags, x0
sub x19, x16, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x13, x14
fminm.d f18, f20, f20
csrrs x20, fflags, x0
andi x18, x15, 734
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f14, x17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sllw x15, x15, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, rtz
csrrs x16, fflags, x0
li x11, 2415919032
lbu x17, 6(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x20, x18, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919052
sw x15, 15(x10)
mul x18, x20, x16
fence.i
fcvt.d.wu f14, x15
csrrs x19, fflags, x0
c.lui x20, 0x9
li x13, 4055170810775043721
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch0, x13
fence.i
fence.i
li x14, 3424214070110865088
csrrs x20, dscratch1, x14
li x10, 2415919041
flw f14, 9(x10)
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
fmv.w.x f17, x15
csrrs x19, fflags, x0
slti x20, x17, 771
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 4(x10)
c.andi x13, -31
c.sub x14, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
and x16, x15, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 14
li x18, 18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x20, mcause, x18
fence.i
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f14, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x18, 1786
li x14, 107
csrrs x18, fcsr, x14
fltq.s x19, f19, f17
csrrs x19, fflags, x0
fclass.d x17, f17
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.subw x14, x13
fcvt.wu.d x14, f18, rne
csrrs x15, fflags, x0
divuw x15, x18, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x19, x16, x16
fmaxm.s f18, f18, f19
csrrs x14, fflags, x0
divu x14, x14, x19
fsgnjx.s f13, f15, f15
csrrs x18, fflags, x0
rem x14, x20, x17
fminm.d f15, f16, f19
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, dyn
csrrs x13, fflags, x0
mulhu x18, x16, x16
fence.i
fli.d f14, 0.625
csrrs x20, fflags, x0
fmaxm.d f16, f13, f14
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x16
csrrs x19, fflags, x0
fmv.d.x f13, x20
csrrs x17, fflags, x0
fnmadd.d f14, f18, f19, f18, rmm
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x14, x17
fmaxm.d f18, f16, f19
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
fround.s f20, f13, dyn
csrrs x16, fflags, x0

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
