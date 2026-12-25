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
li x13, 0x83b7d610eb10dc59
li x14, 0x5459accb87f2b07b
li x15, 0x4859856dbabf2478
li x16, 0xde6d1bf1cf915a0e
li x17, 0x42da54713eaa18fb
li x18, 0xa7fe840f0a771e80
li x19, 0xa23b9d6744f7ca7c
li x20, 0xe21175602ebb7161
li x8, 0x9051e23edff081e5
fmv.d.x f13, x8
li x8, 0xa5169af7d7f02e9
fmv.d.x f14, x8
li x8, 0xb3ec0bfb2fd6e215
fmv.d.x f15, x8
li x8, 0x1cd350f451f9f679
fmv.d.x f16, x8
li x8, 0x3410b9f26a20cde8
fmv.d.x f17, x8
li x8, 0xa09424b046f82a48
fmv.d.x f18, x8
li x8, 0xdc5e1df5360037d1
fmv.d.x f19, x8
li x8, 0xbf397dc2c1681cb8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x96c588cbc1bc360a
sd x10, 0(x9)
li x10, 0x910ee00e74774919
sd x10, 8(x9)
li x10, 0x4e8013c5417c25ec
sd x10, 16(x9)
li x10, 0x578e3d8d578b369a
sd x10, 24(x9)
li x10, 0xf7587d2fc2b09363
sd x10, 32(x9)
li x10, 0x82b634dfd01411aa
sd x10, 40(x9)
li x10, 0x2aebc7b4dd5eca40
sd x10, 48(x9)
li x10, 0x368b10011343096a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919067
amomax.w.rl x20, x15, (x8)
li x12, 2415919063
c.sd x13, 8(x12)
fcvt.s.d f17, f17, rmm
csrrs x15, fflags, x0
min x13, x15, x20
bexti x16, x17, 19
divu x18, x14, x15
sh3add.uw x19, x19, x13
fli.s f15, 0.4375
csrrs x16, fflags, x0
li x12, 2415919047
amominu.w.rl x19, x19, (x12)
fsub.s f19, f14, f18, rtz
csrrs x15, fflags, x0
c.addi16sp sp, 16
fmsub.d f16, f20, f19, f17, dyn
csrrs x13, fflags, x0
li x12, 2415919070
c.sd x14, 16(x12)
divu x17, x16, x19
fle.s x13, f16, f20
csrrs x14, fflags, x0
fcvt.s.w f17, x19, dyn
csrrs x16, fflags, x0
xori x14, x17, -306
fli.d f13, 65536.0
csrrs x17, fflags, x0
li x17, 6898621582988526851
csrrw x17, mtval, x17
c.mv x18, x13
fminm.s f19, f18, f13
csrrs x17, fflags, x0
fdiv.d f16, f18, f20, rmm
csrrs x16, fflags, x0
li x10, 2415919052
lw x14, 7(x10)
div x16, x15, x15
clzw x18, x17
li x9, 2415919038
c.lw x14, 16(x9)
fsgnjn.d f20, f17, f17
csrrs x20, fflags, x0
c.li x19, 10
mulw x17, x13, x16
li x10, 2415919061
c.ld x15, 0(x10)
c.add x15, x14
fleq.s x14, f19, f19
csrrs x17, fflags, x0
slliw x14, x16, 3
li x11, 2415919057
sd x16, 14(x11)
ctzw x14, x15
min x16, x16, x16
fmadd.d f19, f17, f15, f14, rne
csrrs x18, fflags, x0
fmadd.d f14, f15, f17, f13, rtz
csrrs x19, fflags, x0
li x11, 2415919041
amoadd.d.aqrl x14, x19, (x11)
sll x20, x16, x17
flt.d x20, f14, f17
csrrs x20, fflags, x0
fcvt.s.lu f18, x17, rmm
csrrs x19, fflags, x0
addiw x19, x18, 272
c.addi16sp sp, 16
fminm.d f16, f18, f14
csrrs x16, fflags, x0
li x11, 2415919050
amoor.d.rl x17, x19, (x11)
li x9, 2415919060
amominu.d x20, x19, (x9)
fli.s f14, 0.5
csrrs x15, fflags, x0
fcvt.s.lu f14, x15, dyn
csrrs x16, fflags, x0
c.addiw x15, -2
fmv.x.w x20, f16
csrrs x18, fflags, x0
fence.i
li x10, 2415919058
amomax.d.aq x16, x15, (x10)
c.lui x18, 0x1a
xori x14, x16, 1479
srli x18, x17, 20
fclass.s x20, f19
csrrs x15, fflags, x0
addi x18, x14, 1424
fsgnj.s f13, f17, f20
csrrs x14, fflags, x0
sllw x13, x14, x20
c.srli x15, 38
sh2add x20, x15, x15
srlw x18, x20, x14
fnmadd.s f16, f15, f13, f19, rdn
csrrs x18, fflags, x0
mul x19, x14, x14
fcvt.d.wu f20, x16
csrrs x15, fflags, x0
li x13, -9223372036854775788
csrrw x20, mcause, x13
c.ebreak
li x9, 2415919034
lwu x17, 7(x9)
fminm.d f18, f14, f14
csrrs x16, fflags, x0
fmadd.d f19, f14, f17, f17, dyn
csrrs x20, fflags, x0
fsub.d f16, f18, f17, rdn
csrrs x18, fflags, x0
fdiv.d f18, f14, f15, rmm
csrrs x14, fflags, x0
bclri x16, x17, 41
srl x19, x16, x18
c.lui x18, 0x18
rem x16, x16, x13
bclr x19, x17, x15
fnmadd.d f13, f16, f18, f15, rdn
csrrs x19, fflags, x0
li x11, 2415919059
amoor.d.aq x14, x16, (x11)
fcvt.w.d x15, f17, rup
csrrs x19, fflags, x0
fsub.d f16, f18, f20, rdn
csrrs x18, fflags, x0
li x9, 2415919043
c.ld x14, 0(x9)
fmul.s f18, f20, f16, rdn
csrrs x18, fflags, x0
li x11, 2415919051
sd x20, 5(x11)
addi x17, x18, -43
fli.s f16, 8.0
csrrs x17, fflags, x0
mul x19, x16, x15
ctzw x19, x20
li x8, 2415919037
c.sw x15, 16(x8)
sh1add.uw x15, x14, x17
fcvt.wu.s x15, f20, rdn
csrrs x14, fflags, x0
mulhsu x16, x15, x17
fminm.s f13, f14, f13
csrrs x20, fflags, x0
c.and x14, x13
li x11, 2415919044
lwu x18, 0(x11)
flt.d x16, f20, f15
csrrs x18, fflags, x0
fclass.d x20, f13
csrrs x13, fflags, x0
srliw x17, x14, 18
addw x14, x20, x19
feq.d x18, f18, f13
csrrs x19, fflags, x0
fsqrt.d f16, f16, rtz
csrrs x14, fflags, x0
li x8, 2415919071
lw x15, 11(x8)
slliw x15, x20, 1
bseti x19, x17, 36
fcvt.wu.d x14, f13, rdn
csrrs x16, fflags, x0
li x9, 2415919064
sd x17, 9(x9)
froundnx.d f17, f17, rdn
csrrs x16, fflags, x0
addw x13, x14, x14
fsgnjx.s f20, f18, f18
csrrs x16, fflags, x0
fsgnjx.s f15, f20, f19
csrrs x17, fflags, x0
div x15, x13, x13
slti x13, x14, 396
c.li x17, -15
feq.d x13, f19, f20
csrrs x18, fflags, x0
fence.i
li x12, 2415919036
amoand.w.aqrl x14, x17, (x12)
fmul.d f20, f20, f13, dyn
csrrs x13, fflags, x0
fle.d x17, f13, f14
csrrs x18, fflags, x0
fnmadd.d f14, f20, f16, f20, rtz
csrrs x17, fflags, x0
orc.b x19, x19
c.sub x14, x13
li x2, 2415919063
c.lwsp x14, 4(sp)
bclri x20, x13, 4
fcvt.d.w f19, x16
csrrs x16, fflags, x0
fmin.s f19, f20, f13
csrrs x19, fflags, x0
max x14, x18, x18
fminm.s f16, f19, f20
csrrs x19, fflags, x0
c.addiw x15, -28
li x12, 2415919048
amoxor.w x20, x19, (x12)
fleq.d x19, f16, f15
csrrs x20, fflags, x0
sh3add x13, x15, x16
li x12, 2415919038
c.sw x15, 16(x12)
fence.i
fltq.d x20, f16, f16
csrrs x20, fflags, x0
slli x16, x13, 27
srlw x17, x14, x16
li x11, 2415919052
fsd f15, 1(x11)
csrrs x17, fflags, x0
li x10, 2415919038
amomin.d.aqrl x14, x16, (x10)
bset x16, x15, x13
c.srli x15, 43
c.ebreak
fmsub.s f20, f16, f15, f16, rdn
csrrs x20, fflags, x0
fcvt.d.l f18, x16, rdn
csrrs x16, fflags, x0
c.li x17, 18
li x10, 2415919071
amoand.d.rl x20, x15, (x10)
c.mv x14, x18
lui x20, 352256
clz x19, x15
fcvt.l.d x13, f17, rtz
csrrs x14, fflags, x0
min x18, x15, x19
c.and x13, x13
fnmsub.s f19, f16, f17, f16, dyn
csrrs x13, fflags, x0
csrrwi x13, dcsr, 7
add.uw x20, x14, x18
bseti x14, x13, 2
addw x15, x18, x19
li x8, 2415919071
amominu.w.aq x17, x20, (x8)
li x11, 2415919063
amoor.w.aq x17, x16, (x11)
li x8, 2415919032
lh x17, 9(x8)
c.srli x13, 25
bexti x14, x14, 10
li x10, 2415919058
amomaxu.w.rl x19, x18, (x10)
addw x17, x20, x16
min x20, x16, x14
fence.i
fnmsub.s f16, f17, f20, f17, rne
csrrs x20, fflags, x0
c.subw x13, x13
li x8, 2415919071
lw x13, 13(x8)
fdiv.s f20, f14, f13, rmm
csrrs x13, fflags, x0
li x2, 2415919040
c.lwsp x19, 16(sp)
fltq.s x15, f18, f15
csrrs x14, fflags, x0
sltiu x13, x14, 1670
add.uw x16, x16, x18
fmaxm.s f18, f17, f14
csrrs x18, fflags, x0
li x11, 2415919040
lhu x15, 16(x11)
fence.i
fcvt.s.lu f16, x17, rdn
csrrs x13, fflags, x0
fmadd.d f15, f19, f14, f17, rmm
csrrs x15, fflags, x0
fnmadd.s f15, f16, f20, f15, rmm
csrrs x18, fflags, x0
c.and x13, x13
fmadd.d f17, f18, f14, f15, rne
csrrs x19, fflags, x0
fcvt.l.d x18, f18, dyn
csrrs x15, fflags, x0
li x9, 2415919052
sw x15, 9(x9)
clz x19, x18
fdiv.d f17, f15, f14, rdn
csrrs x14, fflags, x0
li x12, 2415919053
amoxor.w x19, x20, (x12)
fcvt.s.wu f17, x14, dyn
csrrs x15, fflags, x0
mulh x19, x13, x15
fcvt.d.l f15, x19, rne
csrrs x14, fflags, x0
sub x19, x19, x19
bclri x19, x16, 4
srl x13, x19, x14
fmv.x.d x18, f17
csrrs x14, fflags, x0
fence.tso
fsgnj.d f20, f13, f14
csrrs x20, fflags, x0
fli.d f18, 0.375
csrrs x13, fflags, x0
fclass.s x14, f18
csrrs x19, fflags, x0
sext.b x19, x13
srl x17, x15, x13
mulw x15, x18, x15
fsub.d f13, f16, f20, dyn
csrrs x19, fflags, x0
sh2add x14, x19, x19
fmin.s f13, f13, f16
csrrs x17, fflags, x0
sh2add.uw x16, x16, x20
fmsub.s f19, f17, f14, f18, dyn
csrrs x17, fflags, x0
mulhsu x16, x13, x15
fcvt.wu.d x20, f18, dyn
csrrs x13, fflags, x0
sub x20, x15, x13
feq.s x13, f13, f15
csrrs x16, fflags, x0
fmv.w.x f18, x15
csrrs x20, fflags, x0
li x11, 2415919058
lhu x16, 2(x11)
li x10, 2415919065
sd x13, 13(x10)
min x19, x14, x18
sh1add x13, x20, x20
fminm.s f14, f15, f18
csrrs x13, fflags, x0
fdiv.d f17, f16, f20, dyn
csrrs x18, fflags, x0
fround.d f15, f19, dyn
csrrs x15, fflags, x0
fcvt.l.s x20, f16, rup
csrrs x16, fflags, x0
sub x18, x14, x18
fclass.s x19, f19
csrrs x18, fflags, x0
fadd.d f20, f16, f13, dyn
csrrs x18, fflags, x0
fround.s f20, f17, rmm
csrrs x17, fflags, x0
orc.b x19, x18
fmsub.s f20, f13, f19, f17, rdn
csrrs x13, fflags, x0
c.srli x15, 43
lui x14, 380928
c.li x17, -20
fmul.d f15, f20, f19, rdn
csrrs x16, fflags, x0
li x8, 2415919067
amoswap.w.aq x20, x13, (x8)
fence.i
li x12, 2415919036
sh x20, 10(x12)
binv x15, x13, x14
mulw x18, x14, x14
mulw x13, x17, x18
add x18, x16, x17
c.ebreak
ctz x14, x14
sext.b x20, x16
c.addiw x20, -5
fmv.w.x f17, x14
csrrs x18, fflags, x0
fnmadd.d f16, f20, f14, f16, rup
csrrs x16, fflags, x0
add x18, x16, x17
ctz x17, x20
li x11, 2415919067
amomin.w x13, x15, (x11)
c.andi x14, -9
fsub.s f20, f20, f16, rne
csrrs x14, fflags, x0
fcvtmod.w.d x20, f16, rtz
csrrs x19, fflags, x0
li x10, 2415919038
c.sw x14, 8(x10)
fclass.d x16, f16
csrrs x16, fflags, x0
li x10, 2415919063
lbu x14, 16(x10)
fsub.d f16, f17, f17, rmm
csrrs x20, fflags, x0
add x16, x15, x15
froundnx.s f18, f14, dyn
csrrs x15, fflags, x0
fcvt.d.lu f20, x18, dyn
csrrs x16, fflags, x0
sub x13, x15, x18
fsgnj.d f16, f20, f13
csrrs x20, fflags, x0
li x2, 2415919045
c.sdsp x20, 8(sp)
li x9, 2415919063
amoswap.w.aq x20, x17, (x9)
c.addi x18, -19
sh1add x19, x13, x14
lui x20, 954368
li x12, 2415919040
lb x18, 13(x12)
li x9, 2415919060
sd x19, 5(x9)
c.li x15, -29
c.addw x15, x15
fnmadd.s f20, f13, f18, f15, rup
csrrs x14, fflags, x0
c.addi16sp sp, 16
fcvt.w.s x15, f18, dyn
csrrs x13, fflags, x0
li x2, 2415919037
c.ldsp x18, 0(sp)
li x12, 2415919046
ld x18, 4(x12)
fnmadd.d f20, f20, f17, f17, dyn
csrrs x20, fflags, x0
flt.s x18, f14, f15
csrrs x16, fflags, x0
fence.i
add.uw x20, x16, x14
li x8, 2415919064
fsd f15, 8(x8)
csrrs x15, fflags, x0
minu x13, x15, x19
fli.d f20, 0x1.0p-7
csrrs x19, fflags, x0
fleq.s x16, f15, f13
csrrs x13, fflags, x0
mul x14, x19, x17
srlw x13, x16, x16
li x2, 2415919059
c.lwsp x14, 0(sp)
fcvt.d.wu f19, x19
csrrs x18, fflags, x0
sltu x14, x14, x13
sh3add x17, x17, x13
fcvt.wu.s x16, f13, dyn
csrrs x17, fflags, x0
maxu x20, x19, x17
fli.s f14, 256.0
csrrs x18, fflags, x0
li x17, 7562997121254829765
csrrc x16, time, x17
bext x15, x20, x17
li x11, 2415919065
lh x16, 13(x11)
li x9, 2415919047
amomaxu.w.rl x18, x19, (x9)
feq.s x20, f15, f20
csrrs x13, fflags, x0
li x12, 2415919038
amoswap.w.rl x14, x19, (x12)
fcvt.wu.s x18, f13, dyn
csrrs x20, fflags, x0
c.addi16sp sp, 16
sext.b x14, x14
li x9, 2415919045
sd x13, 10(x9)
c.ebreak
fdiv.d f13, f16, f14, rmm
csrrs x15, fflags, x0
fclass.s x14, f17
csrrs x13, fflags, x0
li x10, 2415919072
fld f15, 16(x10)
csrrs x18, fflags, x0
minu x18, x19, x15
fence.i
fence.i
fcvt.wu.s x20, f17, rmm
csrrs x18, fflags, x0
ctz x20, x15
c.slli x14, 18
sext.b x14, x16
li x9, 2415919058
lw x13, 2(x9)
fence.i
fcvt.lu.d x13, f18, rup
csrrs x20, fflags, x0
fmax.d f13, f16, f15
csrrs x13, fflags, x0
srli x15, x18, 60
srl x14, x16, x19
fsgnj.d f17, f19, f13
csrrs x17, fflags, x0
li x8, 2415919058
lhu x20, 16(x8)
sh2add x20, x13, x16
maxu x13, x15, x14
fcvt.d.w f13, x18
csrrs x16, fflags, x0
fmsub.s f15, f17, f17, f16, dyn
csrrs x19, fflags, x0
li x10, 2415919039
fsw f15, 3(x10)
csrrs x17, fflags, x0
mulhsu x15, x16, x16
cpop x15, x18
sltiu x20, x20, -547
srli x16, x15, 53
fcvt.s.w f20, x17, rdn
csrrs x15, fflags, x0
addi x19, x18, -1198
remu x19, x19, x16
slliw x18, x13, 13
c.subw x14, x15
li x12, 2415919046
lw x18, 9(x12)
andi x14, x20, 550
xor x14, x13, x17
remw x13, x20, x19
li x8, 2415919060
amoor.w x16, x19, (x8)
fminm.s f16, f18, f16
csrrs x17, fflags, x0
li x10, 2415919057
amoxor.d.rl x17, x17, (x10)
li x9, 2415919058
flw f14, 0(x9)
csrrs x17, fflags, x0
binvi x18, x17, 36
flt.s x20, f17, f19
csrrs x14, fflags, x0
bclr x19, x19, x20
fcvt.lu.s x19, f16, rdn
csrrs x17, fflags, x0
srlw x16, x18, x15
fence.i
fnmsub.d f14, f18, f17, f17, dyn
csrrs x15, fflags, x0
li x11, 2415919061
amomin.w x16, x19, (x11)
ctz x19, x19
bext x13, x16, x16
fdiv.s f20, f18, f17, rtz
csrrs x20, fflags, x0
fcvt.s.wu f16, x13, rup
csrrs x14, fflags, x0
addiw x20, x18, 1828
fcvt.d.w f14, x19
csrrs x17, fflags, x0
fmax.d f17, f13, f19
csrrs x18, fflags, x0
fence.i
bseti x14, x19, 26
c.ebreak
fcvt.lu.d x16, f14, rne
csrrs x16, fflags, x0
fnmsub.d f20, f18, f15, f13, dyn
csrrs x13, fflags, x0
bset x13, x16, x13
c.srli x13, 33
subw x15, x13, x15
fcvt.lu.s x18, f16, rtz
csrrs x20, fflags, x0
subw x14, x16, x16
fcvt.l.d x14, f19, rdn
csrrs x15, fflags, x0
fmin.s f16, f14, f14
csrrs x20, fflags, x0
fence.i
fmv.d.x f20, x20
csrrs x14, fflags, x0
c.xor x14, x14
sh2add.uw x13, x14, x18
li x10, 2415919057
sw x17, 2(x10)
fdiv.s f20, f18, f18, rmm
csrrs x14, fflags, x0
li x11, 2415919051
lh x18, 5(x11)
li x8, 2415919052
amoadd.w.aqrl x16, x19, (x8)
li x11, 2415919039
c.sw x15, 16(x11)
fsgnjn.d f20, f13, f20
csrrs x19, fflags, x0
fnmsub.s f20, f16, f16, f19, dyn
csrrs x20, fflags, x0
clz x17, x18
sh3add x18, x17, x14
li x12, 2415919057
c.lw x14, 8(x12)
sltiu x20, x17, 584
fadd.d f14, f19, f17, dyn
csrrs x20, fflags, x0
sub x17, x19, x16
fence ir, io
bext x20, x19, x15
csrrci x15, instret, 22
c.srai x15, 44
fleq.d x19, f15, f17
csrrs x13, fflags, x0
li x8, 2415919034
c.sd x15, 8(x8)
li x8, 2415919061
lbu x20, 13(x8)
li x11, 2415919051
amomax.w.rl x18, x14, (x11)
mulhu x13, x16, x19
fnmsub.d f14, f15, f19, f13, rdn
csrrs x15, fflags, x0
li x2, 2415919051
c.swsp x15, 4(sp)
divuw x14, x14, x18
fence.i
li x12, 2415919053
c.sw x15, 0(x12)
add x18, x18, x15
c.addiw x19, 12
fsgnjn.s f14, f14, f20
csrrs x13, fflags, x0
li x8, 2415919065
amoswap.w.aq x19, x18, (x8)
fence.i
fadd.s f18, f20, f20, dyn
csrrs x16, fflags, x0
sh1add x20, x14, x19
fence iorw, iow
li x11, 2415919068
sh x14, 9(x11)
fcvt.lu.s x14, f18, rdn
csrrs x19, fflags, x0
add x15, x16, x16
fmax.d f17, f16, f14
csrrs x17, fflags, x0
fcvt.s.wu f19, x14, dyn
csrrs x17, fflags, x0
fmv.x.d x15, f20
csrrs x16, fflags, x0
fsgnj.d f16, f17, f17
csrrs x15, fflags, x0
li x10, 2415919039
amoor.d.rl x16, x13, (x10)
sh2add.uw x19, x20, x18
fmadd.s f15, f18, f14, f19, rup
csrrs x14, fflags, x0
li x11, 2415919066
c.ld x15, 8(x11)
zext.h x18, x17
li x11, 2415919058
lb x13, 15(x11)
li x10, 2415919045
amoor.d.aqrl x15, x16, (x10)
li x8, 2415919036
amoswap.w.aqrl x13, x14, (x8)
c.xor x14, x15
fmsub.d f18, f18, f15, f19, dyn
csrrs x13, fflags, x0
csrrci x15, fcsr, 29
fleq.d x20, f19, f18
csrrs x17, fflags, x0
feq.s x14, f20, f16
csrrs x16, fflags, x0
fence.tso
fle.s x19, f17, f14
csrrs x13, fflags, x0
li x19, 104
csrrs x19, fcsr, x19
fcvtmod.w.d x13, f19, rtz
csrrs x17, fflags, x0
divw x19, x13, x18
slli.uw x14, x16, 29
fsgnj.s f19, f15, f16
csrrs x17, fflags, x0
addi x14, x20, 1512
sh1add.uw x15, x14, x14
fsqrt.d f18, f17, rdn
csrrs x20, fflags, x0
clz x13, x14
and x15, x14, x19
fence.i
li x2, 2415919037
c.sdsp x19, 16(sp)
fleq.d x19, f18, f16
csrrs x20, fflags, x0
remw x13, x17, x16
sltu x14, x17, x18
fsgnjn.s f13, f19, f16
csrrs x18, fflags, x0
fmul.s f13, f18, f17, rtz
csrrs x16, fflags, x0
bclri x18, x20, 63
li x11, 2415919051
c.ld x13, 8(x11)
c.lui x20, 0x1e
c.addi x14, -31
fleq.d x15, f14, f16
csrrs x15, fflags, x0
ctzw x13, x18
fcvt.d.s f15, f16
csrrs x14, fflags, x0
li x9, 2415919051
amominu.d.aqrl x14, x19, (x9)
addw x18, x13, x17
fsgnj.s f20, f20, f16
csrrs x15, fflags, x0
li x10, 2415919059
amoswap.d.rl x20, x19, (x10)
flt.s x15, f16, f19
csrrs x16, fflags, x0
fcvt.d.wu f18, x15
csrrs x16, fflags, x0
fmul.d f20, f19, f14, rdn
csrrs x18, fflags, x0
maxu x20, x19, x15
li x8, 2415919044
amoswap.w.aqrl x17, x17, (x8)
sraiw x20, x13, 9
fcvt.s.wu f18, x18, rne
csrrs x20, fflags, x0
fcvt.lu.d x16, f13, rmm
csrrs x18, fflags, x0
sllw x15, x16, x14
fmadd.s f14, f15, f18, f18, dyn
csrrs x19, fflags, x0
li x10, 2415919071
amomax.d.rl x15, x17, (x10)
xor x17, x16, x17
fsqrt.d f18, f18, rne
csrrs x17, fflags, x0
fmax.d f18, f19, f13
csrrs x13, fflags, x0
divu x18, x15, x15
remw x14, x15, x17
c.lui x19, 0x1a
srli x17, x16, 0
xori x20, x17, -85
li x9, 2415919039
fld f16, 3(x9)
csrrs x17, fflags, x0
fcvt.l.d x16, f13, dyn
csrrs x13, fflags, x0
c.xor x15, x15
fadd.s f14, f18, f14, rdn
csrrs x17, fflags, x0
sub x13, x13, x19
fmsub.d f20, f20, f19, f17, rdn
csrrs x20, fflags, x0
fleq.s x17, f13, f16
csrrs x20, fflags, x0
mulhu x17, x19, x18
fmul.s f18, f19, f17, rdn
csrrs x20, fflags, x0
fcvt.lu.d x18, f13, rtz
csrrs x15, fflags, x0
bexti x13, x14, 6
fsgnj.s f20, f16, f16
csrrs x14, fflags, x0
li x8, 2415919035
c.lw x14, 8(x8)
fsgnjx.d f13, f19, f15
csrrs x17, fflags, x0
li x11, 2415919070
amoxor.w.aqrl x18, x13, (x11)
mulw x20, x18, x13
c.srli x14, 5
mulhsu x19, x15, x16
li x8, 2415919032
amoswap.d.aqrl x20, x20, (x8)
fsub.s f19, f15, f18, dyn
csrrs x18, fflags, x0
li x8, 2415919058
lwu x13, 8(x8)
li x16, 7495514086315740633
csrrc x17, dscratch0, x16
clz x16, x18
fsgnjx.s f14, f18, f19
csrrs x15, fflags, x0
li x9, 2415919065
fsw f20, 12(x9)
csrrs x18, fflags, x0
fleq.d x14, f13, f16
csrrs x20, fflags, x0
li x11, 2415919044
amoadd.d.aq x17, x14, (x11)
fcvt.l.s x13, f17, dyn
csrrs x19, fflags, x0
fcvt.w.d x14, f13, dyn
csrrs x18, fflags, x0
sll x15, x15, x19
fnmadd.d f16, f13, f15, f14, dyn
csrrs x18, fflags, x0
li x11, 2415919063
amomin.d x20, x15, (x11)
clzw x13, x18
and x19, x16, x19
li x19, 5650317520378366211
csrrc x17, dscratch1, x19
fence.i
bclri x15, x17, 15
li x8, 2415919067
amominu.w.rl x13, x16, (x8)
fcvt.wu.d x14, f16, dyn
csrrs x14, fflags, x0
li x9, 2415919039
c.sd x14, 16(x9)
li x8, 2415919034
amoadd.w.aq x15, x15, (x8)
li x8, 2415919063
amomin.w.rl x18, x14, (x8)
fclass.s x17, f18
csrrs x19, fflags, x0
fmadd.d f16, f15, f18, f13, rne
csrrs x13, fflags, x0
fnmadd.s f13, f13, f20, f17, dyn
csrrs x18, fflags, x0
li x11, 2415919057
amominu.d.aqrl x17, x18, (x11)
slliw x16, x14, 12
li x11, 2415919052
amoxor.d.rl x20, x20, (x11)
cpop x16, x15
li x12, 2415919032
amoor.d.rl x19, x19, (x12)
fdiv.d f19, f16, f15, rdn
csrrs x17, fflags, x0
mulhsu x20, x16, x14
fcvt.s.d f17, f15, rup
csrrs x20, fflags, x0
fmul.d f20, f15, f19, rmm
csrrs x15, fflags, x0
cpop x13, x16
li x12, 2415919035
sd x20, 11(x12)
srli x14, x17, 16
remuw x20, x18, x14
li x9, 2415919058
ld x18, 15(x9)
fmaxm.s f18, f18, f13
csrrs x17, fflags, x0
li x8, 2415919072
amoswap.w.rl x13, x13, (x8)
fli.d f13, 0x1.0p-4
csrrs x14, fflags, x0
c.addi16sp sp, 16
fadd.s f17, f18, f14, rup
csrrs x13, fflags, x0
clz x13, x14
bset x18, x13, x13
csrrsi x19, instret, 5
slti x15, x17, -915
c.and x14, x13
fsgnjx.s f19, f18, f16
csrrs x15, fflags, x0
bset x18, x15, x18
li x8, 2415919065
fsw f16, 9(x8)
csrrs x15, fflags, x0
fclass.d x14, f17
csrrs x20, fflags, x0
fcvt.s.d f17, f18, rdn
csrrs x13, fflags, x0
fnmsub.d f15, f14, f20, f18, rne
csrrs x20, fflags, x0
li x10, 2415919040
amoswap.w.rl x16, x20, (x10)
fence.i
fcvt.d.wu f18, x18
csrrs x17, fflags, x0
fsgnjx.s f17, f14, f14
csrrs x20, fflags, x0
c.mv x15, x13
li x10, 2415919045
c.ld x14, 0(x10)
cpopw x15, x17
c.addi x14, -4
srl x19, x14, x13
fmv.w.x f17, x17
csrrs x13, fflags, x0
froundnx.s f19, f16, dyn
csrrs x15, fflags, x0
max x17, x14, x15
sub x15, x14, x20
fadd.s f20, f17, f16, rne
csrrs x14, fflags, x0
fmax.d f18, f19, f15
csrrs x18, fflags, x0
slti x19, x14, 1296
sh2add.uw x17, x17, x20
fmv.x.w x17, f17
csrrs x17, fflags, x0
fmax.d f15, f17, f17
csrrs x16, fflags, x0
divuw x14, x16, x20
c.add x15, x16
li x8, 2415919047
amoor.w.aq x19, x19, (x8)
fmsub.s f19, f13, f19, f18, rtz
csrrs x19, fflags, x0
orc.b x19, x19
mulh x17, x18, x14
fence irw, iow
sraiw x20, x13, 6
li x8, 2415919051
lb x16, 9(x8)
fsqrt.d f14, f13, dyn
csrrs x15, fflags, x0
mul x17, x18, x20
c.ebreak
bclri x14, x19, 43
divuw x16, x14, x17
fle.s x13, f16, f18
csrrs x14, fflags, x0
mulw x19, x13, x17
slli.uw x13, x20, 38
li x11, 2415919052
amoswap.w.aqrl x20, x15, (x11)
li x19, 1090524612
csrrc x14, dcsr, x19
li x11, 2415919063
amoadd.d.aq x19, x14, (x11)
li x11, 2415919057
c.sd x14, 16(x11)
c.addi x20, 13
sub x16, x20, x13
li x2, 2415919047
c.swsp x16, 0(sp)
li x12, 2415919068
fld f19, 8(x12)
csrrs x16, fflags, x0
csrrci x20, mtval2, 5
csrrsi x16, time, 5
fcvtmod.w.d x16, f13, rtz
csrrs x14, fflags, x0
div x19, x18, x13
sh1add x16, x13, x18
fcvt.s.lu f18, x20, rne
csrrs x16, fflags, x0
fcvt.l.d x19, f15, rmm
csrrs x15, fflags, x0
fcvt.d.l f16, x18, rne
csrrs x13, fflags, x0
li x10, 2415919070
amoand.d.rl x17, x19, (x10)
fmax.s f15, f13, f17
csrrs x18, fflags, x0
li x9, 2415919044
amoxor.d.aq x17, x14, (x9)
c.sub x13, x13
li x2, 2415919063
c.swsp x18, 8(sp)
sllw x20, x19, x18
fnmadd.d f20, f16, f13, f20, rmm
csrrs x18, fflags, x0
fcvt.s.l f13, x17, rdn
csrrs x14, fflags, x0
bset x19, x17, x19
max x17, x14, x17
fence.i
fmax.s f13, f16, f16
csrrs x16, fflags, x0
slti x17, x14, 1361
divu x18, x13, x20
fsub.s f20, f15, f14, rtz
csrrs x14, fflags, x0
li x11, 2415919057
lhu x15, 11(x11)
add x14, x17, x15
slti x17, x16, 933
sll x13, x16, x18
ctzw x18, x16
fcvtmod.w.d x16, f20, rtz
csrrs x20, fflags, x0
sltu x13, x17, x14
max x16, x18, x15
fclass.s x13, f15
csrrs x19, fflags, x0
c.nop
sh1add x18, x16, x14
li x10, 2415919059
amomin.d.rl x18, x19, (x10)
sltu x15, x18, x19
sllw x16, x18, x17
srli x18, x20, 29
fmul.d f16, f16, f13, rne
csrrs x13, fflags, x0
fcvt.wu.s x20, f14, rup
csrrs x19, fflags, x0
slliw x13, x16, 1
fence.i
fmadd.d f15, f14, f13, f17, rne
csrrs x18, fflags, x0
sltu x15, x20, x15
li x11, 2415919068
amoand.d.aqrl x18, x19, (x11)
remw x16, x13, x16
slli x16, x13, 18
c.addi x17, 25
and x17, x15, x15
fnmsub.s f18, f19, f20, f13, rdn
csrrs x16, fflags, x0
li x8, 2415919047
amomin.w x19, x13, (x8)
fcvt.d.s f15, f19
csrrs x20, fflags, x0
remw x14, x20, x15
remuw x13, x13, x18
fsqrt.s f14, f14, rdn
csrrs x15, fflags, x0
sraw x16, x15, x18
sltiu x17, x15, 495
fle.s x18, f14, f20
csrrs x15, fflags, x0
c.andi x15, 29
sh2add x15, x15, x14
li x10, 2415919066
amoxor.w.aqrl x17, x15, (x10)
fclass.d x13, f15
csrrs x19, fflags, x0
srlw x16, x15, x15
c.mv x18, x14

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