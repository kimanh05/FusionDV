    .section .text
    .globl  _start

_start:
    la      t0, trap_handler
    csrw    mtvec, t0

    csrr    t0, mstatus
    li      t1, 0x00003000       # set FS field to Dirty (0b11) so FP regs usable
    or      t0, t0, t1
    csrw    mstatus, t0
    csrw    fcsr, x0             # clear floating-point status
    csrw    mscratch, x0         # clear mscratch

    # Open up PMP: a single NAPOT covers the full address space, allowing S-mode fetch/load/store
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1f             # R|W|X | A=NAPOT
    csrw    pmpcfg0, t0
    
    j       user_code

user_code:
li x13, 0x2082a44992901ba1
li x14, 0x26bd5306ecde2007
li x15, 0x39e1d134d7bb3508
li x16, 0xeffc8915e8f1b719
li x17, 0x48c8de6d0e4f7be7
li x18, 0x1cdae061330dbe8c
li x19, 0x3e9d55823f946088
li x20, 0x6cee378f53ff6ec5
li x8, 0x9947216aa228b171
fmv.d.x f13, x8
li x8, 0xabc84ec36a6048eb
fmv.d.x f14, x8
li x8, 0x3d241d77b6912f17
fmv.d.x f15, x8
li x8, 0xf7aea2dc577dee06
fmv.d.x f16, x8
li x8, 0x6ff72ec2f9297475
fmv.d.x f17, x8
li x8, 0xb256060e5c92c572
fmv.d.x f18, x8
li x8, 0xede118d858797c64
fmv.d.x f19, x8
li x8, 0xe711da97032e10d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbb1978aa77960ba2
sd x10, 0(x9)
li x10, 0x70158aec2ed124c2
sd x10, 8(x9)
li x10, 0xd83cb5916b977b48
sd x10, 16(x9)
li x10, 0xd7959b288acc5e79
sd x10, 24(x9)
li x10, 0xc9fef9a95a0450be
sd x10, 32(x9)
li x10, 0x407fb44e9fabf5f2
sd x10, 40(x9)
li x10, 0x1bbf5fe82bdad7f7
sd x10, 48(x9)
li x10, 0x17dad9df36a090af
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 5(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x19, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f15, f20, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x18, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x18, -1095
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x14, (x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x15, x14, 1439
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x16, x14, 50
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x15, x20, 63
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x19, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
c.li x17, 11
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x16, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x16, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 2(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x20, x14, 28
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x8)
fli.d f16, 0.4375
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x19, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x15, x17
c.lui x15, 0xffff9
li x10, 2415919051
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x20, (x10)
li x15, -6426198661999751292
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x15, dscratch1, x15
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 1(x8)
csrrs x18, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x19
fence iorw, io
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x15, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x20, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x16, rtz
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x14, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x15, (x8)
fence.i
li x10, 2415919049
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x17, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
slti x13, x16, 1465
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x15, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x20, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x17, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x18
fli.s f20, 8.0
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x19, x19, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x16, x14, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f14, f19, f15
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x20, x14, 8
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f13, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f18, f19, f19
csrrs x17, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 10(x11)
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
min x15, x14, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x20, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x20, x20
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 11(x11)
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 15(x8)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x8)
fli.d f18, 0x1.0p-16
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, 494
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x17, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
or x14, x14, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x17, x14, (x10)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x20, x17, (x12)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x11)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x19, x20
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f13, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 0(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f14, 2.0
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f18, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x15, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, dyn
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x15, x20, 22
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x15, x13, -1811
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x20, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x15, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
minu x13, x20, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, rmm
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 3
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x16
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 5(x11)
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 11(x10)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 6(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rne
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x16, x19, 161
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, dyn
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 0(x8)
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x18, (x11)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 2(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, -26
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 7
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x20, x18, (x11)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 5(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f15, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x18, x20, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x13, x13, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x18, 23
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, dyn
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x20, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
fmaxm.s f14, f15, f13
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x17, x14, 7
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 15(x8)
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
binv x15, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919044
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x13, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x18, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f16, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 4(x12)
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x16, x14, 14
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x17
fence.i
fleq.d x20, f13, f17
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x20, x14, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x14, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x14, x18, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x17, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x19, x17, 6
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x14, x16, (x10)
fmaxm.d f18, f16, f18
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 1253
c.li x17, -9
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 5(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x18
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 11(x12)
csrrs x14, fflags, x0
fli.d f13, 0.3125
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x14
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
clzw x19, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x15, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 28
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x15, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x13, x15
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 14(x12)
fsgnj.d f14, f13, f13
csrrs x16, fflags, x0
li x12, 2415919069
li x19, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x17, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 3
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f13, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x17, -1631
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x17, 356352
fltq.d x15, f14, f14
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x19, (x12)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, dyn
csrrs x20, fflags, x0
li x10, 2415919062
li x18, 0 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x15, (x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 39
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x14, x15, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x15, f16, f16
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x15, x20, (x9)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x19, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 9(x8)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 6(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x16
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 30
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f20, f13, f20
csrrs x16, fflags, x0
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f16, f13, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, 25
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 12(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x20, x20, (x8)
fleq.s x19, f18, f15
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x16
csrrci x15, instret, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -16
fli.s f20, 32768.0
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x13, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x15, x17, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 3(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x14, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x16, -833
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x16, x15, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x16, x14
fli.s f20, 2.0
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 47
fence.tso
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x16, x18, 28
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 13(x11)
fltq.s x16, f20, f19
csrrs x13, fflags, x0
fence.i
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x18, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x14, x19
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 5(x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x18, x16, (x11)
fence.i
li x10, 2415919043
li x14, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x13, (x10)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x19, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 55
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x20, x14, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x17, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x14, x18, (x10)
fleq.d x17, f13, f18
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x15, x16, 7
li x18, 0 # SDModel boundary_value: integer boundary operand
or x17, x18, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
min x14, x15, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x18, x16, x19
fminm.s f17, f16, f18
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, -295
fminm.s f14, f15, f18
csrrs x19, fflags, x0
fleq.d x20, f17, f14
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x15, x14, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, -69
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x17, x13
fltq.s x19, f18, f18
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x18, x18, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rne
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x16, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x18, x20, -884
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x14, x19, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x14, x18, 5
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x14
lui x19, 1011712
c.ebreak
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 4(x8)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 12(sp)
fleq.s x15, f18, f15
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, rtz
csrrs x14, fflags, x0
li x9, 2415919067
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x17, (x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x16, (x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x17, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 48
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x20, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
bclr x14, x14, x20
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 5(x11)
fltq.s x20, f18, f19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, dyn
csrrs x17, fflags, x0
fli.s f13, min
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 6
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 10(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x19
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 11(x11)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4336216447252373472 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f17, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x15, x19, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f17, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x19
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 0(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x20, x17, 18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x19, -432
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x14, (x12)
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x16, x14, (x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x16, x20, 1894
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 27
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 12(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 5(x11)
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, rtz
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x17, x13, (x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x18, x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 23
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f16, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 14(x11)
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x16, x14
fence.tso
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1840815812374536222 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, -76
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 7(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x18, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
bset x17, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 0(sp)
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x15, x18, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x16, x16, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 736625110 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3987098375 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
fnmsub.s f16, f16, f18, f18, rup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 30
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
orc.b x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x19
li x8, 2415919066
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x20, (x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -1666
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 5
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 6(x8)
fmaxm.d f13, f19, f16
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x15, x15, (x10)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 16(x8)
lui x13, 610304
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x16, x19, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x13
fli.d f18, 1.75
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f19, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f16, nan
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x14, f20, f18
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x16, x13, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 29
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x17, 57
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 9(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x14, x20, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x16, -136
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x15, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x14, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x13, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x20, x13, 43
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 10(x11)
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x14, x14
fsub.s f15, f17, f17, dyn
csrrs x19, fflags, x0
fleq.d x15, f19, f20
csrrs x20, fflags, x0
li x17, 1090627536
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, dcsr, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f16, f13, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, rmm
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x17, (x12)
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 15(x9)
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 0(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 40
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 26
lui x14, 344064
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x14, x18, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x20, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
sll x13, x13, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919052
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x13, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, 28
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x17, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x15, x16, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x10, 2415919062
li x16, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x17, (x10)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, -7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x19, 9
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x19, x14, x20
c.nop
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x19, x16, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x16, x14, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x19
li x9, 2415919061
li x16, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x16, (x9)
fli.d f18, min
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x16, x20, (x11)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 1(x9)
fmaxm.s f14, f17, f20
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x16, x18
fltq.d x17, f20, f20
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x16, x19, 203
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 1(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x15
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 16(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4236911719 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 849094398 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 4(x11)
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x18, x19, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x13, x19, 7
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, rdn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x13, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, -16
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 16(x12)
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 20
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x18, x18, 41
fltq.s x14, f16, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f16, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.d f16, 1.5
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x20, x19, 19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f13, f14, f20
csrrs x15, fflags, x0
fli.d f16, 0x1.0p-15
csrrs x20, fflags, x0
c.ebreak
li x17, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rmm
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x14
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x13
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 9(x11)
csrrs x15, fflags, x0
fmaxm.d f14, f13, f17
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2258850576221916399 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -7284991569711404384 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 3
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x18, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 5
li x9, 2415919032
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x17, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f13, f18, f18, f20, rup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x13, x19, -1472
fmax.d f14, f16, f16
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x13, x18
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
clzw x15, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 56
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, -22
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919042
li x15, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x18, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
ori x14, x16, 259
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f20, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1179098156 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x17, x14, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x13, x16
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 12(x9)
fmsub.s f15, f19, f17, f17, rtz
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x15, x14, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x17, x13, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, 1907
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x19, 18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x20, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x14, x16, (x11)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f17, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x20, -1607
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x16, x20, x20
fnmadd.s f17, f17, f17, f16, rne
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srai x15, x15, 27
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x20, x14, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x17, -1964
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x14, x15, 63
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f16, f13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x17, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 2(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x15, x19, -1131
fnmadd.s f18, f14, f15, f15, rtz
csrrs x18, fflags, x0
c.lui x19, 0xfffe2
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x14, x20
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 6(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0

exit:
    li      t0, 1                # report success
    la      t1, tohost
    sd      t0, 0(t1)
1:
    j       1b


.align 2
switch_to_s_mode:
    # Set up the page table: identity-map the 1GB region containing 0x80000000
    la      t0, pgtbl
    li      t1, (0x80000 << 10) | 0xCF # PPN=0x80000, full permissions
    sd      t1, 16(t0)

    # Write satp to enable paging (Sv39)
    li      t2, 8
    slli    t2, t2, 60
    srli    t1, t0, 12
    or      t2, t2, t1
    csrw    satp, t2
    sfence.vma

    # Set MPP to S-mode (1) and prepare for mret
    li      t0, ~(3 << 11)
    csrr    t1, mstatus
    and     t1, t1, t0
    li      t2, (1 << 11)
    or      t1, t1, t2
    csrw    mstatus, t1

    csrw    mepc, ra
    mret

.align 2
exit_s_mode:
    ecall                        # Trigger Environment Call (Cause 9)
    ret                          # Handler will adjust mepc to skip this


    .align  2
trap_handler:
    csrr    t0, mepc             # faulting PC
    csrr    t1, mcause           # trap cause
    csrr    t4, mtval

    # Extract the exception code
    slli    t5, t1, 1
    srli    t1, t5, 1

    # --- Added: handle requests to return to M-mode ---
    li      t3, 9                # Ecall from S-mode
    bne     t1, t3, check_page_fault
    # If it is an ecall, set MPP so mret returns to M-mode
    li      t2, 3 << 11
    csrs    mstatus, t2          # Set MPP to 3 (Machine)
    li      t2, 4                # Skip the ecall instruction
    j       update_mepc

check_page_fault:
    # --- Added: detect page faults (13 or 15) ---
    li      t3, 13
    beq     t1, t3, handle_as_normal_fault
    li      t3, 15
    beq     t1, t3, handle_as_normal_fault
    
    # If it's neither a page fault nor an ecall, fall back to the original logic
    j       original_logic

handle_as_normal_fault:
    # Page faults still need instruction-length decoding and skipping; reuse the original logic
    j       original_logic

original_logic:
    # Original logic: decode instruction length
    li      t2, 2                
    li      t3, 2                
    beq     t1, t3, illegal_len
    li      t3, 1                
    beq     t1, t3, instr_fault_len
    li      t3, 12               
    beq     t1, t3, instr_fault_len

    lhu     t4, 0(t0)
    j       decode_length

other_len:
    lhu     t4, 0(t0)
    j       decode_length

illegal_len:
    beqz    t4, other_len
    j       decode_length
    
instr_fault_len:
    li      t2, 4
    j       update_mepc

decode_length:
    andi    t4, t4, 3
    li      t3, 3
    bne     t4, t3, compressed_len
    li      t2, 4
    j       update_mepc

compressed_len:
    li      t2, 2

update_mepc:
    add     t0, t0, t2
    csrw    mepc, t0
    csrw    mcause, x0
    csrw    mtval, x0
    mret

    .section .data
    .balign 4096
pgtbl:
    .zero 4096

    .section .tohost,"aw",@progbits
    .align  6
    .globl  tohost
    .globl  fromhost
tohost:
    .dword  0
fromhost:
    .dword  0