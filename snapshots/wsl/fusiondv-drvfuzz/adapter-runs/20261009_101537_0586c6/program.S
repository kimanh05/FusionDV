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
li x13, 0xf9432d16fa3db3b2
li x14, 0x3c4f029cf397944e
li x15, 0x72dd0ae7485137b9
li x16, 0xbf84912ba24188b1
li x17, 0xe4b613820ddd4abc
li x18, 0x486ce62adae34fb7
li x19, 0xad184e1122248302
li x20, 0x51cab37c6deac8d0
li x8, 0xf58824cf4780b29d
fmv.d.x f13, x8
li x8, 0xac105c3891a8e28a
fmv.d.x f14, x8
li x8, 0xeec170206de8be81
fmv.d.x f15, x8
li x8, 0x5a014d48cc350b7
fmv.d.x f16, x8
li x8, 0xc28cbec600800bce
fmv.d.x f17, x8
li x8, 0x928b9302eb9d731b
fmv.d.x f18, x8
li x8, 0xc6ef3e33326a4bff
fmv.d.x f19, x8
li x8, 0xe7d29b1c66b15ed3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb56e2bb4485d5d69
sd x10, 0(x9)
li x10, 0x7f9feb9609667ddd
sd x10, 8(x9)
li x10, 0x9ff28f0c8898f4f1
sd x10, 16(x9)
li x10, 0xb2232a1cfd4cd2b8
sd x10, 24(x9)
li x10, 0xc13949e72ca20662
sd x10, 32(x9)
li x10, 0x37db5e05fd047005
sd x10, 40(x9)
li x10, 0xfd534e5cb144e5fd
sd x10, 48(x9)
li x10, 0xd7491c628c373d3f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmin.d f19, f13, f16
csrrs x17, fflags, x0
ctz x17, x20
sra x13, x17, x17
fminm.s f20, f15, f15
csrrs x13, fflags, x0
li x8, 2415919066
amomax.w.rl x19, x14, (x8)
c.addi16sp sp, 16
li x12, 2415919044
amomin.w x19, x16, (x12)
orc.b x15, x20
zext.h x19, x17
bseti x13, x14, 9
li x11, 2415919045
sd x19, 6(x11)
fcvt.lu.d x14, f20, dyn
csrrs x20, fflags, x0
fence irw, w
li x10, 2415919068
sw x20, 8(x10)
sh3add.uw x16, x13, x16
srliw x16, x15, 20
li x9, 2415919070
amoand.w.aqrl x18, x14, (x9)
c.addw x14, x15
li x8, 2415919051
amoxor.w x18, x20, (x8)
fli.d f16, 65536.0
csrrs x16, fflags, x0
fclass.d x18, f14
csrrs x18, fflags, x0
li x12, 2415919059
c.sd x13, 16(x12)
fcvt.lu.s x14, f20, rne
csrrs x18, fflags, x0
ctz x18, x18
fcvt.d.l f20, x18, dyn
csrrs x18, fflags, x0
li x11, 2415919036
amomax.w.aqrl x14, x14, (x11)
add x16, x15, x19
fnmsub.d f13, f17, f15, f16, rdn
csrrs x13, fflags, x0
c.sub x14, x14
fmadd.d f19, f17, f13, f19, rtz
csrrs x16, fflags, x0
fcvt.d.s f20, f17
csrrs x15, fflags, x0
binv x14, x17, x20
fdiv.d f13, f20, f20, rdn
csrrs x15, fflags, x0
fence.tso
fli.d f19, 16.0
csrrs x20, fflags, x0
fmul.s f13, f19, f17, rmm
csrrs x14, fflags, x0
fround.s f15, f15, dyn
csrrs x14, fflags, x0
fcvt.w.d x19, f16, dyn
csrrs x15, fflags, x0
c.addi16sp sp, 16
slti x18, x17, 1607
sraw x15, x13, x16
slliw x18, x16, 29
fdiv.d f18, f17, f19, dyn
csrrs x17, fflags, x0
fence.tso
srliw x17, x20, 26
mulhu x14, x20, x15
li x18, 25
csrrw x15, fflags, x18
li x2, 2415919032
c.lwsp x14, 12(sp)
c.or x14, x14
fmaxm.d f16, f14, f13
csrrs x17, fflags, x0
li x8, 2415919039
amomin.d.aqrl x20, x15, (x8)
li x10, 2415919037
amoor.d.aq x16, x14, (x10)
fsqrt.s f16, f17, rtz
csrrs x19, fflags, x0
li x9, 2415919049
fld f20, 7(x9)
csrrs x14, fflags, x0
slli x19, x15, 46
c.addi16sp sp, 16
li x10, 2415919040
amoxor.d.aqrl x14, x16, (x10)
fence.tso
c.addi x17, 15
li x12, 2415919053
ld x13, 9(x12)
li x11, 2415919069
lhu x17, 14(x11)
c.addi x19, 26
li x9, 2415919059
fsw f17, 7(x9)
csrrs x18, fflags, x0
fence.tso
mulhu x15, x20, x18
fcvt.lu.d x15, f18, dyn
csrrs x17, fflags, x0
sh2add.uw x20, x15, x14
li x11, 2415919036
flw f13, 8(x11)
csrrs x19, fflags, x0
li x10, 2415919066
lhu x18, 7(x10)
li x2, 2415919060
c.ldsp x15, 8(sp)
c.sub x15, x15
fcvt.s.wu f20, x20, rdn
csrrs x19, fflags, x0
feq.d x17, f14, f16
csrrs x15, fflags, x0
sh3add.uw x18, x16, x18
fmv.x.d x17, f19
csrrs x18, fflags, x0
li x2, 2415919045
c.sdsp x19, 0(sp)
fltq.d x14, f13, f14
csrrs x19, fflags, x0
c.sub x15, x15
li x9, 2415919035
amomax.w.aq x14, x17, (x9)
ctzw x14, x16
sra x19, x17, x14
fmaxm.s f20, f20, f15
csrrs x14, fflags, x0
sraw x16, x20, x15
fcvt.lu.d x14, f16, rup
csrrs x18, fflags, x0
fnmsub.s f17, f13, f19, f13, rtz
csrrs x19, fflags, x0
mulw x14, x20, x17
sh1add.uw x17, x13, x18
fence.i
c.add x15, x20
froundnx.s f18, f19, rne
csrrs x19, fflags, x0
fcvtmod.w.d x17, f20, rtz
csrrs x15, fflags, x0
fcvt.wu.d x18, f15, dyn
csrrs x17, fflags, x0
or x16, x18, x19
c.addi x16, -6
slti x16, x17, 1400
csrrsi x20, mcause, 26
li x10, 2415919034
lb x16, 8(x10)
li x8, 2415919035
amomaxu.d x17, x17, (x8)
fsgnjn.s f20, f16, f19
csrrs x20, fflags, x0
c.lui x19, 0x13
fcvtmod.w.d x18, f18, rtz
csrrs x19, fflags, x0
fnmsub.s f13, f20, f16, f20, rup
csrrs x16, fflags, x0
fcvt.d.lu f20, x18, dyn
csrrs x19, fflags, x0
fcvt.s.wu f15, x16, dyn
csrrs x13, fflags, x0
fdiv.d f18, f16, f20, rtz
csrrs x18, fflags, x0
addw x17, x14, x14
li x11, 2415919054
c.sw x15, 12(x11)
li x11, 2415919060
amomax.d x16, x14, (x11)
cpopw x15, x13
cpop x16, x14
li x10, 2415919063
amomaxu.d.rl x15, x16, (x10)
flt.d x18, f15, f18
csrrs x19, fflags, x0
froundnx.d f15, f18, rtz
csrrs x20, fflags, x0
c.or x13, x15
sh2add.uw x20, x18, x16
sh1add.uw x16, x13, x14
divuw x19, x19, x19
li x2, 2415919066
c.sdsp x17, 8(sp)
fmadd.s f16, f18, f16, f13, rmm
csrrs x13, fflags, x0
fsub.d f15, f18, f20, rmm
csrrs x17, fflags, x0
fle.s x15, f14, f18
csrrs x19, fflags, x0
fnmadd.s f13, f20, f16, f14, dyn
csrrs x14, fflags, x0
mulh x19, x16, x20
fmul.s f13, f13, f13, dyn
csrrs x14, fflags, x0
fmax.d f17, f18, f14
csrrs x18, fflags, x0
add x15, x18, x20
ctzw x19, x18
binv x16, x14, x20
li x9, 2415919053
fsw f20, 13(x9)
csrrs x20, fflags, x0
c.addi x17, 5
divu x14, x13, x13
sh2add.uw x18, x16, x20
fmax.s f20, f14, f17
csrrs x15, fflags, x0
fsub.s f19, f19, f17, rdn
csrrs x18, fflags, x0
li x2, 2415919062
c.sdsp x20, 8(sp)
sll x20, x15, x19
li x8, 2415919068
amomin.w.aqrl x18, x17, (x8)
add x18, x15, x13
remw x20, x18, x18
li x12, 2415919047
c.sd x14, 8(x12)
li x9, 2415919038
sh x19, 5(x9)
li x8, 2415919038
c.sw x14, 12(x8)
li x2, 2415919055
c.lwsp x17, 12(sp)
srliw x16, x19, 6
fcvt.d.wu f17, x19
csrrs x19, fflags, x0
li x9, 2415919062
sd x16, 7(x9)
remw x13, x19, x18
li x8, 2415919051
c.sw x15, 0(x8)
c.or x13, x14
ctzw x13, x18
flt.d x17, f16, f15
csrrs x17, fflags, x0
mulw x19, x19, x20
li x8, 2415919039
amoswap.w x19, x17, (x8)
fnmadd.s f15, f18, f15, f16, dyn
csrrs x16, fflags, x0
li x2, 2415919066
c.lwsp x14, 12(sp)
c.sub x14, x15
fcvt.lu.s x17, f19, rne
csrrs x18, fflags, x0
fnmsub.d f17, f19, f15, f15, rmm
csrrs x14, fflags, x0
csrrsi x16, fcsr, 10
zext.h x15, x14
fmv.x.d x19, f15
csrrs x13, fflags, x0
fcvt.d.w f14, x15
csrrs x18, fflags, x0
sltiu x14, x13, 2009
fnmsub.d f20, f14, f16, f18, dyn
csrrs x18, fflags, x0
li x8, 2415919062
amomax.w.aqrl x17, x19, (x8)
fli.d f14, 0x1.0p-16
csrrs x19, fflags, x0
li x11, 2415919064
fld f16, 15(x11)
csrrs x17, fflags, x0
srl x13, x16, x20
sltu x15, x13, x16
fence.i
li x9, 2415919072
amomax.w.aq x14, x20, (x9)
fsqrt.d f15, f18, dyn
csrrs x18, fflags, x0
fleq.d x13, f19, f18
csrrs x18, fflags, x0
c.or x15, x15
sltu x19, x13, x15
cpop x17, x19
fcvt.s.wu f18, x13, dyn
csrrs x14, fflags, x0
li x10, 2415919060
amominu.d.rl x20, x17, (x10)
fnmsub.s f16, f20, f19, f14, rup
csrrs x14, fflags, x0
fminm.s f14, f14, f14
csrrs x17, fflags, x0
slt x14, x17, x16
li x12, 2415919034
c.sd x14, 8(x12)
fround.d f17, f14, rmm
csrrs x16, fflags, x0
li x8, 2415919058
lwu x18, 3(x8)
fsgnjx.s f20, f17, f14
csrrs x17, fflags, x0
add.uw x17, x13, x17
li x9, 2415919040
amoswap.d.rl x14, x14, (x9)
sllw x18, x18, x17
fcvt.d.lu f18, x13, rtz
csrrs x19, fflags, x0
li x11, 2415919052
amoand.d.aq x15, x18, (x11)
li x8, 2415919035
amoand.w.aqrl x19, x16, (x8)
li x12, 2415919032
ld x17, 0(x12)
divu x17, x17, x13
fsqrt.d f16, f19, rne
csrrs x18, fflags, x0
li x11, 2415919071
amomin.w.rl x18, x13, (x11)
csrrwi x19, mcause, 16
fsgnjx.s f20, f16, f13
csrrs x15, fflags, x0
li x8, 2415919060
amoxor.d.rl x13, x17, (x8)
fmv.x.w x17, f16
csrrs x13, fflags, x0
fmax.d f18, f14, f15
csrrs x17, fflags, x0
sraw x15, x14, x14
sext.b x16, x16
fsqrt.d f16, f18, dyn
csrrs x18, fflags, x0
sh3add x15, x20, x19
fdiv.d f18, f16, f19, rtz
csrrs x15, fflags, x0
c.sub x13, x14
c.or x14, x15
fle.d x18, f14, f15
csrrs x15, fflags, x0
xori x16, x16, 1950
li x8, 2415919055
flw f17, 11(x8)
csrrs x18, fflags, x0
slli x13, x13, 27
c.slli x15, 38
fmv.w.x f20, x13
csrrs x17, fflags, x0
sltiu x14, x14, 2024
addi x13, x18, -1662
fleq.d x14, f16, f13
csrrs x15, fflags, x0
andi x18, x20, -1174
fcvt.d.w f16, x18
csrrs x14, fflags, x0
fence.i
li x12, 2415919032
lhu x17, 7(x12)
xor x19, x20, x14
fmaxm.s f16, f20, f14
csrrs x16, fflags, x0
sext.h x20, x19
fcvt.lu.s x16, f14, dyn
csrrs x18, fflags, x0
fmsub.s f20, f19, f16, f13, dyn
csrrs x13, fflags, x0
sraw x15, x15, x15
li x2, 2415919063
c.sdsp x15, 0(sp)
fsgnj.d f20, f17, f18
csrrs x13, fflags, x0
slli x20, x20, 11
bclri x19, x19, 18
divw x20, x18, x18
fclass.d x17, f20
csrrs x19, fflags, x0
fcvt.d.wu f16, x14
csrrs x17, fflags, x0
sh3add.uw x15, x16, x13
c.slli x15, 44
fmax.s f16, f19, f20
csrrs x18, fflags, x0
fle.d x19, f13, f20
csrrs x19, fflags, x0
fcvt.d.l f13, x17, rne
csrrs x14, fflags, x0
or x19, x18, x18
fcvt.s.d f16, f18, rmm
csrrs x14, fflags, x0
li x11, 2415919047
amomaxu.w.rl x18, x16, (x11)
fnmsub.d f18, f14, f19, f16, rdn
csrrs x19, fflags, x0
li x11, 2415919067
ld x20, 8(x11)
sext.h x19, x13
fence.i
sltiu x18, x19, -1175
bseti x19, x20, 25
fmax.s f20, f14, f18
csrrs x13, fflags, x0
remw x14, x14, x19
mulhu x14, x18, x16
subw x16, x18, x13
sll x17, x20, x13
li x12, 2415919039
c.lw x15, 12(x12)
li x12, 2415919051
amoxor.d.aqrl x18, x13, (x12)
fence.tso
c.srli x14, 18
srai x18, x19, 53
fround.s f20, f14, dyn
csrrs x17, fflags, x0
sext.h x16, x20
fcvt.w.s x13, f16, rne
csrrs x14, fflags, x0
fence.i
sh3add.uw x13, x16, x15
fcvt.s.wu f14, x16, dyn
csrrs x13, fflags, x0
fence w, orw
ctzw x13, x17
c.srli x14, 28
fmin.s f16, f16, f20
csrrs x17, fflags, x0
fsgnjx.s f15, f19, f13
csrrs x14, fflags, x0
bclri x17, x20, 48
fli.d f15, inf
csrrs x18, fflags, x0
srli x16, x18, 24
max x19, x14, x15
slti x15, x20, -455
li x10, 2415919047
amoswap.w.aqrl x15, x14, (x10)
ori x15, x20, -1538
fcvt.s.l f13, x20, dyn
csrrs x14, fflags, x0
sra x15, x17, x19
li x10, 2415919058
amomin.d.aq x13, x18, (x10)
fcvt.l.d x15, f17, rtz
csrrs x13, fflags, x0
sext.h x18, x15
li x12, 2415919050
fsw f19, 10(x12)
csrrs x18, fflags, x0
li x8, 2415919070
c.sw x14, 8(x8)
fmv.d.x f17, x19
csrrs x19, fflags, x0
fmax.d f20, f14, f18
csrrs x16, fflags, x0
fcvt.s.lu f15, x18, dyn
csrrs x13, fflags, x0
remw x18, x18, x18
sh1add.uw x20, x18, x13
addi x16, x16, -316
c.ebreak
maxu x13, x20, x20
sllw x16, x19, x16
fround.d f20, f14, rtz
csrrs x19, fflags, x0
fence.i
froundnx.d f17, f15, dyn
csrrs x17, fflags, x0
fltq.s x13, f20, f19
csrrs x16, fflags, x0
sh2add.uw x15, x17, x20
fsgnjx.d f17, f19, f20
csrrs x20, fflags, x0
li x9, 2415919055
amoand.w x15, x15, (x9)
xori x13, x18, -68
li x10, 2415919033
sh x20, 13(x10)
li x10, 2415919044
amomax.d.aq x14, x16, (x10)
c.addi x20, -3
min x14, x18, x14
fsub.s f14, f17, f15, rmm
csrrs x14, fflags, x0
subw x15, x17, x19
li x11, 2415919036
sb x18, 16(x11)
fle.s x14, f13, f17
csrrs x17, fflags, x0
ctzw x19, x15
fsgnjn.d f18, f17, f13
csrrs x19, fflags, x0
fcvt.s.l f14, x13, rup
csrrs x14, fflags, x0
c.addw x13, x15
sh2add.uw x15, x20, x14
li x10, 2415919070
c.lw x15, 16(x10)
orc.b x16, x16
cpop x16, x20
sext.h x14, x17
fence.i
fence w, r
fminm.d f18, f14, f18
csrrs x19, fflags, x0
c.lui x16, 0x11
sh3add.uw x18, x18, x18
fcvt.d.lu f18, x17, rmm
csrrs x17, fflags, x0
bclr x19, x20, x17
fmax.d f18, f19, f16
csrrs x13, fflags, x0
fmin.s f19, f15, f20
csrrs x18, fflags, x0
li x2, 2415919032
c.sdsp x19, 0(sp)
fence.i
c.andi x15, 30
divuw x14, x17, x19
divw x14, x17, x14
and x17, x15, x19
flt.s x14, f17, f17
csrrs x20, fflags, x0
binv x17, x20, x17
flt.s x16, f20, f13
csrrs x16, fflags, x0
li x11, 2415919071
amomax.d.aqrl x16, x19, (x11)
fmv.x.d x19, f20
csrrs x14, fflags, x0
srai x20, x16, 35
li x11, 2415919051
flw f18, 8(x11)
csrrs x13, fflags, x0
fleq.d x13, f18, f17
csrrs x18, fflags, x0
c.nop
fcvt.s.wu f16, x20, dyn
csrrs x15, fflags, x0
fsgnjx.s f19, f13, f20
csrrs x15, fflags, x0
fence.i
li x9, 2415919052
sb x16, 2(x9)
slliw x16, x14, 14
li x11, 2415919046
c.sd x13, 8(x11)
sext.b x17, x20
li x10, 2415919069
amoxor.w.aq x15, x19, (x10)
fmv.d.x f14, x16
csrrs x13, fflags, x0
fcvt.d.lu f14, x15, dyn
csrrs x18, fflags, x0
li x12, 2415919039
amomax.d.rl x17, x18, (x12)
fcvt.wu.d x15, f18, dyn
csrrs x19, fflags, x0
fclass.s x19, f20
csrrs x16, fflags, x0
c.sub x13, x15
sh1add x20, x19, x13
fmax.s f15, f20, f19
csrrs x15, fflags, x0
binvi x13, x20, 50
srl x17, x14, x15
srli x17, x16, 34
fround.d f16, f18, dyn
csrrs x15, fflags, x0
binvi x13, x20, 32
bset x17, x17, x19
fcvt.w.d x19, f14, dyn
csrrs x18, fflags, x0
clz x16, x16
fcvt.s.w f17, x18, rne
csrrs x19, fflags, x0
bext x14, x13, x16
bclr x17, x13, x19
rem x17, x20, x18
fmul.s f17, f20, f19, rdn
csrrs x16, fflags, x0
max x17, x20, x17
sh2add x14, x20, x18
sltu x19, x19, x15
sra x18, x17, x19
li x12, 2415919059
sb x16, 10(x12)
mulw x18, x20, x17
li x9, 2415919032
c.sw x15, 8(x9)
fcvt.s.d f15, f19, rtz
csrrs x19, fflags, x0
fround.s f13, f13, rne
csrrs x18, fflags, x0
remu x15, x18, x14
c.addi x19, -32
divw x20, x13, x14
li x11, 2415919033
sw x16, 10(x11)
fnmadd.d f17, f16, f15, f16, rdn
csrrs x14, fflags, x0
fcvt.d.w f15, x20
csrrs x20, fflags, x0
fcvt.l.s x19, f13, dyn
csrrs x16, fflags, x0
sraw x17, x13, x20
fclass.d x20, f19
csrrs x19, fflags, x0
bext x15, x15, x16
li x10, 2415919057
amoor.d.aqrl x14, x13, (x10)
fsqrt.d f19, f19, rup
csrrs x14, fflags, x0
li x9, 2415919034
lbu x17, 1(x9)
fcvtmod.w.d x20, f19, rtz
csrrs x13, fflags, x0
fsgnjx.s f18, f18, f18
csrrs x18, fflags, x0
clz x17, x14
mulw x20, x15, x15
fround.s f16, f17, rne
csrrs x18, fflags, x0
li x9, 2415919070
flw f14, 12(x9)
csrrs x13, fflags, x0
li x12, 2415919060
amomin.w.rl x19, x16, (x12)
li x12, 2415919050
amominu.d.aq x13, x17, (x12)
csrrwi x17, fcsr, 22
sub x19, x17, x20
fcvt.wu.s x15, f17, dyn
csrrs x15, fflags, x0
divw x14, x20, x13
fdiv.s f13, f19, f17, rne
csrrs x18, fflags, x0
fmax.s f15, f18, f18
csrrs x17, fflags, x0
li x12, 2415919046
c.ld x14, 16(x12)
fcvt.w.d x15, f18, rup
csrrs x19, fflags, x0
fsgnj.d f13, f15, f19
csrrs x16, fflags, x0
maxu x19, x19, x19
fence.i
ori x20, x20, -391
c.addw x15, x13
li x2, 2415919045
c.swsp x17, 8(sp)
feq.d x14, f16, f20
csrrs x13, fflags, x0
fminm.s f14, f16, f17
csrrs x19, fflags, x0
li x10, 2415919049
amoadd.d x14, x20, (x10)
mulhu x14, x17, x18
fmaxm.s f13, f15, f20
csrrs x13, fflags, x0
li x8, 2415919047
amoand.w x18, x19, (x8)
sh2add.uw x13, x18, x14
sh3add.uw x18, x18, x13
bclri x17, x19, 47
sra x19, x17, x15
c.srli x13, 55
fcvt.d.w f14, x16
csrrs x13, fflags, x0
li x10, 2415919032
amoswap.w.aqrl x20, x18, (x10)
flt.s x17, f15, f20
csrrs x14, fflags, x0
fence.tso
fsqrt.s f17, f17, dyn
csrrs x19, fflags, x0
sext.b x15, x17
lui x14, 421888
fsqrt.d f19, f13, rdn
csrrs x17, fflags, x0
sext.b x17, x20
c.srli x15, 10
mulhu x20, x19, x19
fcvt.s.d f13, f17, dyn
csrrs x14, fflags, x0
li x12, 2415919068
sw x18, 16(x12)
addi x16, x19, 1397
c.ebreak
c.addiw x13, -9
addw x20, x20, x14
fadd.d f19, f20, f20, rtz
csrrs x18, fflags, x0
li x9, 2415919045
amomaxu.d x16, x20, (x9)
sltiu x18, x20, -1756
li x9, 2415919071
amoadd.w.aq x13, x17, (x9)
li x12, 2415919056
amomin.w.aqrl x18, x13, (x12)
divu x17, x17, x17
fli.s f19, 0.875
csrrs x18, fflags, x0
flt.s x15, f15, f14
csrrs x15, fflags, x0
fsqrt.s f15, f18, dyn
csrrs x15, fflags, x0
srlw x15, x17, x19
fsub.s f20, f15, f13, rtz
csrrs x14, fflags, x0
fcvt.s.w f19, x17, dyn
csrrs x15, fflags, x0
fmaxm.d f17, f18, f20
csrrs x13, fflags, x0
fround.s f13, f14, dyn
csrrs x18, fflags, x0
li x10, 2415919049
fsd f18, 16(x10)
csrrs x15, fflags, x0
fclass.d x20, f20
csrrs x16, fflags, x0
li x11, 2415919056
amoadd.d.rl x14, x13, (x11)
and x15, x18, x14
fdiv.d f17, f14, f13, dyn
csrrs x19, fflags, x0
addi x19, x15, 1508
li x8, 2415919049
amomin.d.rl x19, x15, (x8)
li x11, 2415919052
amomaxu.w.rl x19, x19, (x11)
sraiw x18, x19, 19
mul x15, x14, x14
fsgnj.s f20, f14, f16
csrrs x19, fflags, x0
li x2, 2415919051
c.sdsp x18, 16(sp)
fclass.d x13, f18
csrrs x13, fflags, x0
li x11, 2415919068
flw f17, 6(x11)
csrrs x13, fflags, x0
fence r, ow
fence.i
sh1add x18, x18, x17
binvi x15, x14, 26
c.and x13, x15
li x12, 2415919056
lbu x13, 0(x12)
clz x13, x18
c.and x13, x13
fltq.s x13, f17, f20
csrrs x18, fflags, x0
c.mv x15, x17
c.or x15, x14
ori x19, x18, 1795
froundnx.s f19, f15, rmm
csrrs x18, fflags, x0
li x10, 2415919057
c.sd x15, 8(x10)
c.sub x14, x13
fltq.s x13, f14, f16
csrrs x18, fflags, x0
clz x13, x14
fsgnjn.s f15, f16, f17
csrrs x20, fflags, x0
divuw x16, x20, x15
li x9, 2415919043
lb x13, 10(x9)
fcvt.wu.d x18, f13, dyn
csrrs x15, fflags, x0
fence.i
li x12, 2415919036
lwu x13, 13(x12)
c.subw x14, x14
fsqrt.d f17, f14, rup
csrrs x14, fflags, x0
li x9, 2415919035
c.sw x13, 0(x9)
li x8, 2415919051
flw f13, 13(x8)
csrrs x13, fflags, x0
feq.d x20, f13, f16
csrrs x19, fflags, x0
ctz x15, x14
fence.i
add.uw x15, x19, x17
ori x14, x15, -1726
srai x15, x14, 62
divw x20, x17, x15
c.slli x16, 26
li x8, 2415919039
amoadd.d x14, x20, (x8)
fsgnjx.s f16, f19, f18
csrrs x19, fflags, x0
clz x16, x18
c.xor x15, x14
fnmsub.s f19, f14, f15, f13, rdn
csrrs x14, fflags, x0
c.slli x16, 31
fence.i
fcvt.s.w f20, x19, rmm
csrrs x14, fflags, x0
li x12, 2415919061
amomaxu.w.aq x15, x17, (x12)
fround.d f13, f17, rmm
csrrs x19, fflags, x0
c.sub x15, x13
srlw x14, x15, x13
li x8, 2415919053
amomax.w.aqrl x16, x13, (x8)
li x9, 2415919049
amoswap.d.aqrl x15, x13, (x9)
sraiw x20, x14, 19
fmin.s f15, f17, f13
csrrs x15, fflags, x0
div x14, x20, x17
flt.s x19, f14, f14
csrrs x18, fflags, x0
sraw x17, x20, x15
fence.i
divw x19, x15, x17
fadd.s f20, f17, f20, rdn
csrrs x15, fflags, x0
fence.i
slli x17, x18, 30
fmin.s f17, f16, f20
csrrs x16, fflags, x0
feq.d x15, f20, f18
csrrs x15, fflags, x0
min x17, x14, x20
sll x17, x19, x16
li x8, 2415919048
lh x18, 7(x8)
clzw x15, x20
bclr x16, x18, x13
sext.b x19, x14
c.ebreak
fsub.s f15, f15, f17, rup
csrrs x13, fflags, x0
fcvt.w.s x17, f14, rup
csrrs x20, fflags, x0
li x14, 2219488621336547723
csrrw x14, dscratch0, x14
fsgnj.d f15, f13, f20
csrrs x16, fflags, x0
srl x18, x20, x16
xori x13, x16, 1786
fmaxm.d f17, f14, f15
csrrs x19, fflags, x0
fle.s x16, f15, f20
csrrs x17, fflags, x0
c.subw x15, x13
froundnx.s f20, f15, rdn
csrrs x19, fflags, x0
flt.d x19, f13, f18
csrrs x15, fflags, x0
remuw x20, x13, x20
li x8, 2415919033
amoor.d.aqrl x20, x14, (x8)
add x16, x20, x19
fcvt.lu.d x14, f17, rdn
csrrs x17, fflags, x0
li x9, 2415919032
amomax.d.rl x19, x16, (x9)
fmadd.d f13, f14, f19, f13, dyn
csrrs x17, fflags, x0
fmax.d f16, f15, f16
csrrs x15, fflags, x0
div x17, x13, x16
c.and x15, x14
srai x18, x16, 29
bext x17, x13, x14
li x9, 2415919069
amoxor.d.aqrl x13, x17, (x9)
bclr x16, x20, x13
fence.i
fcvt.s.d f16, f13, rup
csrrs x14, fflags, x0
fcvt.s.wu f16, x17, rtz
csrrs x15, fflags, x0
fadd.d f19, f13, f19, rdn
csrrs x15, fflags, x0
li x8, 2415919057
ld x14, 9(x8)
fence.i
c.li x16, 0
fsub.d f18, f20, f17, rtz
csrrs x20, fflags, x0
froundnx.d f17, f17, rne
csrrs x18, fflags, x0
c.or x15, x15
c.andi x13, -6
c.li x15, 23
fcvt.d.lu f16, x16, dyn
csrrs x15, fflags, x0
fmv.x.d x20, f17
csrrs x14, fflags, x0
remu x17, x20, x16
li x11, 2415919059
fsd f19, 16(x11)
csrrs x20, fflags, x0
remu x20, x14, x13
li x10, 2415919069
sd x18, 3(x10)
li x8, 2415919042
amomaxu.d.aqrl x18, x14, (x8)
fcvt.w.d x18, f18, rmm
csrrs x20, fflags, x0
fcvt.w.s x15, f13, rtz
csrrs x20, fflags, x0
fmul.s f20, f18, f15, rup
csrrs x16, fflags, x0
fnmadd.s f15, f16, f14, f18, dyn
csrrs x13, fflags, x0
fmax.s f16, f13, f18
csrrs x14, fflags, x0
mulw x19, x15, x13
froundnx.d f13, f19, rup
csrrs x16, fflags, x0
addi x20, x14, -1638
fsqrt.d f15, f20, dyn
csrrs x18, fflags, x0
slliw x16, x17, 16
mulhu x13, x18, x20
slliw x18, x20, 18
fmaxm.s f14, f18, f18
csrrs x14, fflags, x0
sh3add x19, x17, x20
fnmsub.d f16, f13, f14, f14, dyn
csrrs x15, fflags, x0
fdiv.d f13, f15, f17, rtz
csrrs x13, fflags, x0
fsub.d f20, f16, f17, rmm
csrrs x15, fflags, x0
binvi x15, x20, 35
add x17, x18, x18
fnmsub.d f17, f20, f16, f13, rne
csrrs x17, fflags, x0
mulh x16, x13, x13
divw x14, x17, x19
li x11, 2415919058
amoxor.d.aq x17, x19, (x11)
fminm.d f14, f16, f15
csrrs x13, fflags, x0
li x8, 2415919065
lwu x18, 3(x8)
fli.d f13, 0x1.0p-7
csrrs x16, fflags, x0
fleq.s x14, f18, f15
csrrs x17, fflags, x0
slli.uw x20, x13, 49
zext.h x17, x20
srlw x19, x18, x20
c.add x20, x18
fmul.s f14, f16, f18, dyn
csrrs x14, fflags, x0
fmv.w.x f20, x16
csrrs x13, fflags, x0
sll x18, x17, x18
xori x18, x13, 1706
clzw x16, x16
cpop x14, x19
srl x13, x14, x19
li x12, 2415919066
amoadd.d.aqrl x20, x14, (x12)
li x8, 2415919072
c.lw x15, 8(x8)
fmin.s f15, f13, f18
csrrs x19, fflags, x0
fclass.d x16, f13
csrrs x13, fflags, x0
mulh x13, x18, x13
bexti x17, x17, 22
sraw x15, x17, x16
max x19, x18, x16
c.addw x15, x14
sh2add x18, x16, x17
srliw x18, x13, 9
c.or x14, x15
c.addw x15, x15
fmul.s f16, f15, f14, rdn
csrrs x17, fflags, x0
csrrci x17, mtval, 23
fle.s x18, f16, f20
csrrs x16, fflags, x0
fleq.s x16, f14, f17
csrrs x14, fflags, x0
li x11, 2415919039
fsd f13, 12(x11)
csrrs x13, fflags, x0
fcvt.s.l f20, x14, rmm
csrrs x19, fflags, x0
fcvt.s.d f14, f17, rup
csrrs x17, fflags, x0
fence.i
fnmsub.s f14, f15, f14, f15, rtz
csrrs x19, fflags, x0
c.srai x15, 40
fcvt.s.lu f13, x19, dyn
csrrs x17, fflags, x0
bexti x17, x19, 9
li x8, 2415919048
lbu x19, 1(x8)
bexti x18, x14, 12
bclr x18, x18, x13
li x10, 2415919051
amomin.d.aq x19, x18, (x10)
fmv.x.w x19, f15
csrrs x18, fflags, x0
li x2, 2415919040
c.swsp x16, 4(sp)
fence.i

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