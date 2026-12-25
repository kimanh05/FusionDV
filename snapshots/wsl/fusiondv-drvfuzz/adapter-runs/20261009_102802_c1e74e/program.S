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
li x13, 0x42d3e1d123c20c40
li x14, 0xce6bdd8ac587996d
li x15, 0x1b0e260da4d52115
li x16, 0x555b1bfc0adc38ad
li x17, 0x7b00714c0643fd3c
li x18, 0x80d3f1ff7e3fe8dd
li x19, 0x87253da20c35e979
li x20, 0xd6e156a437c4d476
li x8, 0xd88f0f9d3f8ca890
fmv.d.x f13, x8
li x8, 0xb0b385fb209d7460
fmv.d.x f14, x8
li x8, 0x7e593af02269cdb7
fmv.d.x f15, x8
li x8, 0x7edea8bb2a0e2646
fmv.d.x f16, x8
li x8, 0x2082c1a74e4afffe
fmv.d.x f17, x8
li x8, 0xd5ea669c0b5b6c9f
fmv.d.x f18, x8
li x8, 0x6358e3d5f0c70159
fmv.d.x f19, x8
li x8, 0xd8f717a9b1bde837
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf7dd797758ca052d
sd x10, 0(x9)
li x10, 0xff3f65c0d070adf3
sd x10, 8(x9)
li x10, 0xe80417ff2e3ed1ce
sd x10, 16(x9)
li x10, 0xbef956d6ba633a85
sd x10, 24(x9)
li x10, 0x4fdd66b42ccecc24
sd x10, 32(x9)
li x10, 0x9b8a227815baa201
sd x10, 40(x9)
li x10, 0xd622592b20ef3cd3
sd x10, 48(x9)
li x10, 0xae29f5ebf1f2e720
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919066
amoadd.d.rl x15, x19, (x12)
xor x19, x13, x16
fcvt.s.lu f13, x15, rmm
csrrs x13, fflags, x0
feq.d x17, f15, f18
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
fleq.s x15, f14, f16
csrrs x16, fflags, x0
li x11, 2415919056
lb x18, 6(x11)
fli.d f17, 0.625
csrrs x17, fflags, x0
li x2, 2415919066
c.lwsp x14, 8(sp)
li x8, 2415919044
amoor.w.aq x16, x16, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x18, x15, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x15, 382
li x12, 2415919048
lwu x16, 1(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x13, x18, 1202
li x9, 2415919068
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x18, (x9)
fcvt.w.d x18, f13, dyn
csrrs x16, fflags, x0
sh1add.uw x20, x19, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x15
c.lui x14, 0xffffe
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
subw x19, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x14, f13, f18
csrrs x20, fflags, x0
fence.i
slli x15, x16, 44
li x11, 2415919067
lbu x18, 7(x11)
fcvt.s.l f20, x19, rtz
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x14, 51
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -25
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -14
fadd.s f14, f16, f14, dyn
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x18, x19, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x20, x14, x13
li x10, 2415919032
amominu.w.rl x13, x14, (x10)
fence i, iow
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f15, f14, f14, f14, rmm
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
cpopw x20, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x18, x14, x17
fcvtmod.w.d x17, f15, rtz
csrrs x16, fflags, x0
sra x16, x20, x20
fli.s f20, 1.25
csrrs x18, fflags, x0
remw x19, x14, x16
li x11, 2415919066
ld x19, 15(x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
binv x19, x18, x18
li x12, 2415919068
amoadd.w.aq x15, x15, (x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x16, (x8)
sll x15, x15, x15
mulhsu x15, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919046
amoadd.d.rl x15, x16, (x9)
fsqrt.d f13, f13, dyn
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x16, 55
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f18, f16, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 15(x9)
c.xor x14, x15
c.ebreak
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add x16, x18, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, -2
bset x18, x13, x15
fle.d x16, f18, f13
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 13(x8)
cpopw x14, x16
fmaxm.d f14, f19, f18
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x18, x17
mulh x16, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f19, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919049
lwu x13, 7(x11)
fminm.d f16, f19, f17
csrrs x19, fflags, x0
fround.s f13, f13, rup
csrrs x19, fflags, x0
fleq.d x19, f13, f13
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x16, 47
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x18, x13
fcvt.wu.d x15, f16, rtz
csrrs x15, fflags, x0
bseti x17, x16, 6
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x15
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x16, x19, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x18, f14, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srlw x13, x13, x13
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 2(x12)
fli.s f19, 32768.0
csrrs x16, fflags, x0
fmax.s f16, f18, f18
csrrs x19, fflags, x0
ctzw x19, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, 42
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x15, x20
sh2add x18, x13, x15
fmadd.d f13, f20, f16, f19, rmm
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x19, x14, 20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rne
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
li x18, 19
csrrc x20, fflags, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x14, rne
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x14, x20
sub x15, x15, x14
fsgnj.s f15, f18, f18
csrrs x18, fflags, x0
fsqrt.d f13, f16, dyn
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x20, x19
sraiw x16, x13, 16
c.sub x14, x14
fsub.s f17, f13, f17, rdn
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x16
fcvtmod.w.d x13, f16, rtz
csrrs x18, fflags, x0
li x8, 2415919048
lhu x19, 3(x8)
rem x13, x17, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x18, fflags, x0
fsgnj.s f17, f16, f19
csrrs x13, fflags, x0
lui x13, 962560
fle.s x19, f14, f16
csrrs x20, fflags, x0
sllw x14, x19, x16
fmv.x.d x20, f16
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.tso
mulhu x18, x18, x20
li x11, 2415919054
fsw f19, 3(x11)
csrrs x20, fflags, x0
li x8, 2415919067
amoadd.w.aqrl x13, x15, (x8)
c.or x14, x15
c.ebreak
li x8, 2415919062
fld f16, 3(x8)
csrrs x16, fflags, x0
fadd.s f18, f20, f13, dyn
csrrs x19, fflags, x0
fli.d f17, 0x1.0p-3
csrrs x17, fflags, x0
c.andi x15, 30
fsub.s f15, f19, f16, rmm
csrrs x15, fflags, x0
li x12, 2415919052
ld x17, 12(x12)
fcvt.d.wu f16, x19
csrrs x19, fflags, x0
li x12, 2415919049
amomax.d.aq x13, x18, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.mv x20, x13
li x11, 2415919062
c.ld x13, 0(x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, dyn
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
addw x15, x13, x15
fmul.d f19, f14, f14, rdn
csrrs x17, fflags, x0
li x9, 2415919051
lwu x15, 4(x9)
fli.s f16, inf
csrrs x18, fflags, x0
feq.s x15, f16, f13
csrrs x16, fflags, x0
fsgnjn.d f14, f14, f13
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f20, f16, f15
csrrs x13, fflags, x0
fsgnj.d f17, f14, f20
csrrs x18, fflags, x0
flt.s x19, f19, f18
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x17, (x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
fence.i
max x16, x13, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x20, -1068
sub x20, x16, x15
feq.s x19, f15, f14
csrrs x16, fflags, x0
feq.s x18, f17, f13
csrrs x18, fflags, x0
mul x14, x16, x18
feq.s x17, f18, f16
csrrs x20, fflags, x0
sext.b x16, x16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 0(x12)
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -536779131975162811 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3362580133385265955 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f18, f19, f14
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f20, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
add x17, x16, x18
li x11, 2415919048
amomax.d.rl x13, x19, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f16, f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
bclr x19, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2415919070
c.sw x15, 0(x8)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
fcvt.l.d x14, f16, rup
csrrs x16, fflags, x0
div x14, x14, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
cpopw x13, x17
fence.i
fcvt.d.wu f17, x19
csrrs x20, fflags, x0
fsgnj.d f20, f15, f20
csrrs x15, fflags, x0
li x8, 2415919064
lw x15, 7(x8)
fnmsub.d f14, f16, f15, f17, rne
csrrs x20, fflags, x0
fcvt.s.d f18, f19, rmm
csrrs x17, fflags, x0
minu x15, x17, x19
or x20, x16, x16
fltq.s x19, f20, f20
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x11)
or x19, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919052
c.lwsp x13, 8(sp)
c.subw x13, x15
li x9, 2415919054
amoxor.w.rl x14, x18, (x9)
addw x20, x16, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, -19
fsqrt.s f18, f18, rdn
csrrs x19, fflags, x0
fle.d x16, f18, f19
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x16, x18, x18
fcvt.d.l f17, x17, dyn
csrrs x18, fflags, x0
maxu x13, x19, x18
sext.h x16, x19
li x12, 2415919067
lwu x19, 1(x12)
c.lui x18, 0xf
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1116969299 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1801958449 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x20, 2
li x12, 2415919046
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x19, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 59
li x11, 2415919036
amoor.d.aqrl x18, x17, (x11)
slli.uw x14, x14, 12
fsgnjn.s f14, f20, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4078337449 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x17, (x11)
bext x14, x16, x19
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 34
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919041
lw x19, 7(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.d x15, f18, dyn
csrrs x16, fflags, x0
sh3add.uw x16, x15, x17
fmaxm.d f14, f19, f19
csrrs x13, fflags, x0
fnmsub.d f17, f13, f19, f15, rdn
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, dyn
csrrs x13, fflags, x0
andi x13, x18, 1900
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 11(x12)
orc.b x18, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x20, -1
cpop x17, x17
c.add x16, x20
fclass.d x15, f20
csrrs x15, fflags, x0
fcvt.lu.d x17, f18, rne
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x14
fmv.w.x f16, x14
csrrs x13, fflags, x0
li x10, 2415919060
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x18, (x10)
fdiv.d f19, f15, f16, dyn
csrrs x19, fflags, x0
li x2, 2415919043
c.swsp x15, 12(sp)
fcvt.wu.s x13, f20, dyn
csrrs x15, fflags, x0
fli.d f18, 16.0
csrrs x15, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 13(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x17, x19
binvi x17, x18, 3
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fli.d f17, 32768.0
csrrs x20, fflags, x0
binvi x18, x18, 5
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x14, x14
fminm.d f13, f19, f14
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 18
slt x17, x20, x20
c.ebreak
li x12, 2415919060
sh x19, 7(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x14, x20, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, -14
fcvt.d.lu f13, x16, dyn
csrrs x15, fflags, x0
fsqrt.d f19, f14, dyn
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bclr x17, x16, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
srl x20, x18, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x18, x20
li x12, 2415919039
amomin.w x20, x15, (x12)
slt x13, x18, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 3
li x9, 2415919054
amoxor.w.aqrl x17, x15, (x9)
fcvt.l.d x13, f18, rne
csrrs x20, fflags, x0
fmv.d.x f19, x13
csrrs x19, fflags, x0
fcvt.s.l f14, x16, dyn
csrrs x16, fflags, x0
fcvt.l.d x20, f15, dyn
csrrs x16, fflags, x0
li x12, 2415919054
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x16, (x12)
fmin.s f20, f14, f18
csrrs x20, fflags, x0
fmv.d.x f19, x13
csrrs x20, fflags, x0
fcvt.s.d f20, f15, rdn
csrrs x20, fflags, x0
slli x15, x13, 60
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x18
li x12, 2415919052
amoor.w.aq x13, x18, (x12)
li x12, 2415919042
amomax.d x19, x17, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -30
add.uw x19, x13, x15
ctzw x14, x20
li x11, 2415919065
amoand.d.aqrl x19, x13, (x11)
fltq.d x20, f13, f17
csrrs x14, fflags, x0
fleq.s x14, f18, f19
csrrs x19, fflags, x0
fnmadd.s f15, f14, f17, f14, rup
csrrs x15, fflags, x0
fnmsub.s f17, f15, f15, f15, rne
csrrs x18, fflags, x0
fminm.s f13, f16, f16
csrrs x13, fflags, x0
remuw x19, x18, x18
srai x19, x20, 60
sub x17, x15, x20
fltq.d x20, f13, f15
csrrs x16, fflags, x0
min x14, x13, x14
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919054
amoxor.w x16, x16, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
bseti x17, x14, 32
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rmm
csrrs x16, fflags, x0
fmadd.d f15, f18, f17, f19, dyn
csrrs x17, fflags, x0
fence.i
li x8, 2415919056
amoadd.d.aqrl x19, x18, (x8)
li x12, 2415919067
amoxor.w x16, x18, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x17, f17
csrrs x17, fflags, x0
csrrsi x20, frm, 7
fround.d f14, f13, dyn
csrrs x15, fflags, x0
slti x15, x19, 1751
fsub.s f13, f20, f15, dyn
csrrs x13, fflags, x0
li x9, 2415919060
lh x19, 3(x9)
maxu x20, x18, x20
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x17, x15
c.mv x19, x14
li x10, 2415919066
sw x16, 15(x10)
sh3add x20, x13, x18
c.mv x16, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f13, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
sext.h x20, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x15, x17, x18
csrrsi x15, frm, 20
and x19, x19, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x20, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 0(x8)
sh1add.uw x18, x18, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x18
sll x17, x14, x18
fminm.d f20, f20, f13
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, dyn
csrrs x14, fflags, x0
sltu x13, x19, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919059
amomax.d.rl x14, x14, (x8)
sh3add.uw x19, x15, x19
fnmadd.s f16, f15, f17, f20, rdn
csrrs x19, fflags, x0
li x8, 2415919039
amomax.w x15, x13, (x8)
li x11, 2415919043
amomaxu.d x16, x15, (x11)
ori x15, x15, 522
li x11, 2415919036
amoand.d.aqrl x20, x17, (x11)
remw x19, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f18, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x19, mtval, 4
fence.i
li x12, 2415919053
amomin.w.aq x19, x20, (x12)
li x18, -308832991273852088
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, mscratch, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
ctzw x19, x19
c.li x14, 18
slli x18, x18, 16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, -36
ctz x16, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x13, x14, 2
ori x17, x18, 555
li x13, 0 # SDModel boundary_value: integer boundary operand
min x19, x13, x18
c.and x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x14, 22
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x15
fmul.s f19, f17, f15, rne
csrrs x13, fflags, x0
divuw x19, x17, x14
fdiv.s f20, f16, f19, dyn
csrrs x15, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 11(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x13, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
max x13, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
csrrwi x18, cycle, 13
fdiv.s f14, f15, f15, rtz
csrrs x20, fflags, x0
fence.i
add x15, x20, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x13, x20, (x9)
bclr x13, x14, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
srai x19, x16, 28
fclass.s x14, f17
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 14(x11)
csrrs x15, fflags, x0
fli.s f13, 0x1.0p-4
csrrs x17, fflags, x0
sh2add.uw x14, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.d f19, f14, dyn
csrrs x13, fflags, x0
andi x13, x13, -959
bseti x16, x20, 14
binv x16, x18, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
csrrci x19, dscratch0, 30
srli x14, x17, 32
froundnx.s f18, f17, dyn
csrrs x18, fflags, x0
flt.s x17, f13, f18
csrrs x20, fflags, x0
fence.tso
li x2, 2415919061
c.ldsp x17, 8(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x17, x20, 51
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x13, 46
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -7976457109886553903 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1911230468865484103 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.d f18, f17, f18, f15, dyn
csrrs x20, fflags, x0
mulhu x18, x16, x19
fround.d f19, f17, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x13, -25
li x8, 2415919038
lwu x20, 8(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x16, x16, (x8)
fence.tso
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x20
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 15(x8)
csrrs x20, fflags, x0
c.lui x18, 0xffff0
li x10, 2415919035
lw x14, 4(x10)
fence.i
fli.s f18, inf
csrrs x20, fflags, x0
fmin.s f13, f14, f14
csrrs x19, fflags, x0
sext.h x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
bseti x17, x18, 54
fltq.d x16, f16, f19
csrrs x19, fflags, x0
fcvt.d.s f14, f20
csrrs x15, fflags, x0
c.li x20, 14
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 4(x12)
fence io, irw
fcvt.lu.s x14, f18, dyn
csrrs x16, fflags, x0
li x12, 2415919042
lw x14, 2(x12)
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, rmm
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x16, x17, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x18, 26
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x13, 8
fminm.s f13, f17, f15
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, rup
csrrs x18, fflags, x0
fcvt.s.lu f13, x16, rtz
csrrs x15, fflags, x0
fence iorw, ir
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x13, x15
fence.i
feq.s x13, f14, f14
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x15, f14, f17
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rne
csrrs x17, fflags, x0
fmv.d.x f17, x20
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
andi x14, x16, 1959
bext x20, x14, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x19
fleq.s x17, f19, f16
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f19, f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
xori x17, x15, 1646
li x9, 2415919052
amomaxu.w.aqrl x19, x18, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f20, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x18, x15, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x15, f16, rne
csrrs x19, fflags, x0
li x2, 2415919046
c.swsp x16, 8(sp)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 8(x10)
fcvt.d.lu f16, x20, rmm
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x14, x17, (x9)
remw x17, x17, x18
divuw x14, x18, x14
fmaxm.d f16, f15, f18
csrrs x20, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 10(x10)
fmin.d f14, f13, f14
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x15, x14, x19
srliw x15, x17, 24
fmsub.d f19, f17, f16, f15, rmm
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 48
c.ebreak
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x16, x20
fsub.d f20, f13, f18, rup
csrrs x19, fflags, x0
li x10, 2415919068
lwu x17, 10(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x19, 1415
fli.s f16, 0x1.0p-8
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
li x9, 2415919050
amoxor.w x15, x14, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
mul x18, x19, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f16, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x20, x15, (x10)
sh3add.uw x14, x20, x17
fminm.d f15, f15, f15
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x20, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bext x15, x16, x20
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 6(x11)
li x11, 2415919061
amomaxu.d x17, x17, (x11)
li x11, 2415919045
sb x14, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x16, x20, x16
li x10, 2415919057
amomaxu.w.aqrl x14, x15, (x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fsgnjx.d f16, f14, f17
csrrs x20, fflags, x0
bclr x13, x20, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 9(x12)
div x14, x15, x14
li x11, 2415919033
sh x15, 5(x11)
fsgnjn.d f17, f17, f19
csrrs x14, fflags, x0
sh3add x18, x18, x14
fcvt.w.d x20, f17, rmm
csrrs x18, fflags, x0
fminm.s f13, f17, f19
csrrs x20, fflags, x0
li x2, 2415919054
c.lwsp x16, 0(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x13, x17, 15
sra x17, x13, x19
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 15(x12)
li x10, 2415919069
lhu x13, 4(x10)
li x8, 2415919039
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x18, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x13, x16, (x9)
li x11, 2415919046
amoand.w x18, x13, (x11)
froundnx.d f13, f14, dyn
csrrs x19, fflags, x0
li x11, 2415919046
amoxor.d.rl x20, x14, (x11)
fence.i
lui x14, 651264
li x13, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x13
li x8, 2415919035
c.sd x14, 16(x8)
sub x16, x13, x17
li x9, 2415919065
lbu x20, 0(x9)
li x11, 2415919056
amomax.d x16, x16, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f17, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltiu x14, x18, 279
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x19
ori x18, x13, -138
c.srli x13, 19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x20, x18
fsgnj.d f19, f13, f14
csrrs x20, fflags, x0
fminm.d f15, f14, f18
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 11
divuw x13, x16, x18
srlw x20, x20, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x19, x15, x20
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x17, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x20, x14, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2294826582 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x16, x20, x20
c.addiw x18, 10
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f17, f16, f17
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
cpop x15, x15
fcvt.w.d x15, f19, dyn
csrrs x14, fflags, x0
li x8, 2415919053
amominu.d.aqrl x13, x20, (x8)
sll x16, x14, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x14, x19, x20
li x8, 2415919057
lh x17, 7(x8)
mulhu x15, x15, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x13
li x11, 2415919067
amoor.w.aqrl x16, x15, (x11)
fmadd.s f16, f20, f15, f16, rup
csrrs x14, fflags, x0
c.add x17, x18
fli.s f15, 0.875
csrrs x18, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x16, (x10)
c.nop
srai x19, x13, 59
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x15, x13, x17
fli.s f14, 256.0
csrrs x14, fflags, x0
cpopw x16, x19
mul x15, x19, x15
fround.d f14, f13, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919067
lb x14, 11(x12)
li x10, 2415919054
amominu.d.aq x20, x20, (x10)
fdiv.s f15, f19, f15, dyn
csrrs x19, fflags, x0
fence.i
c.li x20, 30
remw x19, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f13, f15, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.d f19, f17, f17
csrrs x20, fflags, x0
fmaxm.s f14, f19, f18
csrrs x18, fflags, x0
feq.d x13, f20, f17
csrrs x16, fflags, x0
fsgnjn.s f13, f20, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f14, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x15, f13, f13
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x13, x13, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x18, 130
li x11, 2415919066
amoor.d.aq x19, x17, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.d f13, f14, f15, rdn
csrrs x14, fflags, x0
min x15, x17, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x20, -857
fmsub.s f19, f19, f17, f15, dyn
csrrs x18, fflags, x0
fmin.s f19, f20, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
ctz x16, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x19, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x18, x15
fcvt.l.d x17, f13, dyn
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x16, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x14, fflags, x0
fcvt.s.lu f20, x15, rne
csrrs x19, fflags, x0
c.addw x15, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fsgnj.s f14, f13, f15
csrrs x13, fflags, x0
c.lui x19, 0xffff8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f13, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x15, x14, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, 10
li x2, 2415919041
c.sdsp x14, 16(sp)
fsgnjx.d f16, f13, f16
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x16, -969
sh2add x16, x13, x16
fdiv.s f20, f19, f19, dyn
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x20, x16
sraw x17, x18, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 38
c.slli x19, 53
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 1(x10)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x12)
remu x20, x17, x14
min x19, x14, x14
fence.i
add x17, x18, x14
sext.h x14, x15
fmax.d f20, f15, f14
csrrs x20, fflags, x0
mulhu x14, x15, x20
fmsub.s f18, f15, f14, f17, rdn
csrrs x17, fflags, x0
lui x14, 888832
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x13, x20, (x12)
fltq.s x14, f20, f19
csrrs x19, fflags, x0
fmv.x.d x19, f13
csrrs x19, fflags, x0
fli.d f14, 1.0
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, -110
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 3
csrrci x15, dscratch0, 23
c.lui x13, 0x1a
li x10, 2415919044
fld f19, 5(x10)
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x19, x15, (x11)
div x15, x20, x18
c.mv x15, x15
li x10, 2415919068
c.sw x14, 16(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x14
sh1add.uw x14, x16, x20
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x15
c.addw x15, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x13, -1387
fleq.d x17, f19, f20
csrrs x13, fflags, x0
csrrwi x20, dpc, 3
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x14, x18, (x11)
ori x18, x18, -1643
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x20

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