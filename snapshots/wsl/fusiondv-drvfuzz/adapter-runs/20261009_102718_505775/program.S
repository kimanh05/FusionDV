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
li x13, 0x96baa998e733de44
li x14, 0x70eaef97e633945
li x15, 0xcb81ce86d3c7eb67
li x16, 0xab050d9031551681
li x17, 0x7324da6d0649c29f
li x18, 0x6e0631cd70703cd9
li x19, 0x95d576f98229f5cf
li x20, 0x9e0375151b8acf45
li x8, 0x1f97c4d8bdb9e34a
fmv.d.x f13, x8
li x8, 0xe7c0b4f9cdd850b1
fmv.d.x f14, x8
li x8, 0xe1f0b4314424cbb8
fmv.d.x f15, x8
li x8, 0x74582e84288491f9
fmv.d.x f16, x8
li x8, 0x44c575b21b564ca1
fmv.d.x f17, x8
li x8, 0xfe4960d362919fb7
fmv.d.x f18, x8
li x8, 0x828e9ae1efbe8ec2
fmv.d.x f19, x8
li x8, 0xc77d3e0494b16f2e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf9e99115fa76ec39
sd x10, 0(x9)
li x10, 0x114c3dd25d609f6d
sd x10, 8(x9)
li x10, 0x3ba1cf9811fdb76c
sd x10, 16(x9)
li x10, 0x1e2953d84326a5c8
sd x10, 24(x9)
li x10, 0x7522a256227d12de
sd x10, 32(x9)
li x10, 0x32c68bbee253d83
sd x10, 40(x9)
li x10, 0x5bf803d3294485bd
sd x10, 48(x9)
li x10, 0x3edd7ff161c139e3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919063
fld f20, 12(x8)
csrrs x16, fflags, x0
li x9, 2415919037
amoadd.d x20, x16, (x9)
fclass.s x18, f14
csrrs x17, fflags, x0
sh1add x17, x15, x14
slt x16, x16, x19
fltq.s x17, f16, f19
csrrs x16, fflags, x0
li x9, 2415919064
lbu x17, 10(x9)
fmsub.d f19, f15, f16, f18, rdn
csrrs x14, fflags, x0
li x11, 2415919053
fsw f16, 16(x11)
csrrs x15, fflags, x0
li x15, -8247848520227792417
csrrs x13, instret, x15
sext.b x20, x13
fsub.s f20, f20, f13, rdn
csrrs x17, fflags, x0
clzw x14, x19
fcvtmod.w.d x20, f14, rtz
csrrs x13, fflags, x0
fcvt.d.l f15, x16, rup
csrrs x19, fflags, x0
li x11, 2415919056
sw x13, 10(x11)
c.lui x20, 0xffff9
fle.d x14, f16, f15
csrrs x16, fflags, x0
sext.b x14, x18
li x10, 2415919040
c.sw x15, 8(x10)
c.or x14, x15
xor x13, x17, x16
li x9, 2415919046
amomaxu.w.rl x17, x20, (x9)
fcvt.lu.d x19, f15, rdn
csrrs x14, fflags, x0
fli.s f15, inf
csrrs x16, fflags, x0
sub x20, x13, x16
li x12, 2415919047
lbu x18, 4(x12)
li x9, 2415919038
lbu x14, 15(x9)
fnmadd.d f15, f17, f19, f14, rdn
csrrs x18, fflags, x0
or x18, x20, x19
c.lui x19, 0xffff7
sh1add.uw x14, x17, x20
c.slli x13, 38
li x12, 2415919060
sh x13, 11(x12)
fmaxm.s f14, f15, f14
csrrs x19, fflags, x0
sext.b x20, x15
fmsub.d f14, f13, f18, f16, rdn
csrrs x17, fflags, x0
fadd.s f14, f20, f14, rdn
csrrs x18, fflags, x0
fcvt.s.l f19, x13, dyn
csrrs x18, fflags, x0
fence.i
li x12, 2415919047
amoadd.d.rl x19, x20, (x12)
sltu x15, x13, x14
sra x13, x20, x14
c.sub x15, x14
feq.d x17, f18, f16
csrrs x17, fflags, x0
fadd.s f20, f16, f14, dyn
csrrs x19, fflags, x0
fmsub.s f17, f17, f16, f15, rne
csrrs x13, fflags, x0
fcvt.s.w f15, x19, rup
csrrs x16, fflags, x0
bexti x19, x13, 63
li x11, 2415919042
amoand.d.aqrl x15, x19, (x11)
li x2, 2415919041
c.sdsp x13, 16(sp)
c.slli x18, 1
froundnx.d f16, f17, rne
csrrs x16, fflags, x0
li x11, 2415919039
amoadd.d.aqrl x15, x13, (x11)
divuw x13, x17, x18
fround.d f19, f20, rup
csrrs x18, fflags, x0
mul x13, x14, x18
and x16, x15, x18
mulh x14, x16, x17
clz x13, x15
fsgnjx.d f14, f18, f19
csrrs x20, fflags, x0
fence.tso
fence.i
sra x20, x15, x15
sltu x16, x13, x13
li x9, 2415919054
sd x13, 12(x9)
addi x16, x16, -1885
fcvt.s.l f13, x14, rtz
csrrs x17, fflags, x0
ctzw x15, x18
sra x15, x17, x18
div x19, x13, x20
fcvt.d.wu f15, x17
csrrs x17, fflags, x0
xori x17, x13, -602
slli.uw x14, x14, 21
li x9, 2415919038
amoadd.d.aqrl x13, x13, (x9)
fmul.s f19, f16, f15, dyn
csrrs x19, fflags, x0
fence.tso
fsub.d f18, f16, f18, dyn
csrrs x17, fflags, x0
xori x17, x18, -1985
sll x19, x18, x13
add.uw x17, x17, x15
fcvt.d.l f14, x16, rdn
csrrs x15, fflags, x0
li x2, 2415919043
c.swsp x19, 4(sp)
fmadd.s f20, f17, f20, f15, rdn
csrrs x20, fflags, x0
slli.uw x20, x19, 42
li x11, 2415919032
amoswap.w x16, x18, (x11)
srl x19, x18, x14
fnmadd.d f18, f16, f14, f19, rdn
csrrs x20, fflags, x0
ctzw x16, x17
c.slli x14, 47
li x2, 2415919058
c.ldsp x20, 16(sp)
addi x16, x18, -794
fle.d x17, f14, f14
csrrs x18, fflags, x0
fsub.d f17, f13, f19, rne
csrrs x18, fflags, x0
mulhsu x19, x13, x13
cpop x20, x13
fcvt.s.w f20, x15, rup
csrrs x14, fflags, x0
fmax.d f20, f16, f17
csrrs x18, fflags, x0
binv x15, x17, x17
fmadd.s f18, f19, f17, f20, rdn
csrrs x19, fflags, x0
c.lui x14, 0xfffee
sh1add.uw x20, x16, x13
fmaxm.s f15, f17, f13
csrrs x17, fflags, x0
li x10, 2415919067
amoadd.w.aq x16, x15, (x10)
divuw x20, x17, x16
c.xor x13, x15
sh3add.uw x17, x15, x20
fnmsub.s f18, f18, f20, f15, dyn
csrrs x16, fflags, x0
c.subw x15, x14
c.andi x14, 20
min x14, x15, x19
fmaxm.s f20, f18, f18
csrrs x18, fflags, x0
sra x17, x13, x13
sll x13, x15, x14
fmaxm.d f20, f13, f16
csrrs x15, fflags, x0
li x11, 2415919066
amoor.d.rl x17, x19, (x11)
fcvt.w.s x16, f18, rne
csrrs x15, fflags, x0
li x8, 2415919063
amoswap.w x18, x17, (x8)
fsgnj.s f16, f17, f19
csrrs x20, fflags, x0
div x20, x19, x20
li x8, 2415919043
amomax.d.aqrl x18, x19, (x8)
fclass.s x20, f15
csrrs x18, fflags, x0
fmax.d f17, f17, f13
csrrs x15, fflags, x0
sraiw x16, x15, 24
c.addi x18, 1
fmv.w.x f17, x16
csrrs x19, fflags, x0
binv x19, x17, x15
clzw x14, x13
c.addiw x20, -32
addiw x20, x18, -1411
addi x17, x14, -982
fcvt.w.d x13, f14, dyn
csrrs x15, fflags, x0
li x8, 2415919066
sh x15, 10(x8)
fcvt.l.s x16, f14, rdn
csrrs x18, fflags, x0
srl x13, x17, x15
fcvt.d.lu f18, x19, rne
csrrs x16, fflags, x0
li x10, 2415919060
amoadd.d.aq x17, x14, (x10)
flt.d x16, f14, f19
csrrs x13, fflags, x0
li x8, 2415919052
sw x17, 16(x8)
feq.d x16, f20, f16
csrrs x20, fflags, x0
fsgnjx.s f18, f15, f19
csrrs x14, fflags, x0
fcvt.d.l f16, x17, rup
csrrs x20, fflags, x0
fmul.s f14, f18, f13, rup
csrrs x16, fflags, x0
li x2, 2415919047
c.sdsp x18, 16(sp)
sltiu x17, x18, -225
add x17, x16, x16
fcvt.s.wu f13, x13, rtz
csrrs x13, fflags, x0
addiw x16, x19, 284
fmaxm.d f15, f13, f13
csrrs x19, fflags, x0
mulh x13, x16, x15
subw x15, x15, x17
fcvt.s.l f16, x17, rne
csrrs x13, fflags, x0
fsgnjx.d f14, f17, f14
csrrs x20, fflags, x0
bexti x13, x19, 27
fclass.d x20, f19
csrrs x19, fflags, x0
li x2, 2415919040
c.lwsp x20, 8(sp)
li x11, 2415919063
amoxor.w.rl x14, x20, (x11)
max x14, x13, x18
fdiv.d f13, f19, f15, rdn
csrrs x18, fflags, x0
fmv.x.w x18, f15
csrrs x14, fflags, x0
sllw x19, x15, x18
li x17, 6129131828957586305
csrrw x13, mscratch, x17
li x10, 2415919050
amomaxu.w.aqrl x20, x20, (x10)
li x9, 2415919038
amoadd.w.rl x14, x20, (x9)
min x13, x15, x20
li x11, 2415919051
amoxor.w.aq x19, x14, (x11)
fence.i
andi x17, x14, -1077
srl x14, x15, x18
li x9, 2415919054
lb x17, 3(x9)
sh3add.uw x13, x17, x18
fence.i
bclr x13, x19, x16
add.uw x17, x16, x16
li x8, 2415919036
amoadd.d.aq x15, x16, (x8)
fnmsub.d f20, f16, f18, f15, dyn
csrrs x19, fflags, x0
sh1add x15, x14, x16
sraw x15, x15, x15
csrrci x20, mscratch, 5
li x8, 2415919053
amoxor.d x18, x16, (x8)
sext.h x17, x13
fmaxm.d f15, f17, f14
csrrs x16, fflags, x0
binv x18, x19, x20
rem x19, x17, x13
fcvt.d.w f13, x15
csrrs x20, fflags, x0
bexti x16, x16, 62
fsgnj.d f18, f20, f20
csrrs x18, fflags, x0
fmv.x.d x15, f14
csrrs x16, fflags, x0
remu x17, x14, x18
li x12, 2415919045
amominu.w.aqrl x17, x17, (x12)
c.srai x14, 7
zext.h x18, x20
li x2, 2415919072
c.ldsp x18, 16(sp)
li x8, 2415919067
flw f16, 10(x8)
csrrs x20, fflags, x0
fence.i
li x10, 2415919038
amoxor.d.aq x15, x16, (x10)
fcvt.s.l f14, x18, dyn
csrrs x13, fflags, x0
srlw x19, x17, x14
sub x13, x16, x13
fence.i
fcvt.s.lu f16, x20, dyn
csrrs x13, fflags, x0
remw x15, x17, x15
sub x20, x18, x15
li x2, 2415919069
c.swsp x14, 8(sp)
fdiv.s f18, f19, f20, rtz
csrrs x14, fflags, x0
li x11, 2415919049
sd x14, 7(x11)
fcvt.lu.s x16, f20, rmm
csrrs x16, fflags, x0
sh2add x13, x20, x18
fcvt.lu.d x17, f16, rup
csrrs x15, fflags, x0
div x14, x20, x19
c.mv x19, x19
binv x16, x15, x20
fmul.d f17, f18, f19, rup
csrrs x13, fflags, x0
ctz x18, x13
froundnx.s f19, f18, rne
csrrs x20, fflags, x0
li x10, 2415919061
amominu.d.aq x17, x13, (x10)
c.mv x13, x18
sraiw x13, x13, 25
c.ebreak
fmv.d.x f16, x19
csrrs x17, fflags, x0
fmv.w.x f19, x19
csrrs x17, fflags, x0
c.addiw x13, 20
li x2, 2415919068
c.swsp x14, 4(sp)
add.uw x15, x16, x15
add.uw x14, x20, x20
fmv.x.d x18, f18
csrrs x19, fflags, x0
cpopw x20, x20
fcvt.s.l f16, x19, rmm
csrrs x19, fflags, x0
li x9, 2415919034
amoadd.d.rl x15, x20, (x9)
fsgnj.d f19, f13, f17
csrrs x13, fflags, x0
c.add x16, x20
li x12, 2415919051
sd x15, 3(x12)
li x12, 2415919065
amominu.w.aq x19, x13, (x12)
li x9, 2415919067
ld x14, 9(x9)
remw x15, x13, x18
srliw x14, x19, 9
fmsub.d f20, f18, f13, f15, rmm
csrrs x13, fflags, x0
fmul.d f16, f15, f17, rdn
csrrs x14, fflags, x0
li x9, 2415919033
amoadd.d x18, x15, (x9)
li x8, 2415919048
amomax.w.rl x13, x18, (x8)
xori x13, x15, -1325
sraiw x13, x13, 5
li x9, 2415919054
lw x20, 8(x9)
sh3add x19, x13, x19
fround.s f19, f16, dyn
csrrs x17, fflags, x0
fence.i
sh2add x18, x18, x18
fmv.x.d x16, f20
csrrs x20, fflags, x0
sext.b x18, x15
fround.s f16, f18, dyn
csrrs x14, fflags, x0
fmin.d f19, f13, f17
csrrs x16, fflags, x0
fsgnjx.s f18, f14, f19
csrrs x18, fflags, x0
rem x15, x20, x16
li x12, 2415919041
sw x15, 0(x12)
bclri x17, x13, 39
fnmadd.s f18, f20, f14, f13, dyn
csrrs x18, fflags, x0
li x12, 2415919070
sd x13, 6(x12)
li x12, 2415919051
lhu x17, 14(x12)
fence.i
sltu x16, x15, x15
c.addi x13, -24
bclri x16, x20, 11
li x11, 2415919051
lw x14, 0(x11)
fle.d x15, f18, f17
csrrs x13, fflags, x0
fmv.w.x f15, x14
csrrs x15, fflags, x0
fmadd.d f16, f16, f18, f16, rne
csrrs x15, fflags, x0
remuw x20, x20, x14
li x12, 2415919069
lhu x13, 5(x12)
sext.b x13, x20
c.addi x19, 11
fli.s f15, -1.0
csrrs x17, fflags, x0
addi x16, x18, 293
li x11, 2415919069
amoand.w x17, x19, (x11)
sub x19, x20, x14
sra x13, x19, x18
fcvt.lu.s x14, f14, dyn
csrrs x16, fflags, x0
remu x15, x13, x17
divu x17, x17, x13
li x15, -3475499976390233770
csrrs x17, cycle, x15
fsgnjx.s f16, f14, f20
csrrs x17, fflags, x0
fmin.d f14, f20, f20
csrrs x17, fflags, x0
remw x14, x17, x15
li x12, 2415919055
c.ld x13, 0(x12)
srliw x17, x13, 29
sext.h x13, x19
and x19, x13, x15
fsgnjx.s f20, f13, f16
csrrs x16, fflags, x0
fmadd.s f15, f15, f17, f17, rmm
csrrs x15, fflags, x0
flt.s x16, f13, f14
csrrs x15, fflags, x0
rem x20, x13, x19
mulw x15, x17, x20
divuw x17, x17, x15
fcvt.w.d x19, f14, rne
csrrs x19, fflags, x0
li x8, 2415919066
sd x17, 5(x8)
c.sub x15, x13
sh2add x18, x15, x16
li x9, 2415919051
lhu x19, 15(x9)
or x18, x15, x18
fence.i
srli x20, x18, 8
li x12, 2415919036
sb x17, 5(x12)
li x10, 2415919033
fld f17, 16(x10)
csrrs x20, fflags, x0
srl x19, x13, x16
li x9, 2415919070
c.lw x15, 16(x9)
fcvt.d.s f17, f19
csrrs x20, fflags, x0
fsgnjx.s f17, f17, f15
csrrs x16, fflags, x0
li x19, -4337842839794024173
csrrs x18, mscratch, x19
li x10, 2415919046
c.sw x13, 16(x10)
fence.i
fmaxm.d f20, f18, f13
csrrs x16, fflags, x0
sh3add.uw x16, x20, x16
sub x19, x16, x15
fence r, irw
fmin.s f19, f19, f14
csrrs x13, fflags, x0
li x11, 2415919033
lw x19, 13(x11)
fadd.d f14, f20, f20, dyn
csrrs x14, fflags, x0
sext.h x18, x18
sra x18, x14, x13
slliw x17, x15, 1
fmul.s f19, f18, f15, dyn
csrrs x20, fflags, x0
li x8, 2415919040
c.ld x14, 8(x8)
fcvtmod.w.d x13, f19, rtz
csrrs x19, fflags, x0
fsgnjx.d f13, f14, f13
csrrs x19, fflags, x0
fcvt.s.d f16, f19, dyn
csrrs x19, fflags, x0
fmin.d f19, f16, f20
csrrs x13, fflags, x0
fcvt.d.wu f14, x19
csrrs x18, fflags, x0
fence.i
fcvt.s.wu f20, x13, dyn
csrrs x16, fflags, x0
li x8, 2415919054
amoor.d.aqrl x19, x13, (x8)
fcvt.d.wu f16, x13
csrrs x15, fflags, x0
cpopw x17, x17
c.nop
fsgnj.d f20, f16, f13
csrrs x16, fflags, x0
fsqrt.s f18, f17, dyn
csrrs x13, fflags, x0
li x9, 2415919056
sb x19, 13(x9)
c.subw x15, x14
fcvt.s.wu f13, x19, dyn
csrrs x16, fflags, x0
fmsub.s f13, f20, f16, f17, rup
csrrs x18, fflags, x0
li x8, 2415919049
amoswap.w.aq x14, x13, (x8)
fsgnjx.s f13, f14, f14
csrrs x19, fflags, x0
clzw x13, x19
clz x19, x13
cpop x13, x17
li x9, 2415919060
amoswap.w.aq x14, x13, (x9)
minu x15, x17, x15
fmaxm.s f17, f19, f19
csrrs x14, fflags, x0
subw x14, x15, x13
fcvt.d.s f20, f19
csrrs x14, fflags, x0
fclass.s x15, f14
csrrs x18, fflags, x0
c.mv x14, x17
fcvt.lu.d x15, f18, rup
csrrs x15, fflags, x0
fcvt.s.l f17, x20, rtz
csrrs x19, fflags, x0
fcvt.d.lu f20, x13, dyn
csrrs x17, fflags, x0
fcvt.d.wu f19, x19
csrrs x17, fflags, x0
bclri x13, x18, 21
c.xor x14, x14
and x15, x14, x13
fcvt.wu.d x16, f18, rdn
csrrs x18, fflags, x0
fsqrt.s f13, f13, dyn
csrrs x18, fflags, x0
feq.d x15, f17, f14
csrrs x13, fflags, x0
binvi x18, x15, 11
fnmadd.s f14, f13, f20, f20, rtz
csrrs x17, fflags, x0
andi x16, x16, 1680
slti x17, x16, -782
bseti x17, x15, 12
binvi x18, x14, 19
bext x15, x18, x16
srliw x20, x20, 29
fcvt.l.s x20, f13, rtz
csrrs x18, fflags, x0
fence.i
li x8, 2415919062
amoswap.w x13, x19, (x8)
or x13, x15, x17
divuw x19, x15, x19
fence.i
sub x17, x19, x17
li x12, 2415919038
amoand.d.aqrl x19, x15, (x12)
fcvt.d.s f14, f20
csrrs x20, fflags, x0
fcvt.s.w f16, x16, rmm
csrrs x16, fflags, x0
fence.i
fdiv.d f14, f20, f15, rtz
csrrs x14, fflags, x0
fadd.s f19, f15, f17, dyn
csrrs x15, fflags, x0
li x11, 2415919039
amoor.w.rl x19, x14, (x11)
binv x15, x15, x19
xor x20, x18, x15
fsgnjx.s f19, f16, f20
csrrs x20, fflags, x0
addi x20, x19, 219
minu x17, x19, x16
fminm.s f19, f14, f19
csrrs x18, fflags, x0
fround.d f19, f19, rup
csrrs x19, fflags, x0
c.addi16sp sp, 16
fround.s f20, f19, dyn
csrrs x18, fflags, x0
fmax.s f20, f13, f16
csrrs x14, fflags, x0
fdiv.d f20, f16, f19, dyn
csrrs x14, fflags, x0
fence.i
fence.i
li x12, 2415919068
amomin.w.aq x19, x17, (x12)
li x10, 2415919060
amoor.w.aqrl x19, x13, (x10)
sraiw x17, x16, 15
fcvt.w.s x19, f15, rup
csrrs x19, fflags, x0
mulhsu x13, x15, x15
clz x16, x20
c.and x13, x13
fmax.d f18, f15, f14
csrrs x14, fflags, x0
fcvt.d.w f13, x20
csrrs x20, fflags, x0
fadd.s f20, f14, f17, rmm
csrrs x18, fflags, x0
c.sub x15, x13
c.or x15, x14
li x2, 2415919053
c.swsp x19, 16(sp)
bext x17, x14, x16
li x12, 2415919038
amoswap.w.rl x20, x17, (x12)
clzw x16, x16
li x8, 2415919067
c.sw x14, 12(x8)
lui x14, 389120
li x2, 2415919034
c.swsp x13, 8(sp)
sub x14, x19, x16
ori x20, x19, -1446
fmax.s f15, f16, f20
csrrs x17, fflags, x0
fadd.s f16, f13, f17, dyn
csrrs x18, fflags, x0
remu x15, x13, x20
and x17, x19, x17
fcvt.l.d x20, f14, rmm
csrrs x14, fflags, x0
slli.uw x14, x13, 22
fence.i
csrrci x18, dcsr, 8
fcvt.d.w f20, x20
csrrs x13, fflags, x0
c.ebreak
fdiv.s f19, f13, f13, rne
csrrs x14, fflags, x0
mul x15, x18, x20
sll x14, x14, x19
li x2, 2415919067
c.sdsp x18, 8(sp)
li x8, 2415919060
c.lw x13, 16(x8)
li x11, 2415919035
amomax.w.rl x20, x20, (x11)
fcvt.l.d x18, f18, rne
csrrs x15, fflags, x0
fcvt.lu.d x15, f16, rtz
csrrs x14, fflags, x0
li x11, 2415919047
amoxor.w x18, x19, (x11)
li x10, 2415919065
amoor.w x15, x14, (x10)
srlw x19, x20, x19
or x13, x16, x18
li x8, 2415919064
c.sd x13, 0(x8)
li x11, 2415919040
lwu x17, 5(x11)
or x20, x18, x13
fsgnjn.d f20, f19, f15
csrrs x15, fflags, x0
li x12, 2415919069
amomax.d.aqrl x16, x15, (x12)
li x10, 2415919067
lbu x14, 14(x10)
sll x17, x18, x17
fmsub.d f17, f16, f20, f16, rup
csrrs x15, fflags, x0
feq.d x20, f15, f16
csrrs x16, fflags, x0
mul x19, x17, x14
sllw x14, x17, x15
fltq.d x14, f17, f15
csrrs x14, fflags, x0
sraiw x15, x15, 11
fnmadd.s f17, f14, f17, f20, rne
csrrs x16, fflags, x0
fcvt.d.lu f19, x16, dyn
csrrs x14, fflags, x0
li x8, 2415919050
amominu.d.rl x18, x18, (x8)
c.xor x13, x13
mul x16, x19, x14
addi x13, x18, 1175
li x10, 2415919070
c.ld x15, 8(x10)
sraiw x18, x13, 28
cpop x19, x16
fle.d x16, f13, f14
csrrs x17, fflags, x0
li x12, 2415919042
lwu x16, 5(x12)
fcvt.lu.s x18, f18, dyn
csrrs x17, fflags, x0
divw x17, x18, x13
c.addiw x19, 25
andi x14, x13, -1850
fle.s x16, f15, f20
csrrs x13, fflags, x0
fcvtmod.w.d x14, f15, rtz
csrrs x14, fflags, x0
c.lui x16, 0xfffe6
fcvt.s.w f16, x19, dyn
csrrs x18, fflags, x0
li x14, 121
csrrw x15, fcsr, x14
sext.b x13, x13
xori x19, x13, -1989
c.li x19, -27
mulw x17, x19, x15
fsgnjx.s f20, f16, f17
csrrs x18, fflags, x0
fence.i
sltiu x13, x13, 1395
rem x18, x20, x13
c.addw x15, x15
c.addi x14, 27
fcvt.l.d x20, f18, rne
csrrs x20, fflags, x0
li x12, 2415919059
amomin.d x13, x15, (x12)
fsgnjn.d f20, f13, f14
csrrs x19, fflags, x0
li x12, 2415919045
amoor.d.aqrl x19, x15, (x12)
li x9, 2415919035
flw f20, 16(x9)
csrrs x18, fflags, x0
li x9, 2415919043
fsw f18, 5(x9)
csrrs x17, fflags, x0
li x9, 2415919035
amoadd.w.rl x18, x16, (x9)
xor x18, x16, x14
c.li x13, 21
xori x14, x14, -1262
li x8, 2415919063
lwu x16, 9(x8)
mulw x20, x17, x19
fminm.d f17, f14, f13
csrrs x20, fflags, x0
c.subw x14, x15
clzw x17, x20
bset x18, x19, x17
c.addi16sp sp, 16
feq.d x19, f16, f20
csrrs x14, fflags, x0
c.add x15, x16
rem x15, x14, x19
cpopw x17, x13
fle.s x15, f16, f15
csrrs x13, fflags, x0
c.nop
fsgnjx.d f20, f20, f13
csrrs x15, fflags, x0
fence.i
fltq.d x19, f14, f15
csrrs x18, fflags, x0
fcvt.s.w f15, x13, rne
csrrs x18, fflags, x0
fminm.d f16, f18, f19
csrrs x18, fflags, x0
fmv.w.x f20, x13
csrrs x19, fflags, x0
or x16, x14, x15
mul x19, x19, x15
addw x13, x19, x13
clz x20, x15
fmin.d f20, f20, f16
csrrs x19, fflags, x0
fsgnjx.d f19, f17, f17
csrrs x14, fflags, x0
binvi x14, x18, 49
li x10, 2415919037
lw x18, 4(x10)
slli x16, x16, 43
fcvtmod.w.d x20, f18, rtz
csrrs x14, fflags, x0
srl x18, x18, x14
csrrwi x19, dscratch1, 1
ctz x14, x13
fcvt.l.d x13, f14, rne
csrrs x15, fflags, x0
c.nop
c.srli x15, 23
c.lui x15, 0x16
c.ebreak
min x18, x18, x13
sh2add x19, x19, x19
fclass.s x15, f14
csrrs x18, fflags, x0
fcvt.l.d x16, f18, rne
csrrs x20, fflags, x0
fsgnjx.d f19, f17, f13
csrrs x19, fflags, x0
slli.uw x13, x13, 47
fcvt.w.d x14, f19, dyn
csrrs x17, fflags, x0
c.andi x13, 30
fclass.s x16, f14
csrrs x14, fflags, x0
sh1add.uw x17, x13, x17
fli.d f13, 1.75
csrrs x13, fflags, x0
fmaxm.d f13, f17, f14
csrrs x13, fflags, x0
fcvt.s.wu f15, x18, rup
csrrs x16, fflags, x0
remw x13, x18, x20
li x10, 2415919033
amoadd.w x20, x20, (x10)
li x8, 2415919048
amomin.w.aqrl x17, x16, (x8)
max x19, x18, x20
bexti x17, x17, 63
fcvt.wu.s x18, f13, rne
csrrs x16, fflags, x0
fsgnjn.d f14, f15, f19
csrrs x16, fflags, x0
mulw x16, x19, x18
fround.d f20, f15, rdn
csrrs x20, fflags, x0
ctzw x19, x15
c.subw x14, x15
bclr x15, x17, x16
li x8, 2415919053
amoand.w.aq x15, x15, (x8)
fsgnj.d f20, f14, f18
csrrs x16, fflags, x0
fltq.s x17, f17, f14
csrrs x17, fflags, x0
li x10, 2415919058
sh x14, 0(x10)
bext x18, x14, x15
fround.s f15, f18, dyn
csrrs x18, fflags, x0
froundnx.s f13, f16, dyn
csrrs x15, fflags, x0
fcvt.wu.s x14, f17, dyn
csrrs x15, fflags, x0
ctzw x14, x20
ctzw x18, x15
li x10, 2415919043
amoand.w.aq x13, x14, (x10)
fli.d f18, 0x1.0p-8
csrrs x17, fflags, x0
li x11, 2415919060
amoand.w.aq x20, x13, (x11)
remuw x17, x20, x18
li x2, 2415919064
c.lwsp x13, 12(sp)
sh1add.uw x19, x19, x14
c.addw x14, x14
clz x19, x13
srlw x20, x20, x17
fcvt.d.l f19, x19, dyn
csrrs x16, fflags, x0
li x8, 2415919064
amominu.w.aqrl x15, x14, (x8)
binvi x17, x19, 39
orc.b x19, x14
fmin.d f13, f15, f20
csrrs x17, fflags, x0
fcvt.d.l f16, x18, rne
csrrs x19, fflags, x0
fence i, o
sh2add x19, x16, x18
fmv.x.w x15, f14
csrrs x13, fflags, x0
li x10, 2415919033
sb x20, 8(x10)
xor x16, x13, x18
fsqrt.s f13, f15, rdn
csrrs x17, fflags, x0
rem x14, x17, x17
fcvt.d.w f17, x18
csrrs x13, fflags, x0
fcvt.w.s x20, f13, rtz
csrrs x19, fflags, x0
li x9, 2415919046
fld f18, 1(x9)
csrrs x13, fflags, x0
fnmadd.d f20, f17, f18, f20, rtz
csrrs x16, fflags, x0
fsgnjx.d f20, f20, f18
csrrs x20, fflags, x0
c.and x15, x14
fsqrt.s f18, f16, rmm
csrrs x14, fflags, x0
fcvt.s.l f16, x16, rne
csrrs x15, fflags, x0
li x9, 2415919037
amomin.w.aqrl x13, x19, (x9)
li x8, 2415919051
c.ld x13, 8(x8)
c.mv x16, x17
li x9, 2415919067
fsd f14, 10(x9)
csrrs x17, fflags, x0
li x8, 2415919036
flw f13, 9(x8)
csrrs x15, fflags, x0
sh1add.uw x19, x14, x14
fcvt.d.wu f19, x19
csrrs x15, fflags, x0
li x11, 2415919056
flw f13, 7(x11)
csrrs x16, fflags, x0
li x10, 2415919052
ld x19, 5(x10)
li x12, 2415919057
lh x20, 2(x12)
binv x17, x16, x16
fcvt.s.lu f17, x13, dyn
csrrs x20, fflags, x0
subw x17, x15, x15
fcvt.w.s x14, f13, rmm
csrrs x18, fflags, x0
or x13, x17, x16
fmul.s f15, f15, f19, rmm
csrrs x17, fflags, x0
fsgnjx.s f16, f20, f16
csrrs x17, fflags, x0
fcvt.w.d x14, f19, rdn
csrrs x15, fflags, x0
fdiv.d f18, f18, f14, rmm
csrrs x14, fflags, x0
li x2, 2415919061
c.lwsp x20, 4(sp)
sub x17, x13, x19
addi x17, x20, 718
mulhsu x19, x19, x19
fsqrt.s f19, f13, dyn
csrrs x20, fflags, x0
li x11, 2415919049
amoswap.w.aq x19, x18, (x11)
mulhsu x16, x13, x19
li x8, 2415919066
lw x15, 16(x8)
fli.d f19, 0.5
csrrs x13, fflags, x0
fsgnjx.s f14, f17, f18
csrrs x15, fflags, x0
srli x16, x14, 27
csrrwi x18, dpc, 20
fmax.d f17, f18, f19
csrrs x16, fflags, x0
froundnx.d f14, f15, rmm
csrrs x19, fflags, x0
li x9, 2415919035
amoswap.d.aq x18, x16, (x9)
c.li x18, -30
c.ebreak
fmsub.s f17, f16, f17, f13, rdn
csrrs x16, fflags, x0
li x9, 2415919048
amoadd.w.rl x13, x13, (x9)
li x12, 2415919068
fsw f19, 11(x12)
csrrs x16, fflags, x0
srli x20, x19, 60
addi x13, x20, 1565
c.lui x16, 0xfffff
fle.s x17, f19, f15
csrrs x14, fflags, x0
fcvt.d.wu f16, x15
csrrs x19, fflags, x0
fcvt.s.l f19, x13, rdn
csrrs x13, fflags, x0
fcvt.s.lu f20, x15, rmm
csrrs x20, fflags, x0
fcvt.s.wu f19, x18, rmm
csrrs x14, fflags, x0
c.and x14, x15
li x10, 2415919071
sb x13, 3(x10)
fence.i
fcvt.d.lu f20, x15, rne
csrrs x16, fflags, x0
andi x13, x18, 827
li x12, 2415919065
amoadd.d.aq x13, x16, (x12)
fsgnjn.d f14, f16, f20
csrrs x18, fflags, x0
zext.h x13, x19
li x10, 2415919039
lh x16, 5(x10)
fleq.d x15, f19, f19
csrrs x18, fflags, x0
li x2, 2415919047
c.sdsp x17, 0(sp)
fdiv.s f15, f20, f14, rup
csrrs x19, fflags, x0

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