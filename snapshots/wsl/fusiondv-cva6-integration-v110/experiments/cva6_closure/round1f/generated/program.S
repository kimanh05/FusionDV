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

    # Relax PMP: one NAPOT entry covers the full address space to allow S-mode fetch/load/store
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1f             # R|W|X | A=NAPOT
    csrw    pmpcfg0, t0

    j       user_code

user_code:
li x13, 0x38b5c7ec4250d759
li x14, 0x8c4fb3cf70cae887
li x15, 0xb5b1f0ec7ad33d99
li x16, 0xf3fa477aaa48714d
li x17, 0xa1f4f99a4ea4e27d
li x18, 0xf66cd7b006e6ca85
li x19, 0x22b430c29fedac0b
li x20, 0x8657759faa914671
li x8, 0x9d075482c37874a9
fmv.d.x f13, x8
li x8, 0xd78f3c14fd230caa
fmv.d.x f14, x8
li x8, 0x113f1e64ddaf32ea
fmv.d.x f15, x8
li x8, 0x44206d0782fedd15
fmv.d.x f16, x8
li x8, 0x722ef015c3994b58
fmv.d.x f17, x8
li x8, 0x3741ca7ad023c7d8
fmv.d.x f18, x8
li x8, 0x354ee01427b69e58
fmv.d.x f19, x8
li x8, 0xa40c38b6309f5855
fmv.d.x f20, x8
vsetvli x9, x0, e64, m1
li x8, 0x6e5a492d6bb41e2f
vmv.v.x v13, x8
li x8, 0xba04d98888ebe974
vmv.v.x v14, x8
li x8, 0x836d9f810c97b6f
vmv.v.x v15, x8
li x8, 0x3484b74624263cf3
vmv.v.x v16, x8
li x8, 0x41f5284f085aa084
vmv.v.x v17, x8
li x8, 0x1cb4732f27248f88
vmv.v.x v18, x8
li x8, 0xaa83f6e235850679
vmv.v.x v19, x8
li x8, 0xbdc9da2b554f45a2
vmv.v.x v20, x8
li x9, 0x8fffffb8
li x10, 0xe549fd02c1dbce9b
sd x10, 0(x9)
li x10, 0xc81a5ca69c57ce4f
sd x10, 8(x9)
li x10, 0xd4e9c2d446c6d32c
sd x10, 16(x9)
li x10, 0xc1cf7c2e3389795b
sd x10, 24(x9)
li x10, 0x925f0a846e889e60
sd x10, 32(x9)
li x10, 0x2506f142fa9c4790
sd x10, 40(x9)
li x10, 0x41a539b2e70a9049
sd x10, 48(x9)
li x10, 0x49df04e730ca411f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919060
sh x14, 4(x8)
li x12, 2415919072
flw f19, 13(x12)
csrrs x20, fflags, x0
cpop x16, x16
vgmul.vv v17, v14
froundnx.d f16, f16, dyn
csrrs x13, fflags, x0
clmulr x14, x16, x17
c.addi x20, 6
sh2add x17, x15, x15
fcvt.bf16.s f17, f14, dyn
csrrs x17, fflags, x0
vsha2ch.vv v19, v15, v15
li x11, 2415919044
amoand.b.rl x20, x18, (x11)
lpad 0
fdiv.s f14, f19, f19, rtz
csrrs x15, fflags, x0
lpad 0
fence.i
sha512sum1 x20, x16
bexti x16, x15, 24
c.zext.h x13
c.slli x15, 56
fadd.d f18, f19, f17, rne
csrrs x20, fflags, x0
froundnx.h f14, f13, rdn
csrrs x13, fflags, x0
fsgnj.d f16, f20, f18
csrrs x15, fflags, x0
fsgnj.s f14, f18, f15
csrrs x16, fflags, x0
li x10, 2415919047
vlsseg4e16.v v13, (x10), x20
vsm3c.vi v14, v13, 31
li x9, 2415919066
vluxseg3ei64.v v19, (x9), v13, v0.t
aes64ks1i x13, x14, 10
and x15, x15, x17
zext.h x17, x19
li x8, 2415919058
amocas.d.aq x16, x16, (x8)
fmax.s f15, f13, f15
csrrs x16, fflags, x0
li x8, 2415919071
amomaxu.b.aq x19, x19, (x8)
li x10, 2415919051
amoswap.h.aqrl x16, x17, (x10)
vgmul.vv v17, v19
li x8, 2415919046
amoxor.d.aq x19, x16, (x8)
fmax.h f17, f19, f13
csrrs x18, fflags, x0
li x10, 2415919062
lhu x13, 7(x10)
sll x13, x18, x14
xperm4 x13, x19, x20
remuw x17, x14, x19
li x11, 2415919041
c.lh x15, 0(x11)
vsm3me.vv v19, v17, v17
c.slli x15, 17
li x2, 2415919046
c.fldsp f19, 16(sp)
csrrs x13, fflags, x0
li x9, 2415919063
hsv.w x16, 0(x9)
cpop x18, x18
sha512sig0 x16, x14
vand.vi v14, v16, 11, v0.t
maxu x16, x20, x17
fclass.d x19, f20
csrrs x19, fflags, x0
c.li x16, 9
minu x18, x15, x17
li x12, 2415919040
vlseg6e8.v v18, (x12), v0.t
vfsgnj.vv v13, v16, v13
and x13, x17, x13
li x12, 2415919060
cbo.zero (x12)
c.nop
fcvt.s.lu f17, x18, dyn
csrrs x16, fflags, x0
fmax.h f14, f18, f16
csrrs x13, fflags, x0
vfwcvtbf16.f.f.v v20, v16, v0.t
li x10, 2415919061
vsoxseg5ei32.v v15, (x10), v19
bext x18, x17, x14
czero.nez x15, x16, x14
li x8, 2415919047
amominu.d x14, x20, (x8)
li x10, 2415919051
c.ld x14, 0(x10)
clmulh x16, x16, x16
li x9, 2415919042
c.sw x13, 16(x9)
vfwmaccbf16.vf v13, f16, v13
csrrs x19, fflags, x0
li x8, 2415919049
vl1re16.v v15, (x8)
remu x16, x15, x15
lpad 0
vfwmaccbf16.vf v13, f13, v16
csrrs x14, fflags, x0
sext.h x16, x16
clzw x15, x13
fmaxm.s f13, f17, f16
csrrs x15, fflags, x0
vaesef.vv v18, v16
li x10, 2415919042
vsseg6e64.v v20, (x10)
vsha2ch.vv v14, v20, v18
maxu x19, x17, x15
maxu x17, x15, x14
zext.h x18, x17
xperm8 x14, x16, x19
aes64esm x19, x19, x13
slliw x17, x19, 11
li x11, 2415919056
ld x16, 2(x11)
li x8, 2415919057
amomax.b.aq x15, x15, (x8)
li x12, 2415919036
vluxseg2ei8.v v19, (x12), v13
fence.i
li x9, 2415919071
vsseg2e16.v v19, (x9)
fsgnjx.d f14, f16, f18
csrrs x15, fflags, x0
vmadd.vx v19, x18, v17, v0.t
li x11, 2415919068
vssseg6e8.v v20, (x11), x14
vclmulh.vv v13, v15, v18, v0.t
vclmul.vx v17, v19, x14
fence.i
c.addiw x14, -9
li x9, 2415919067
vloxseg5ei16.v v20, (x9), v15
li x11, 2415919037
amoadd.d x14, x15, (x11)
rol x17, x13, x13
fcvt.wu.h x17, f15, dyn
csrrs x15, fflags, x0
li x11, 2415919045
vsuxseg3ei16.v v18, (x11), v13
aes64ks1i x17, x17, 6
srl x18, x13, x14
fmsub.s f19, f15, f14, f20, dyn
csrrs x15, fflags, x0
li x9, 2415919037
amomaxu.b x14, x20, (x9)
add x13, x17, x16
aes64ds x17, x19, x18
sha512sum0 x17, x15
li x10, 2415919062
amoswap.b x16, x13, (x10)
divuw x14, x15, x20
vaesef.vs v20, v17
bext x17, x15, x17
remu x15, x20, x15
vaesdm.vs v13, v17
sh1add.uw x14, x14, x19
vwsll.vv v20, v15, v13
fsqrt.s f19, f17, rup
csrrs x16, fflags, x0
srlw x19, x15, x18
bext x18, x13, x14
fcvt.w.h x20, f19, rtz
csrrs x19, fflags, x0
fence.i
li x8, 2415919072
vsseg5e32.v v13, (x8), v0.t
c.srli x13, 24
aes64ks2 x20, x20, x18
fence.i
li x10, 2415919045
amocas.w x18, x16, (x10)
li x9, 2415919038
vlseg4e32ff.v v19, (x9)
fcvt.h.lu f16, x13, rdn
csrrs x14, fflags, x0
fmul.h f14, f14, f15, rne
csrrs x14, fflags, x0
fsqrt.s f15, f18, rdn
csrrs x13, fflags, x0
fcvt.s.w f15, x16, rup
csrrs x15, fflags, x0
fadd.h f15, f13, f19, rmm
csrrs x19, fflags, x0
fnmsub.h f18, f15, f17, f13, rdn
csrrs x20, fflags, x0
fmaxm.d f16, f14, f13
csrrs x16, fflags, x0
vbrev.v v19, v13, v0.t
li x11, 2415919051
vssseg7e32.v v20, (x11), x13, v0.t
aes64dsm x18, x14, x15
li x10, 2415919056
amoswap.h.aqrl x18, x20, (x10)
fround.d f17, f14, rup
csrrs x13, fflags, x0
fsgnjn.s f18, f14, f16
csrrs x14, fflags, x0
li x9, 2415919055
amoswap.d x16, x16, (x9)
fltq.h x17, f18, f18
csrrs x17, fflags, x0
li x12, 2415919067
hsv.b x15, 0(x12)
vaesdm.vv v15, v19
fltq.d x13, f15, f13
csrrs x20, fflags, x0
binv x18, x20, x20
vredsum.vs v18, v19, v17, v0.t
ctzw x20, x16
li x11, 2415919072
amomin.d.aq x13, x17, (x11)
fmin.s f19, f14, f18
csrrs x17, fflags, x0
fence r, w
czero.eqz x19, x13, x19
li x2, 2415919050
c.lwsp x14, 0(sp)
vmv1r.v v20, v17
li x10, 2415919066
amomin.d.aq x16, x19, (x10)
mulw x13, x15, x17
li x10, 2415919045
amoswap.b.aqrl x13, x15, (x10)
addiw x15, x18, 1948
addi x17, x15, 1591
li x10, 2415919042
amomax.d.aqrl x14, x13, (x10)
li x12, 2415919047
vssseg2e16.v v20, (x12), x13, v0.t
vsm3me.vv v15, v17, v13
fcvt.s.l f18, x15, rdn
csrrs x17, fflags, x0
li x10, 2415919038
vsseg7e64.v v16, (x10)
vsha2cl.vv v14, v17, v20
fsgnjn.d f14, f13, f19
csrrs x20, fflags, x0
fcvt.bf16.s f15, f18, rne
csrrs x15, fflags, x0
li x11, 2415919053
amocas.d.rl x18, x18, (x11)
fadd.d f15, f14, f16, rne
csrrs x18, fflags, x0
li x10, 2415919034
c.fld f15, 0(x10)
csrrs x16, fflags, x0
vgmul.vv v20, v13
vclz.v v14, v16
aes64ks2 x16, x18, x14
li x11, 2415919067
amoadd.d.aq x19, x14, (x11)
fcvt.s.bf16 f15, f18
csrrs x16, fflags, x0
fmv.x.d x19, f17
csrrs x17, fflags, x0
vfwmaccbf16.vv v13, v18, v16, v0.t
czero.nez x15, x20, x14
li x11, 2415919052
amocas.w x19, x19, (x11)
li x8, 2415919063
vluxseg2ei16.v v13, (x8), v16, v0.t
mop.rr.4 x13, x16, x14
lpad 0
orn x17, x14, x19
vfrsqrt7.v v15, v13
li x12, 2415919063
hlv.b x19, 0(x12)
li x10, 2415919059
vlseg7e64.v v15, (x10)
aes64im x13, x18
c.mv x19, x19
vaeskf2.vi v18, v16, 28
sm3p0 x16, x16
ctzw x19, x14
li x9, 2415919052
hlv.d x15, 0(x9)
add.uw x15, x14, x13
fcvt.s.bf16 f19, f15
csrrs x13, fflags, x0
li x12, 2415919060
amocas.d.aqrl x18, x20, (x12)
sha256sig0 x19, x19
li x10, 2415919065
amocas.w.aq x20, x13, (x10)
vfncvtbf16.f.f.w v19, v18, v0.t
li x9, 2415919042
vluxseg2ei32.v v16, (x9), v20, v0.t
orc.b x17, x18
mulhsu x13, x20, x13
c.srli x13, 39
li x10, 2415919050
hlvx.wu x16, 0(x10)
li x10, 2415919072
amocas.q.aqrl x14, x14, (x10)
divw x18, x20, x19
cpop x20, x14
sh3add.uw x18, x16, x14
vsm4r.vv v15, v18
li x9, 2415919068
fsh f13, 5(x9)
csrrs x14, fflags, x0
bclr x18, x14, x15
vclmul.vx v14, v17, x16, v0.t
vaesem.vv v18, v20
aes64ds x20, x16, x18
sm4ks x13, x19, x19, 0
li x8, 2415919059
vlseg4e32.v v15, (x8), v0.t
vrem.vv v20, v20, v16
c.slli x15, 2
fnmsub.d f14, f14, f16, f13, rtz
csrrs x15, fflags, x0
vfwmaccbf16.vv v16, v17, v20
li x11, 2415919045
amoswap.w x16, x16, (x11)
vfncvt.rtz.xu.f.w v17, v19
vwsll.vi v20, v20, 25, v0.t
c.ebreak
lpad 0
li x9, 2415919052
amoand.w x19, x17, (x9)
vclmulh.vv v19, v15, v17
li x12, 2415919064
hlv.w x20, 0(x12)
sllw x17, x18, x13
c.lui x18, 0x1a
vmsne.vx v15, v14, x15, v0.t
srliw x18, x17, 4
vwsub.vx v13, v14, x16
li x12, 2415919038
fsh f16, 7(x12)
csrrs x13, fflags, x0
c.addi16sp sp, 16
fnmsub.h f16, f17, f17, f20, rne
csrrs x19, fflags, x0
froundnx.s f16, f16, dyn
csrrs x13, fflags, x0
c.zext.h x14
aes64es x20, x16, x13
slli x18, x17, 3
slt x13, x18, x19
addw x16, x13, x16
c.not x14
slliw x16, x20, 23
vmsne.vi v16, v18, -11, v0.t
vfncvt.rod.f.f.w v13, v17, v0.t
vfncvtbf16.f.f.w v20, v18
fmv.w.x f18, x19
csrrs x20, fflags, x0
vclmul.vv v14, v20, v20, v0.t
li x8, 2415919048
ld x14, 0(x8)
vmadc.vi v14, v15, -9
vsm4k.vi v20, v19, 4
vfwcvtbf16.f.f.v v16, v19, v0.t
li x9, 2415919063
amocas.d.aq x14, x14, (x9)
vghsh.vv v18, v17, v18
vfwadd.vv v13, v13, v15, v0.t
sraw x19, x14, x18
fcvt.s.bf16 f14, f17
csrrs x20, fflags, x0
fcvt.l.d x20, f16, rdn
csrrs x17, fflags, x0
fcvt.lu.s x17, f14, dyn
csrrs x13, fflags, x0
vrol.vx v19, v19, x14, v0.t
vsll.vi v17, v14, 29
addw x17, x14, x16
fdiv.d f13, f13, f19, dyn
csrrs x19, fflags, x0
vsha2ch.vv v20, v18, v18
fmul.d f18, f20, f15, dyn
csrrs x16, fflags, x0
sha512sum0 x13, x19
slt x20, x18, x17
vror.vv v15, v18, v14, v0.t
fsgnj.h f15, f18, f20
csrrs x16, fflags, x0
sub x14, x13, x17
vrol.vv v15, v18, v16, v0.t
li x11, 2415919058
vssseg2e8.v v14, (x11), x14
li x10, 2415919040
vsoxseg4ei16.v v19, (x10), v20
li x12, 2415919037
amoxor.w x20, x19, (x12)
li x10, 2415919059
amoor.b x19, x14, (x10)
andn x19, x14, x18
li x11, 2415919070
vsseg6e64.v v18, (x11)
vfsqrt.v v19, v16, v0.t
rol x13, x13, x14
li x10, 2415919052
vsoxseg5ei64.v v15, (x10), v13
mop.r.23 x16, x16
feq.d x14, f18, f19
csrrs x19, fflags, x0
c.xor x15, x15
clmulr x13, x19, x14
slt x15, x17, x13
li x8, 2415919071
cbo.zero (x8)
li x2, 2415919041
c.fsdsp f14, 16(sp)
csrrs x18, fflags, x0
vzext.vf2 v15, v16
aes64ks2 x18, x15, x16
vghsh.vv v18, v14, v14
divu x17, x17, x20
vwmacc.vv v20, v14, v15
vsha2ms.vv v19, v14, v20
c.lui x14, 0xfffe2
fmax.s f16, f19, f16
csrrs x13, fflags, x0
vfnmsub.vf v18, f20, v17
csrrs x15, fflags, x0
mulhu x18, x19, x15
fsgnjn.s f16, f14, f16
csrrs x13, fflags, x0
sha512sig0 x16, x20
aes64ks1i x17, x15, 2
fmin.h f18, f13, f14
csrrs x17, fflags, x0
vrol.vx v13, v17, x14, v0.t
fcvt.h.lu f15, x13, rtz
csrrs x13, fflags, x0
fmadd.s f15, f14, f17, f16, rtz
csrrs x17, fflags, x0
fmin.h f17, f19, f17
csrrs x16, fflags, x0
czero.eqz x19, x19, x19
vaesz.vs v20, v15
fltq.s x18, f17, f17
csrrs x19, fflags, x0
li x12, 2415919033
c.sb x15, 3(x12)
li x9, 2415919069
cbo.flush (x9)
maxu x16, x14, x13
max x14, x19, x19
fle.s x19, f18, f17
csrrs x16, fflags, x0
divw x16, x15, x20
clmulh x14, x20, x18
li x8, 2415919051
amoxor.w.rl x19, x19, (x8)
vaesdm.vv v18, v14
vwsll.vi v16, v17, 17
rev8 x17, x16
fnmadd.h f20, f16, f19, f16, rup
csrrs x20, fflags, x0
fmsub.h f17, f20, f15, f19, rmm
csrrs x16, fflags, x0
aes64ks1i x15, x17, 2
li x12, 2415919039
vlseg6e64ff.v v17, (x12)
remu x14, x17, x19
li x11, 2415919032
fsh f13, 16(x11)
csrrs x17, fflags, x0
czero.nez x19, x20, x19
vsm4r.vv v20, v17
vfwcvtbf16.f.f.v v20, v14, v0.t
aes64ks1i x16, x19, 7
fmaxm.d f20, f16, f18
csrrs x14, fflags, x0
remw x17, x14, x20
li x8, 2415919068
vluxseg6ei32.v v19, (x8), v14
li x12, 2415919061
vloxseg7ei64.v v20, (x12), v19
fmv.x.h x14, f14
csrrs x13, fflags, x0
mop.r.27 x15, x14
li x9, 2415919067
amomaxu.h.aq x14, x17, (x9)
fcvt.d.w f20, x19
csrrs x20, fflags, x0
li x10, 2415919035
c.fld f14, 0(x10)
csrrs x15, fflags, x0
fnmadd.h f15, f14, f16, f13, dyn
csrrs x19, fflags, x0
vghsh.vv v18, v17, v16
csrrwi x14, dpc, 1
slli x14, x13, 63
mop.r.27 x16, x20
li x10, 2415919070
hlv.wu x13, 0(x10)
fcvt.d.l f20, x16, dyn
csrrs x20, fflags, x0
vfwmaccbf16.vf v17, f16, v14
csrrs x15, fflags, x0
li x10, 2415919044
amomax.h x19, x20, (x10)
add.uw x15, x15, x19
li x8, 2415919057
amoadd.h.rl x14, x19, (x8)
froundnx.s f20, f16, rtz
csrrs x20, fflags, x0
vghsh.vv v17, v13, v19
li x10, 2415919068
hlv.h x20, 0(x10)
vrev8.v v15, v19, v0.t
li x8, 2415919047
c.fsd f14, 16(x8)
csrrs x14, fflags, x0
fmv.w.x f15, x19
csrrs x15, fflags, x0
vaeskf1.vi v13, v14, 14
min x19, x18, x18
vfwmaccbf16.vf v15, f18, v18, v0.t
csrrs x19, fflags, x0
sllw x17, x13, x15
li x8, 2415919047
sh x19, 13(x8)
li x11, 2415919069
amoswap.h x20, x16, (x11)
c.slli x16, 58
froundnx.h f19, f18, rne
csrrs x16, fflags, x0
li x9, 2415919036
cbo.zero (x9)
fence.i
aes64dsm x18, x17, x13
vfwmaccbf16.vv v19, v19, v19
mulhsu x13, x13, x13
fcvt.lu.d x17, f20, dyn
csrrs x13, fflags, x0
c.addw x14, x14
li x10, 2415919042
vloxseg5ei8.v v16, (x10), v20
xperm8 x13, x18, x20
fcvt.wu.h x20, f15, dyn
csrrs x20, fflags, x0
li x11, 2415919066
amoand.h.aqrl x20, x13, (x11)
vror.vi v20, v15, 26, v0.t
aes64ks1i x15, x16, 8
vrev8.v v20, v19
vclz.v v18, v13, v0.t
fmadd.s f20, f15, f13, f16, rne
csrrs x17, fflags, x0
xperm8 x13, x18, x20
fround.s f17, f17, dyn
csrrs x18, fflags, x0
li x8, 2415919047
amomax.h.rl x14, x17, (x8)
li x8, 2415919042
amomaxu.w.aq x15, x14, (x8)
sra x17, x13, x20
li x9, 2415919050
sd x16, 10(x9)
slli.uw x14, x17, 56
li x9, 2415919037
vsoxseg8ei64.v v14, (x9), v17, v0.t
li x9, 2415919071
vluxseg3ei64.v v13, (x9), v15, v0.t
li x10, 2415919034
fsd f20, 12(x10)
csrrs x19, fflags, x0
vsha2ch.vv v17, v18, v14
li x10, 2415919067
amomin.d.aq x13, x13, (x10)
vaesdm.vs v19, v15
li x11, 2415919033
vloxseg8ei16.v v17, (x11), v18
vmfne.vv v17, v18, v18, v0.t
li x8, 2415919056
vluxseg6ei16.v v19, (x8), v18
li x2, 2415919069
c.fldsp f14, 0(sp)
csrrs x17, fflags, x0
li x12, 2415919049
amomin.d.rl x18, x19, (x12)
li x12, 2415919051
vsuxseg5ei16.v v17, (x12), v13
li x9, 2415919070
vlseg5e16ff.v v16, (x9)
li x12, 2415919046
vluxseg3ei32.v v15, (x12), v16, v0.t
fence.i
czero.eqz x14, x14, x13
xperm8 x19, x17, x20
fround.d f14, f16, rup
csrrs x19, fflags, x0
li x10, 2415919045
c.ld x14, 16(x10)
ctz x19, x14
sm4ks x15, x17, x19, 1
sm3p0 x17, x13
fence.tso
rol x13, x16, x19
fcvt.s.bf16 f18, f16
csrrs x20, fflags, x0
li x9, 2415919039
c.lw x13, 4(x9)
vandn.vv v20, v15, v13, v0.t
flt.s x17, f20, f15
csrrs x17, fflags, x0
fsub.d f17, f16, f16, dyn
csrrs x17, fflags, x0
fcvt.d.h f15, f14
csrrs x16, fflags, x0
vfmsub.vv v13, v17, v15, v0.t
vror.vi v16, v15, 39
li x9, 2415919042
amominu.b.rl x20, x14, (x9)
vfcvt.f.x.v v14, v20
li x10, 2415919034
fsh f18, 3(x10)
csrrs x15, fflags, x0
c.slli x16, 63
czero.nez x20, x20, x16
li x11, 2415919045
vsseg8e8.v v14, (x11)
clmulr x20, x13, x16
li x9, 2415919051
amomax.b.rl x13, x16, (x9)
c.srli x15, 4
li x2, 2415919069
c.lwsp x13, 12(sp)
vsha2cl.vv v14, v19, v15
vwsll.vv v17, v17, v13, v0.t
li x12, 2415919058
amominu.w.aq x19, x13, (x12)
li x11, 2415919049
c.lhu x14, 0(x11)
fcvt.s.d f16, f13, rmm
csrrs x16, fflags, x0
fcvt.s.bf16 f20, f14
csrrs x13, fflags, x0
li x8, 2415919041
vluxseg5ei64.v v14, (x8), v17
fsqrt.h f14, f15, dyn
csrrs x13, fflags, x0
lpad 0
mulw x18, x13, x14
li x10, 2415919072
cbo.zero (x10)
addi x14, x16, -1726
sha256sum1 x13, x17
fclass.s x15, f15
csrrs x13, fflags, x0
c.slli x13, 40
fli.s f16, 0.375
csrrs x19, fflags, x0
fround.s f14, f14, rne
csrrs x19, fflags, x0
aes64im x16, x19
li x8, 2415919050
hlv.h x15, 0(x8)
fclass.s x15, f17
csrrs x19, fflags, x0
xperm4 x18, x14, x15
fcvt.s.h f18, f20
csrrs x14, fflags, x0
feq.d x18, f15, f15
csrrs x14, fflags, x0
sha512sig1 x20, x18
pack x16, x14, x13
li x8, 2415919052
vssseg7e32.v v16, (x8), x19
clmulh x18, x14, x15
li x11, 2415919052
vsseg6e16.v v14, (x11)
li x12, 2415919047
c.fsd f14, 16(x12)
csrrs x15, fflags, x0
li x9, 2415919063
fld f18, 8(x9)
csrrs x16, fflags, x0
vfwcvtbf16.f.f.v v18, v13, v0.t
c.addi x19, -15
xperm8 x19, x18, x20
fcvt.h.lu f16, x20, rup
csrrs x15, fflags, x0
or x19, x14, x14
fcvt.h.d f13, f14, rmm
csrrs x20, fflags, x0
vwmulsu.vv v20, v16, v15
vandn.vv v17, v19, v16, v0.t
vsm3me.vv v17, v13, v17
fclass.s x16, f20
csrrs x14, fflags, x0
li x2, 2415919044
c.swsp x16, 0(sp)
vfwmaccbf16.vv v15, v18, v13, v0.t
li x9, 2415919057
hsv.b x17, 0(x9)
zext.h x17, x15
bexti x19, x15, 49
li x8, 2415919037
cbo.flush (x8)
clmulr x15, x16, x17
li x10, 2415919055
hlv.b x17, 0(x10)
vaeskf1.vi v15, v16, 23
vclmulh.vv v17, v20, v17, v0.t
add.uw x14, x17, x15
fmadd.d f15, f19, f13, f17, dyn
csrrs x14, fflags, x0
mulh x16, x18, x14
fsgnjn.h f13, f19, f18
csrrs x15, fflags, x0
vghsh.vv v15, v17, v19
clmulr x18, x17, x13
vnclip.wx v13, v17, x18, v0.t
li x11, 2415919046
flw f17, 14(x11)
csrrs x20, fflags, x0
c.xor x13, x14
fence.i
li x11, 2415919062
amoor.h.aq x19, x16, (x11)
ctzw x17, x20
aes64im x18, x13
vaesef.vv v13, v14
fminm.s f15, f20, f18
csrrs x14, fflags, x0
froundnx.s f14, f17, rtz
csrrs x13, fflags, x0
packw x18, x15, x18
czero.nez x13, x17, x16
vsm4r.vs v19, v17
li x9, 2415919064
amomaxu.d.rl x19, x19, (x9)
xperm8 x20, x14, x14
li x2, 2415919062
c.lwsp x20, 4(sp)
fadd.d f13, f14, f16, rmm
csrrs x14, fflags, x0
brev8 x17, x17
fleq.s x19, f13, f13
csrrs x17, fflags, x0
vmandn.mm v15, v16, v16
li x8, 2415919051
cbo.zero (x8)
fcvt.d.lu f19, x14, rdn
csrrs x15, fflags, x0
vaeskf1.vi v19, v16, 25
c.or x14, x15
li x12, 2415919035
sd x20, 2(x12)
vfwmaccbf16.vv v15, v17, v13
aes64ks1i x18, x18, 2
slti x20, x14, 1672
sm4ks x15, x15, x20, 2
lpad 0
li x12, 2415919053
cbo.clean (x12)
sm3p0 x18, x20
xor x13, x13, x20
li x12, 2415919034
amominu.d.aqrl x16, x15, (x12)
li x12, 2415919050
c.lhu x13, 0(x12)
maxu x14, x19, x13
mop.rr.0 x19, x18, x15
fmul.h f14, f18, f13, dyn
csrrs x20, fflags, x0
fcvt.s.wu f14, x20, dyn
csrrs x17, fflags, x0
vaesdm.vv v14, v13
fcvtmod.w.d x16, f19, rtz
csrrs x18, fflags, x0
li x9, 2415919069
amomin.d.aq x17, x17, (x9)
remu x13, x19, x17
sh1add x19, x18, x13
c.zext.w x15
and x17, x16, x16
li x9, 2415919055
amoxor.d.rl x19, x14, (x9)
li x11, 2415919059
vsse64.v v16, (x11), x14, v0.t
li x11, 2415919043
cbo.inval (x11)
srli x20, x17, 52
li x9, 2415919033
amomax.b x13, x13, (x9)
li x10, 2415919057
c.fld f15, 0(x10)
csrrs x20, fflags, x0
vrol.vx v18, v14, x13
vfncvtbf16.f.f.w v14, v16, v0.t
vmsne.vv v13, v14, v18
fmaxm.d f19, f13, f15
csrrs x17, fflags, x0
sh2add x19, x17, x14
vadc.vim v19, v18, 15, v0
vfncvtbf16.f.f.w v20, v15, v0.t
c.addi x17, 26
li x11, 2415919053
vlseg6e8.v v19, (x11), v0.t
fmul.d f13, f19, f16, rne
csrrs x17, fflags, x0
li x9, 2415919059
fsh f19, 0(x9)
csrrs x20, fflags, x0
li x12, 2415919041
cbo.flush (x12)
sra x18, x15, x19
vsha2ch.vv v16, v13, v13
flt.d x16, f16, f15
csrrs x17, fflags, x0
c.ebreak
fsgnjn.h f16, f20, f20
csrrs x13, fflags, x0
vfwcvtbf16.f.f.v v15, v15
mop.rr.2 x14, x20, x13
fence.tso
fcvt.s.bf16 f20, f16
csrrs x14, fflags, x0
li x10, 2415919035
vluxseg6ei8.v v13, (x10), v17
fcvtmod.w.d x13, f17, rtz
csrrs x20, fflags, x0
vslidedown.vx v13, v14, x16
li x11, 2415919062
c.lhu x14, 0(x11)
li x8, 2415919045
vsuxseg8ei16.v v16, (x8), v15, v0.t
vnmsac.vx v16, x15, v13, v0.t
li x12, 2415919064
cbo.zero (x12)
vsha2cl.vv v19, v14, v15
li x8, 2415919047
vsoxseg7ei32.v v20, (x8), v16, v0.t
vmulh.vv v13, v20, v20, v0.t
sraiw x16, x15, 22
vclz.v v15, v16, v0.t
andn x14, x14, x19
sext.b x13, x15
li x2, 2415919047
c.sdsp x15, 16(sp)
li x9, 2415919059
c.ld x13, 8(x9)
fmsub.h f15, f20, f18, f20, rtz
csrrs x16, fflags, x0
fmaxm.d f13, f13, f14
csrrs x20, fflags, x0
vfwmaccbf16.vf v16, f14, v13
csrrs x15, fflags, x0
vwadd.wv v18, v20, v15
rol x19, x18, x16
fnmadd.s f13, f20, f16, f13, dyn
csrrs x13, fflags, x0
fcvt.h.wu f19, x19, rup
csrrs x13, fflags, x0
li x8, 2415919047
amoswap.d.aqrl x13, x18, (x8)
lpad 0
vfwcvtbf16.f.f.v v15, v20
vcpop.v v20, v17
li x8, 2415919060
amocas.d.aq x20, x18, (x8)
remw x16, x20, x15
sh3add.uw x20, x18, x14
fminm.d f14, f14, f16
csrrs x16, fflags, x0
li x8, 2415919051
fld f13, 6(x8)
csrrs x19, fflags, x0
li x10, 2415919051
amomin.h x16, x20, (x10)
c.li x17, 31
lpad 0
li x10, 2415919058
amomax.b.aq x13, x17, (x10)
xperm4 x13, x16, x18
vghsh.vv v16, v15, v13
mop.r.22 x16, x19
li x8, 2415919072
lw x13, 8(x8)
div x15, x13, x14
rem x16, x19, x20
fmsub.s f16, f13, f16, f20, dyn
csrrs x13, fflags, x0
li x11, 2415919042
c.sh x15, 0(x11)
fcvt.d.h f20, f15
csrrs x14, fflags, x0
vfwmacc.vf v19, f18, v19, v0.t
csrrs x17, fflags, x0
li x11, 2415919038
amoswap.w.aqrl x13, x18, (x11)
fsgnj.s f16, f17, f14
csrrs x18, fflags, x0
c.mv x17, x15
li x9, 2415919047
vlse64.v v18, (x9), x14, v0.t
fle.d x20, f17, f13
csrrs x20, fflags, x0
vaesdm.vv v19, v16
li x8, 2415919034
cbo.zero (x8)
li x8, 2415919063
flh f16, 7(x8)
csrrs x16, fflags, x0
fdiv.d f19, f14, f17, rmm
csrrs x14, fflags, x0
fclass.s x18, f15
csrrs x20, fflags, x0
mulhsu x18, x17, x15
xperm8 x20, x19, x17
vfncvt.rtz.x.f.w v18, v20
fmsub.s f20, f19, f18, f19, rne
csrrs x17, fflags, x0
fsqrt.h f20, f14, rmm
csrrs x18, fflags, x0
vwadd.vv v16, v14, v13
li x9, 2415919036
cbo.zero (x9)
li x11, 2415919069
amoxor.b.aq x13, x17, (x11)
vwmacc.vx v18, x20, v20
li x9, 2415919041
cbo.zero (x9)
fmv.h.x f17, x17
csrrs x15, fflags, x0
fsgnjn.h f18, f14, f20
csrrs x18, fflags, x0
li x11, 2415919048
amominu.w.aqrl x14, x15, (x11)
li x11, 2415919041
vloxseg3ei8.v v17, (x11), v18
li x9, 2415919049
vs2r.v v14, 0(x9)
fminm.d f19, f14, f17
csrrs x14, fflags, x0
srliw x14, x13, 4
li x11, 2415919053
amoswap.d.rl x18, x14, (x11)
vmflt.vf v15, v18, f20, v0.t
csrrs x19, fflags, x0
bclr x19, x18, x19
clmulh x20, x13, x17
vfsgnjn.vv v13, v20, v19, v0.t
binvi x17, x15, 57
fminm.s f18, f13, f15
csrrs x13, fflags, x0
vandn.vx v18, v13, x18, v0.t
fsgnjx.h f14, f17, f13
csrrs x20, fflags, x0
mop.rr.1 x16, x19, x13
fcvt.lu.d x17, f15, rup
csrrs x19, fflags, x0
addi x18, x20, -1399
li x8, 2415919062
amomax.h x20, x20, (x8)
fmul.h f20, f13, f16, rdn
csrrs x15, fflags, x0
fcvt.h.wu f19, x15, rne
csrrs x15, fflags, x0
vwsll.vx v14, v17, x18, v0.t
li x11, 2415919047
amoor.w.rl x19, x19, (x11)
aes64es x17, x17, x18
vrol.vv v17, v17, v14, v0.t
fminm.h f19, f18, f16
csrrs x16, fflags, x0
feq.s x14, f19, f15
csrrs x17, fflags, x0
packw x19, x16, x15
clzw x20, x20
li x9, 2415919059
vl8re8.v v17, (x9)
vsha2ms.vv v16, v16, v17
fmaxm.h f17, f20, f18
csrrs x19, fflags, x0
vmadd.vx v19, x15, v20, v0.t
li x9, 2415919034
vlsseg2e16.v v17, (x9), x16, v0.t
fcvt.d.wu f19, x20
csrrs x18, fflags, x0
li x2, 2415919044
c.swsp x17, 4(sp)
li x12, 2415919064
hlvx.hu x17, 0(x12)
vrem.vx v17, v20, x18
li x12, 2415919046
amocas.d x18, x20, (x12)
or x16, x14, x14
fcvt.s.wu f13, x16, rtz
csrrs x15, fflags, x0
clmulr x17, x19, x20
vslideup.vi v17, v16, 15, v0.t
li x11, 2415919034
vl4re16.v v20, (x11)
bset x18, x15, x15
fmadd.s f19, f13, f18, f15, rtz
csrrs x16, fflags, x0
froundnx.d f13, f17, dyn
csrrs x17, fflags, x0
li x10, 2415919061
amomin.h x16, x13, (x10)
vaesef.vv v20, v13
vfwmaccbf16.vv v14, v17, v16
fcvt.h.l f14, x17, rmm
csrrs x17, fflags, x0
fclass.h x19, f13
csrrs x18, fflags, x0
froundnx.d f14, f18, dyn
csrrs x14, fflags, x0
fcvt.lu.h x20, f20, dyn
csrrs x18, fflags, x0
fcvt.wu.d x20, f16, rtz
csrrs x18, fflags, x0
li x11, 2415919064
lhu x14, 10(x11)
vsha2ms.vv v14, v14, v17
froundnx.h f18, f17, rtz
csrrs x15, fflags, x0
fmax.d f18, f17, f20
csrrs x15, fflags, x0
vsha2cl.vv v13, v19, v13
sha256sum0 x15, x13
sh3add.uw x16, x19, x14
li x9, 2415919038
c.lw x13, 0(x9)
mop.rr.3 x18, x13, x20
vfmsac.vv v17, v16, v14
packh x14, x18, x18
mulhsu x14, x20, x19
vfwmsac.vf v16, f17, v19, v0.t
csrrs x18, fflags, x0
sha512sum0 x15, x13
vaesdm.vs v13, v19
li x10, 2415919047
amoswap.h.rl x20, x13, (x10)
vclmul.vx v18, v13, x13
xperm4 x13, x15, x18
fsgnj.d f14, f17, f20
csrrs x14, fflags, x0
fli.s f20, 0.75
csrrs x15, fflags, x0
rori x15, x18, 39
li x2, 2415919071
c.swsp x13, 4(sp)
roriw x20, x14, 16
xperm8 x14, x13, x13
feq.h x18, f19, f20
csrrs x13, fflags, x0
vandn.vv v20, v19, v14
li x11, 2415919046
c.sh x14, 0(x11)
vfwmaccbf16.vf v13, f18, v16
csrrs x14, fflags, x0
li x9, 2415919046
vluxseg7ei16.v v17, (x9), v14, v0.t
sh3add.uw x19, x16, x15
li x10, 2415919057
amomin.h x15, x20, (x10)
li x8, 2415919038
amoor.w x16, x16, (x8)
li x9, 2415919058
cbo.flush (x9)
fcvt.s.l f20, x14, rne
csrrs x20, fflags, x0
fsgnjx.s f18, f16, f16
csrrs x13, fflags, x0
zext.h x16, x19
fmsub.s f16, f15, f17, f19, dyn
csrrs x14, fflags, x0
clmulr x14, x18, x19
c.sub x14, x13
vwmul.vx v14, v14, x20, v0.t
fcvt.d.wu f15, x20
csrrs x18, fflags, x0
fnmsub.d f20, f16, f18, f17, rmm
csrrs x14, fflags, x0
fence.tso
li x11, 2415919062
amoand.h x16, x17, (x11)
xor x14, x14, x19
vfwcvt.rtz.x.f.v v19, v16
froundnx.h f15, f19, rtz
csrrs x14, fflags, x0
vror.vx v13, v15, x15, v0.t
li x9, 2415919059
amoor.h.aq x20, x16, (x9)
rolw x14, x19, x17
vwsubu.vx v13, v18, x20
c.mul x14, x15
cpopw x16, x20
fcvt.h.s f16, f15, dyn
csrrs x18, fflags, x0
fmadd.s f18, f17, f18, f18, rtz
csrrs x19, fflags, x0
sext.h x20, x19
fround.h f18, f20, rtz
csrrs x16, fflags, x0
fmin.h f13, f16, f18
csrrs x19, fflags, x0
li x9, 2415919046
sb x19, 10(x9)
mop.r.10 x16, x13
li x2, 2415919046
c.fldsp f17, 8(sp)
csrrs x15, fflags, x0
czero.eqz x15, x16, x16
vror.vi v17, v17, 20, v0.t
aes64es x20, x16, x16
li x9, 2415919032
amoadd.h.rl x16, x15, (x9)
fcvt.d.wu f15, x15
csrrs x13, fflags, x0
fcvt.h.d f14, f18, rtz
csrrs x20, fflags, x0
aes64im x19, x19
fcvt.wu.h x16, f14, dyn
csrrs x14, fflags, x0
vfncvtbf16.f.f.w v18, v17, v0.t
vror.vi v20, v15, 56
li x8, 2415919046
vloxei8.v v19, (x8), v17, v0.t
li x12, 2415919051
vloxseg7ei32.v v18, (x12), v20, v0.t
vandn.vv v15, v19, v13
fadd.d f20, f15, f17, rup
csrrs x16, fflags, x0
fsgnj.h f15, f20, f16
csrrs x13, fflags, x0
vwadd.vx v15, v13, x20
minu x13, x16, x15
fmaxm.s f20, f19, f16
csrrs x16, fflags, x0
fsub.d f13, f13, f14, rup
csrrs x17, fflags, x0
li x9, 2415919051
c.lh x15, 0(x9)
slti x14, x19, -1179
li x10, 2415919043
amoxor.w.rl x17, x16, (x10)
li x12, 2415919043
amomaxu.h.rl x15, x19, (x12)
li x8, 2415919040
vse64.v v13, (x8), v0.t
remuw x20, x18, x15
fmin.s f16, f19, f20
csrrs x17, fflags, x0
fltq.h x18, f16, f18
csrrs x15, fflags, x0
li x12, 2415919049
hlvx.hu x14, 0(x12)
fcvt.h.d f16, f20, dyn
csrrs x20, fflags, x0
fclass.h x13, f16
csrrs x14, fflags, x0
li x8, 2415919059
amomaxu.h.aqrl x15, x16, (x8)
pack x15, x20, x19
vfwcvtbf16.f.f.v v17, v18
li x9, 2415919059
c.fsd f15, 8(x9)
csrrs x18, fflags, x0
vgmul.vv v19, v13
rori x18, x15, 38
xperm4 x20, x16, x18
fnmsub.d f15, f13, f14, f17, dyn
csrrs x16, fflags, x0
li x12, 2415919045
amomaxu.d.aq x14, x17, (x12)
li x8, 2415919051
cbo.zero (x8)
fence.i
fmul.h f18, f15, f20, rup
csrrs x18, fflags, x0
fmin.h f17, f14, f13
csrrs x19, fflags, x0
li x12, 2415919055
sb x19, 3(x12)
li x11, 2415919057
fld f14, 10(x11)
csrrs x14, fflags, x0
lpad 0
li x12, 2415919036
amoor.h.aqrl x15, x13, (x12)
li x12, 2415919036
fld f18, 5(x12)
csrrs x16, fflags, x0
fleq.d x16, f15, f16
csrrs x14, fflags, x0
li x10, 2415919063
hsv.d x17, 0(x10)
sha512sig0 x17, x20
aes64ds x17, x14, x19
ctzw x20, x20
fence.i
fmv.x.h x16, f15
csrrs x18, fflags, x0
vssrl.vv v13, v17, v14, v0.t
flt.s x17, f18, f19
csrrs x20, fflags, x0
subw x19, x18, x16
li x2, 2415919044
c.fldsp f15, 0(sp)
csrrs x16, fflags, x0
vsm4r.vs v15, v14
sh1add x17, x17, x13
fmin.h f14, f18, f20
csrrs x14, fflags, x0
roriw x13, x16, 24
fcvt.l.h x16, f14, dyn
csrrs x19, fflags, x0
vsadd.vi v20, v18, -11, v0.t
vaesdf.vs v17, v15
vclmul.vv v17, v14, v17
srl x18, x17, x19
li x10, 2415919058
amoswap.h.aqrl x16, x13, (x10)
li x12, 2415919050
amocas.b.aq x20, x18, (x12)
fmv.x.w x20, f13
csrrs x16, fflags, x0
xperm8 x13, x16, x18
czero.eqz x19, x16, x19
ctzw x20, x18
vbrev8.v v17, v18, v0.t
li x8, 2415919055
amoswap.d x19, x15, (x8)
li x9, 2415919045
c.sw x15, 8(x9)
vsm4r.vs v20, v13
xori x13, x19, 1331
li x11, 2415919045
c.lw x13, 12(x11)
li x8, 2415919066
hlv.hu x17, 0(x8)
li x10, 2415919069
amoxor.h.aqrl x20, x19, (x10)
rorw x15, x17, x15
bclr x17, x15, x16
aes64ks1i x20, x13, 1
sm4ks x18, x18, x19, 0
fcvt.d.l f20, x19, dyn
csrrs x17, fflags, x0
li x10, 2415919071
amocas.q.aq x20, x14, (x10)
vclmulh.vv v15, v15, v18
c.li x15, 10
li x8, 2415919063
c.sh x13, 0(x8)
li x9, 2415919040
c.lh x13, 0(x9)
li x11, 2415919054
cbo.clean (x11)
vfmul.vv v20, v19, v18
lpad 0
fcvt.w.d x16, f13, rmm
csrrs x18, fflags, x0
vsha2ch.vv v15, v13, v17
li x2, 2415919071
c.fldsp f17, 16(sp)
csrrs x14, fflags, x0
vfcvt.xu.f.v v14, v14
li x10, 2415919037
amominu.h.aq x14, x19, (x10)
vnmsac.vv v19, v13, v16
lpad 0
or x20, x20, x16
fence.i
clmulr x20, x20, x13
vclmulh.vx v15, v19, x13, v0.t
feq.d x18, f16, f15
csrrs x14, fflags, x0
fnmadd.s f18, f20, f19, f19, rdn
csrrs x15, fflags, x0
li x10, 2415919067
cbo.inval (x10)
c.slli x16, 15
sllw x17, x13, x19
li x11, 2415919032
cbo.inval (x11)
li x9, 2415919032
amoxor.h.aqrl x17, x18, (x9)
c.sext.h x15
fence.i
li x10, 2415919066
vle8ff.v v15, (x10)
fnmadd.h f17, f13, f17, f20, rtz
csrrs x14, fflags, x0
vredxor.vs v20, v16, v15, v0.t
fsgnjx.s f13, f18, f20
csrrs x16, fflags, x0
vsm4k.vi v13, v16, 16
vsrl.vv v14, v15, v13
slti x19, x16, -1005
fleq.h x18, f16, f16
csrrs x18, fflags, x0
fle.d x20, f14, f16
csrrs x18, fflags, x0
fmv.d.x f20, x18
csrrs x20, fflags, x0
li x12, 2415919056
vle16.v v16, (x12)
li x12, 2415919034
amoswap.w.aqrl x17, x15, (x12)
li x11, 2415919068
vsoxei64.v v14, (x11), v14
fsqrt.d f14, f20, rmm
csrrs x14, fflags, x0
fcvt.lu.h x19, f18, rmm
csrrs x17, fflags, x0
sh1add.uw x14, x17, x19
li x11, 2415919033
amoor.h.aqrl x17, x20, (x11)
rol x17, x17, x17
vbrev8.v v14, v17
fcvt.bf16.s f16, f20, rdn
csrrs x17, fflags, x0
max x17, x17, x16
srli x19, x18, 23
li x9, 2415919048
amoadd.b.aqrl x15, x16, (x9)
vgmul.vv v20, v18
sha256sig1 x16, x17
packw x19, x14, x16
zext.h x17, x18
li x12, 2415919058
cbo.clean (x12)
c.slli x18, 29
li x12, 2415919049
hsv.b x14, 0(x12)
vfwcvtbf16.f.f.v v17, v13, v0.t
lpad 0
aes64es x18, x13, x14
czero.eqz x13, x16, x13
slti x13, x20, -1912
li x8, 2415919049
vloxseg3ei8.v v18, (x8), v19, v0.t
c.srli x14, 33
c.subw x15, x15
clmulr x18, x14, x15
c.zext.h x15
aes64ks1i x19, x16, 9
li x8, 2415919057
cbo.zero (x8)
aes64esm x20, x16, x13
addw x20, x18, x20
li x9, 2415919041
cbo.flush (x9)
addi x20, x18, -956
vsm4k.vi v13, v20, 14
li x12, 2415919049
amoadd.w.aqrl x15, x15, (x12)
xnor x19, x14, x18
li x12, 2415919071
lb x19, 7(x12)
li x2, 2415919035
c.fldsp f16, 8(sp)
csrrs x17, fflags, x0
clmul x13, x18, x14
li x9, 2415919053
amoxor.d.rl x16, x14, (x9)
li x9, 2415919045
hsv.h x19, 0(x9)
vsm4r.vv v16, v18
fcvt.w.d x19, f20, rmm
csrrs x20, fflags, x0
clmulh x15, x15, x19
li x8, 2415919042
vsuxseg4ei16.v v18, (x8), v15, v0.t
sm4ed x18, x17, x15, 0
fcvt.l.s x14, f13, rne
csrrs x18, fflags, x0
fmsub.s f13, f15, f18, f16, dyn
csrrs x19, fflags, x0
vrgather.vx v18, v14, x19
li x8, 2415919065
vsseg7e32.v v17, (x8), v0.t
vclmul.vv v19, v18, v17
li x11, 2415919035
amocas.b x19, x16, (x11)
vctz.v v14, v14, v0.t
remu x14, x15, x15
lpad 0
fcvt.s.bf16 f17, f14
csrrs x14, fflags, x0
li x11, 2415919046
vloxseg3ei64.v v17, (x11), v19, v0.t
fadd.h f19, f13, f16, rup
csrrs x17, fflags, x0
sm4ed x13, x16, x18, 2
fmsub.h f17, f15, f13, f20, rmm
csrrs x15, fflags, x0
li x10, 2415919067
vloxseg7ei32.v v20, (x10), v15
rolw x18, x16, x13
fcvt.wu.h x14, f18, dyn
csrrs x19, fflags, x0
li x11, 2415919038
hlv.wu x13, 0(x11)
aes64es x16, x20, x13
fnmsub.d f14, f13, f17, f19, rmm
csrrs x16, fflags, x0
li x12, 2415919036
amomin.h.aq x17, x14, (x12)
fence.tso
sltu x16, x19, x19
slli.uw x16, x15, 9
li x12, 2415919046
amomaxu.h.rl x18, x18, (x12)
li x9, 2415919065
sd x19, 6(x9)
max x18, x20, x16
aes64ks1i x17, x18, 9
vclmul.vx v13, v17, x18
bseti x13, x14, 3
mulh x13, x14, x16
sha512sig0 x14, x17
lpad 0
li x12, 2415919055
hlv.w x13, 0(x12)
li x11, 2415919070
amomaxu.d x14, x14, (x11)
vaaddu.vx v20, v16, x16
li x12, 2415919040
amocas.d.rl x16, x18, (x12)
li x9, 2415919053
cbo.zero (x9)
pack x13, x16, x15
packw x16, x17, x19
fminm.h f14, f18, f18
csrrs x17, fflags, x0
vfmsub.vv v19, v18, v16
fdiv.h f15, f16, f15, rtz
csrrs x17, fflags, x0
vrgatherei16.vv v19, v20, v19
mul x18, x15, x15
fmv.d.x f19, x15
csrrs x18, fflags, x0
li x12, 2415919060
vlsseg5e16.v v17, (x12), x20, v0.t
li x8, 2415919064
hlv.b x17, 0(x8)
c.li x13, -26
li x8, 2415919032
ld x19, 15(x8)
xperm8 x14, x15, x19
li x11, 2415919061
amoand.b x18, x16, (x11)
fmaxm.d f19, f16, f18
csrrs x13, fflags, x0
li x12, 2415919062
vlsseg2e64.v v13, (x12), x18
vaeskf1.vi v19, v20, 8
vsm3c.vi v15, v18, 30
lpad 0
clmulr x17, x13, x20
mulw x16, x18, x16
clmulr x16, x14, x14
li x10, 2415919045
c.fld f14, 16(x10)
csrrs x19, fflags, x0
mop.rr.0 x18, x18, x16
li x11, 2415919047
c.ld x13, 8(x11)
vfwmaccbf16.vf v15, f20, v18
csrrs x20, fflags, x0
li x9, 2415919032
amoxor.w.aqrl x18, x16, (x9)
li x9, 2415919036
vl1re8.v v20, (x9)
fdiv.d f19, f17, f19, dyn
csrrs x17, fflags, x0
fmin.d f17, f19, f20
csrrs x13, fflags, x0
li x8, 2415919055
amoor.d.rl x13, x20, (x8)
sll x17, x19, x19
li x8, 2415919058
vluxseg4ei8.v v18, (x8), v15, v0.t
li x10, 2415919071
cbo.zero (x10)
li x11, 2415919045
amominu.d.rl x16, x20, (x11)
li x8, 2415919045
amominu.w.aqrl x18, x18, (x8)
vsm3me.vv v20, v20, v14
fmsub.d f15, f14, f18, f15, rdn
csrrs x20, fflags, x0
vfwmaccbf16.vv v19, v20, v14
vsm3me.vv v14, v15, v18
vror.vi v15, v18, 25, v0.t
lui x20, 1036288
sha512sum1 x16, x15
vandn.vv v18, v15, v17, v0.t
li x8, 2415919065
amocas.w.aq x15, x20, (x8)
c.and x15, x15
li x11, 2415919067
cbo.zero (x11)
vfmerge.vfm v20, v17, f20, v0
csrrs x15, fflags, x0
fminm.s f19, f20, f15
csrrs x16, fflags, x0
li x8, 2415919037
cbo.zero (x8)
li x8, 2415919057
amoadd.w.aq x13, x15, (x8)
xori x16, x16, 1337
aes64es x13, x15, x15
sha256sum0 x14, x20
vmaxu.vv v16, v18, v14
vfwmacc.vf v14, f19, v18
csrrs x13, fflags, x0
li x10, 2415919033
amomaxu.w.aq x16, x19, (x10)
vnmsac.vv v13, v19, v15
sm4ed x20, x13, x17, 3
srl x17, x17, x20
vfwsub.wv v15, v20, v19, v0.t
maxu x17, x17, x17
feq.s x18, f17, f13
csrrs x15, fflags, x0
sm3p0 x18, x19
fmin.h f20, f16, f20
csrrs x17, fflags, x0
li x9, 2415919037
hlv.w x16, 0(x9)
fadd.d f16, f18, f18, rtz
csrrs x19, fflags, x0
fcvt.wu.d x19, f16, dyn
csrrs x13, fflags, x0
fclass.d x13, f18
csrrs x14, fflags, x0
vaesef.vv v15, v18
fcvt.h.l f14, x17, rne
csrrs x19, fflags, x0
czero.nez x16, x15, x18
vaesef.vv v17, v16
fround.h f20, f19, rmm
csrrs x17, fflags, x0
binvi x17, x14, 32
fsgnj.s f13, f17, f20
csrrs x14, fflags, x0
vgmul.vv v17, v13
sh2add.uw x20, x18, x16
li x12, 2415919050
cbo.zero (x12)
fcvt.h.lu f20, x16, dyn
csrrs x15, fflags, x0
fmul.d f20, f16, f18, dyn
csrrs x15, fflags, x0
bext x15, x13, x20
fcvt.h.w f18, x17, dyn
csrrs x16, fflags, x0
fmv.h.x f18, x20
csrrs x17, fflags, x0
fcvt.bf16.s f18, f13, dyn
csrrs x14, fflags, x0
fence.tso
rol x20, x18, x13
li x11, 2415919045
amoxor.w x16, x13, (x11)
li x12, 2415919046
hlv.bu x19, 0(x12)
fcvt.lu.d x16, f16, dyn
csrrs x18, fflags, x0
fnmsub.s f13, f20, f18, f13, rmm
csrrs x16, fflags, x0
sha512sum0 x20, x14
c.andi x14, 15
c.sext.b x15
clmulr x18, x20, x18
li x11, 2415919039
vs4r.v v20, 0(x11)
sub x18, x20, x19
sm4ks x13, x15, x17, 3
li x11, 2415919046
vlseg3e64ff.v v19, (x11)
li x8, 2415919037
c.sh x13, 0(x8)
packw x19, x16, x20
fcvt.h.l f15, x17, dyn
csrrs x18, fflags, x0
fli.d f17, 0x1.0p-16
csrrs x20, fflags, x0
c.addiw x19, 26
vfsgnj.vv v13, v17, v20
pack x20, x13, x20
sm4ks x13, x16, x17, 2
fle.d x20, f20, f13
csrrs x15, fflags, x0
brev8 x17, x20
rolw x16, x14, x16
li x10, 2415919047
amominu.h.aqrl x19, x13, (x10)
sh3add x13, x18, x18
fdiv.s f16, f15, f17, rtz
csrrs x14, fflags, x0
vaesdf.vs v15, v17
packh x14, x20, x20
fle.h x19, f18, f17
csrrs x19, fflags, x0
sm3p0 x18, x16
li x10, 2415919042
lwu x13, 9(x10)
li x11, 2415919046
amomax.b.aqrl x18, x14, (x11)
li x9, 2415919065
amocas.h.aqrl x18, x13, (x9)
rev8 x15, x20
mop.r.25 x17, x14
vfwcvtbf16.f.f.v v18, v17, v0.t
li x8, 2415919046
vsm.v v16, (x8)
xor x18, x17, x15
sub x16, x15, x15
clmulr x19, x17, x14
c.sext.b x13
vaesem.vv v16, v20
vfcvt.f.x.v v17, v18
vfwmaccbf16.vf v18, f13, v16, v0.t
csrrs x13, fflags, x0
fmv.d.x f15, x13
csrrs x19, fflags, x0
aes64im x15, x17
fsgnjn.s f14, f17, f13
csrrs x20, fflags, x0
c.mv x18, x16
fltq.d x18, f20, f20
csrrs x18, fflags, x0
vfwcvtbf16.f.f.v v13, v14
li x12, 2415919058
cbo.clean (x12)
li x8, 2415919071
vluxseg4ei64.v v17, (x8), v13
li x11, 2415919061
amocas.w x17, x15, (x11)
slti x20, x15, -816
fdiv.h f13, f15, f19, rup
csrrs x15, fflags, x0
fcvt.bf16.s f20, f14, rtz
csrrs x15, fflags, x0
li x8, 2415919040
hlv.d x15, 0(x8)
clmulr x15, x18, x13
slli.uw x14, x20, 26
czero.eqz x18, x14, x15
li x11, 2415919049
vluxseg6ei16.v v20, (x11), v19
li x8, 2415919039
vsseg7e8.v v15, (x8), v0.t
fcvt.bf16.s f18, f20, rtz
csrrs x20, fflags, x0
vaesef.vs v19, v17
clmulr x20, x17, x18
packw x15, x13, x19
fnmsub.h f15, f14, f18, f15, rup
csrrs x15, fflags, x0
vsm3c.vi v18, v20, 4
li x10, 2415919063
c.fld f14, 0(x10)
csrrs x13, fflags, x0
li x8, 2415919053
amocas.q.rl x18, x20, (x8)
froundnx.h f14, f19, rup
csrrs x15, fflags, x0
vgmul.vv v17, v17
vaesem.vs v20, v16
vmulhu.vx v15, v20, x14
c.zext.w x13
vrev8.v v19, v13
li x9, 2415919034
fld f14, 7(x9)
csrrs x17, fflags, x0
fmax.d f18, f19, f17
csrrs x14, fflags, x0
fcvt.wu.h x14, f15, dyn
csrrs x19, fflags, x0
li x11, 2415919072
cbo.zero (x11)
fmadd.h f19, f18, f20, f17, dyn
csrrs x18, fflags, x0
vmulhu.vx v20, v13, x18, v0.t
sha256sig1 x16, x15
vwmaccsu.vx v16, x19, v19
fsqrt.h f17, f14, rmm
csrrs x13, fflags, x0
ctzw x19, x16
sraiw x17, x17, 21
fcvt.h.s f16, f14, rdn
csrrs x17, fflags, x0
sra x16, x14, x16
vclmul.vx v17, v19, x14, v0.t
aes64ds x16, x18, x19
li x9, 2415919050
amoxor.b.aq x17, x18, (x9)
li x9, 2415919057
cbo.inval (x9)
vclmul.vv v18, v14, v18, v0.t
fmul.s f14, f14, f14, rne
csrrs x13, fflags, x0
csrrsi x20, time, 26
fcvt.s.bf16 f17, f19
csrrs x18, fflags, x0
vaesdm.vv v16, v15
c.lui x19, 0x6
fcvt.d.wu f14, x16
csrrs x18, fflags, x0
li x8, 2415919053
c.sd x13, 0(x8)
fmaxm.d f18, f19, f17
csrrs x15, fflags, x0
li x8, 2415919062
amoswap.h.aq x20, x19, (x8)
fcvt.d.w f15, x15
csrrs x16, fflags, x0
c.zext.w x13
fence.tso
li x11, 2415919064
hlv.wu x18, 0(x11)
vaesem.vv v18, v20
aes64esm x15, x14, x15
sha256sum1 x17, x19
vfncvtbf16.f.f.w v19, v17
vgmul.vv v16, v14
fsgnjn.s f15, f17, f14
csrrs x14, fflags, x0
sh3add.uw x15, x13, x16
froundnx.s f13, f19, rne
csrrs x13, fflags, x0
sub x18, x18, x14
li x9, 2415919051
cbo.clean (x9)
andi x18, x15, 222
li x11, 2415919041
amomin.b.aqrl x19, x17, (x11)
or x20, x16, x19
fsgnj.s f20, f19, f17
csrrs x20, fflags, x0
aes64es x17, x15, x16
vghsh.vv v16, v14, v17
li x8, 2415919055
cbo.zero (x8)
vfncvt.x.f.w v15, v13, v0.t
fcvt.h.d f13, f17, dyn
csrrs x15, fflags, x0
li x10, 2415919062
c.fld f15, 0(x10)
csrrs x19, fflags, x0
li x10, 2415919066
lhu x20, 12(x10)
vxor.vi v16, v17, 1, v0.t
fsgnj.h f15, f14, f13
csrrs x15, fflags, x0
czero.eqz x18, x13, x16
ori x19, x13, 809
clmulh x20, x19, x20
li x10, 2415919038
amomaxu.b.rl x17, x17, (x10)
fmv.x.w x16, f13
csrrs x13, fflags, x0
aes64es x16, x20, x13
fsgnjn.s f14, f15, f16
csrrs x15, fflags, x0
fsgnjx.d f20, f13, f14
csrrs x17, fflags, x0
li x9, 2415919046
lh x18, 9(x9)
fcvt.bf16.s f16, f18, rup
csrrs x16, fflags, x0
packw x16, x15, x19
li x9, 2415919056
c.lh x13, 0(x9)
c.mul x14, x14
vfncvt.x.f.w v20, v18, v0.t
vsbc.vvm v20, v18, v18, v0
li x8, 2415919042
cbo.zero (x8)
srl x13, x19, x16
slliw x14, x17, 29
aes64im x14, x20
vror.vi v18, v13, 18, v0.t
lpad 0
vclmulh.vv v14, v17, v19
fmsub.d f17, f14, f14, f16, rmm
csrrs x18, fflags, x0
fcvt.d.w f13, x20
csrrs x13, fflags, x0
sm3p0 x15, x16
feq.s x17, f20, f19
csrrs x13, fflags, x0
vror.vx v18, v13, x20, v0.t
sm4ed x18, x16, x15, 1
c.zext.h x15
aes64ds x14, x19, x19
sh3add x16, x13, x18
c.zext.h x15
vghsh.vv v13, v13, v20
fnmadd.s f14, f17, f17, f14, rmm
csrrs x13, fflags, x0
vfsgnj.vv v20, v14, v15, v0.t
fsgnj.s f20, f20, f16
csrrs x17, fflags, x0
li x12, 2415919056
vluxseg7ei16.v v13, (x12), v13, v0.t
divw x15, x13, x20
mulhu x13, x14, x20
c.srli x13, 33
fcvt.l.s x15, f19, rmm
csrrs x15, fflags, x0
aes64ds x14, x18, x19
vaesdf.vv v17, v13
fnmadd.d f17, f16, f17, f18, rup
csrrs x15, fflags, x0
fltq.s x13, f19, f19
csrrs x18, fflags, x0
vfwcvtbf16.f.f.v v13, v17
vandn.vx v18, v20, x17
li x12, 2415919055
amoor.w.rl x16, x13, (x12)
fcvt.w.s x20, f17, dyn
csrrs x17, fflags, x0
aes64esm x17, x17, x15
addw x14, x18, x14
li x9, 2415919049
sh x17, 3(x9)
c.add x13, x19
fmax.d f20, f14, f19
csrrs x16, fflags, x0
vfrdiv.vf v16, v15, f15, v0.t
csrrs x20, fflags, x0
fence.i
fence.i
addi x14, x13, 1217
vxor.vi v14, v18, -13
fclass.d x16, f15
csrrs x15, fflags, x0
li x12, 2415919033
vs8r.v v15, 0(x12)
vmsof.m v15, v16
vminu.vv v17, v13, v14
vfwmul.vv v20, v20, v16, v0.t
fltq.h x15, f18, f14
csrrs x13, fflags, x0
li x11, 2415919039
amoand.b.aqrl x19, x20, (x11)
fcvt.h.d f16, f20, rup
csrrs x17, fflags, x0
vgmul.vv v17, v18
fcvt.d.lu f16, x13, rmm
csrrs x20, fflags, x0
remu x19, x19, x14
li x9, 2415919038
lh x13, 11(x9)
froundnx.d f14, f16, rup
csrrs x14, fflags, x0
fnmadd.d f14, f14, f20, f18, rtz
csrrs x17, fflags, x0
sh1add.uw x15, x19, x16
li x8, 2415919045
amomin.b.aqrl x20, x19, (x8)
li x10, 2415919041
c.sb x14, 3(x10)
aes64ks2 x18, x14, x20
aes64esm x18, x19, x16
fence.i
mop.rr.4 x15, x17, x17
li x12, 2415919041
sw x17, 11(x12)
sha256sig1 x19, x15
vmacc.vv v18, v14, v17
li x8, 2415919070
vssseg7e16.v v18, (x8), x16
li x12, 2415919069
c.sw x14, 12(x12)
fmsub.h f18, f20, f16, f19, dyn
csrrs x13, fflags, x0
li x9, 2415919052
hlvx.wu x13, 0(x9)
srlw x17, x13, x16
bexti x19, x15, 62
li x11, 2415919069
amoxor.h.aq x16, x17, (x11)
c.lui x17, 0xffff8
cpop x14, x17
fround.s f20, f20, rdn
csrrs x20, fflags, x0
li x12, 2415919042
amoand.h.rl x17, x13, (x12)
vfwnmsac.vv v14, v17, v18, v0.t
sraiw x17, x17, 23
li x8, 2415919064
amomin.w.aq x18, x17, (x8)
vsha2cl.vv v18, v15, v18
mop.rr.6 x20, x16, x19
c.addw x13, x14
li x9, 2415919039
amoadd.w.aqrl x14, x19, (x9)
fmax.d f20, f16, f18
csrrs x18, fflags, x0
remu x13, x13, x16
fence.tso
aes64im x19, x14
froundnx.d f16, f19, rmm
csrrs x20, fflags, x0
li x12, 2415919032
vl4re16.v v19, (x12)
mop.rr.4 x16, x18, x17
ctz x14, x18
brev8 x17, x15
vmulhu.vv v15, v16, v20, v0.t
li x9, 2415919066
hlv.wu x20, 0(x9)
li x11, 2415919036
sd x17, 1(x11)
flt.s x16, f14, f20
csrrs x13, fflags, x0
cpopw x15, x15
czero.eqz x19, x15, x18
li x12, 2415919070
vloxseg5ei8.v v13, (x12), v19, v0.t
li x8, 2415919061
amominu.w.aq x16, x13, (x8)
li x9, 2415919055
amoxor.w.aq x19, x19, (x9)
li x11, 2415919051
cbo.clean (x11)
fcvt.l.s x19, f20, rne
csrrs x20, fflags, x0
c.ebreak
czero.nez x16, x17, x15
clmulr x16, x20, x17
rev8 x19, x13
li x9, 2415919065
sw x15, 5(x9)
li x8, 2415919034
amomax.d.aqrl x13, x20, (x8)
ctz x15, x20
xor x20, x19, x18
vfwmaccbf16.vf v20, f15, v19, v0.t
csrrs x16, fflags, x0
packh x15, x17, x19
aes64es x16, x18, x16
vsha2cl.vv v17, v13, v17
vclmul.vx v15, v15, x15
vclmul.vv v19, v15, v16
vfnmacc.vf v15, f18, v13
csrrs x18, fflags, x0
fsgnjn.d f20, f15, f13
csrrs x17, fflags, x0
fround.h f17, f17, dyn
csrrs x19, fflags, x0
fsgnjn.s f13, f20, f18
csrrs x13, fflags, x0
bclri x17, x17, 37
li x8, 2415919051
amoand.b.aqrl x20, x17, (x8)
vrol.vv v17, v19, v16
div x16, x16, x13
li x8, 2415919062
amoswap.d.aqrl x16, x13, (x8)
rev8 x13, x17
fsgnjx.h f13, f15, f13
csrrs x16, fflags, x0
czero.eqz x20, x16, x13
c.and x13, x13
sltiu x15, x16, -1104
li x8, 2415919042
flw f16, 8(x8)
csrrs x18, fflags, x0
fmv.x.w x19, f15
csrrs x18, fflags, x0
fence.tso
li x10, 2415919035
cbo.clean (x10)
ctzw x14, x19
fle.s x18, f14, f19
csrrs x16, fflags, x0
bclri x20, x13, 61
li x12, 2415919038
c.lw x15, 4(x12)
aes64ks1i x14, x14, 2
vbrev8.v v19, v16, v0.t
fcvt.s.bf16 f20, f14
csrrs x18, fflags, x0
fcvt.s.w f19, x19, rdn
csrrs x15, fflags, x0
div x14, x19, x20
vclmul.vx v15, v18, x14
vsha2ch.vv v13, v17, v20
flt.s x14, f13, f14
csrrs x15, fflags, x0
li x10, 2415919048
amoswap.w.aq x15, x15, (x10)
fsqrt.s f14, f20, dyn
csrrs x20, fflags, x0
fmul.h f13, f17, f16, rdn
csrrs x13, fflags, x0
li x8, 2415919060
amocas.d.rl x18, x20, (x8)
sm3p1 x15, x17
rol x16, x14, x17
brev8 x14, x13
packh x18, x13, x20
vcpop.v v19, v13
czero.eqz x16, x15, x20
flt.d x15, f19, f19
csrrs x18, fflags, x0
czero.nez x18, x20, x18
min x13, x13, x18
fnmadd.d f18, f14, f16, f17, dyn
csrrs x15, fflags, x0
c.sext.b x13
slti x14, x19, -602
rol x16, x19, x13
sha256sig0 x18, x13
fle.d x13, f18, f16
csrrs x16, fflags, x0
li x11, 2415919043
cbo.flush (x11)
fcvt.bf16.s f13, f19, rne
csrrs x13, fflags, x0
aes64es x20, x16, x20
vdivu.vx v17, v17, x19, v0.t
li x11, 2415919056
hlv.hu x15, 0(x11)
fminm.h f16, f17, f16
csrrs x20, fflags, x0
li x12, 2415919053
vle16ff.v v20, (x12)
li x8, 2415919043
vlseg7e64ff.v v16, (x8), v0.t
vbrev.v v14, v18
c.mul x14, x15
fclass.s x18, f19
csrrs x15, fflags, x0
fsgnj.s f13, f19, f14
csrrs x19, fflags, x0
li x10, 2415919067
amomin.h.rl x17, x15, (x10)
lui x16, 622592
fcvt.wu.s x16, f14, dyn
csrrs x17, fflags, x0
vclmulh.vx v16, v14, x16, v0.t
fsgnj.h f18, f17, f17
csrrs x13, fflags, x0
li x9, 2415919053
fld f17, 5(x9)
csrrs x15, fflags, x0
binv x19, x13, x17
aes64es x13, x16, x19
li x11, 2415919056
amomin.b x13, x18, (x11)
sha256sum1 x13, x17
li x9, 2415919070
amomax.w.aqrl x15, x16, (x9)
aes64ks1i x20, x13, 8
fcvt.w.h x16, f19, dyn
csrrs x20, fflags, x0
brev8 x14, x17
froundnx.d f13, f17, dyn
csrrs x15, fflags, x0
froundnx.s f19, f18, dyn
csrrs x19, fflags, x0
vfwadd.vv v15, v19, v20
vmfge.vf v16, v19, f19, v0.t
csrrs x19, fflags, x0
vfwcvtbf16.f.f.v v17, v19, v0.t
vnsrl.wv v19, v13, v14, v0.t
sub x18, x14, x14
li x8, 2415919066
vlsseg6e16.v v13, (x8), x19, v0.t
vwsll.vi v17, v20, 15
li x8, 2415919047
c.fsd f15, 0(x8)
csrrs x19, fflags, x0
li x11, 2415919045
hsv.h x17, 0(x11)
li x8, 2415919037
vlseg5e16.v v13, (x8)
li x12, 2415919060
cbo.clean (x12)
fcvt.bf16.s f15, f13, rmm
csrrs x13, fflags, x0
lpad 0
aes64dsm x13, x15, x16
li x9, 2415919068
amocas.d.aq x18, x20, (x9)
vfredmin.vs v14, v19, v14, v0.t
xperm4 x20, x13, x20
vsha2ch.vv v16, v19, v15
vsm3me.vv v16, v13, v14
addiw x17, x14, 22
vfadd.vv v15, v16, v16, v0.t
fcvt.w.s x19, f15, dyn
csrrs x13, fflags, x0
fmv.x.h x13, f13
csrrs x13, fflags, x0
fmv.x.d x20, f14
csrrs x13, fflags, x0
aes64ks2 x16, x17, x13
fcvt.s.bf16 f18, f18
csrrs x20, fflags, x0
clmulr x17, x17, x13
fsub.h f13, f16, f13, rdn
csrrs x16, fflags, x0
vfmax.vv v16, v14, v18, v0.t
div x15, x18, x20
divw x13, x19, x15
fcvt.d.w f15, x16
csrrs x18, fflags, x0
sm4ed x16, x18, x17, 3
fnmadd.d f16, f20, f13, f20, rdn
csrrs x13, fflags, x0
sm3p1 x20, x16
fcvt.d.wu f15, x13
csrrs x13, fflags, x0
vctz.v v20, v20, v0.t
li x9, 2415919045
amomaxu.b.aq x15, x20, (x9)
froundnx.s f16, f18, dyn
csrrs x13, fflags, x0
vfredosum.vs v17, v19, v16, v0.t
vghsh.vv v15, v14, v14
lpad 0
fsqrt.d f17, f14, rne
csrrs x17, fflags, x0
fcvt.d.h f18, f16
csrrs x14, fflags, x0
fcvt.h.w f19, x20, dyn
csrrs x14, fflags, x0
li x9, 2415919045
amoand.w.aqrl x14, x20, (x9)
fence.i
sext.b x20, x20
c.zext.h x13
c.andi x15, 10
clmulr x20, x17, x16
li x11, 2415919065
c.fsd f13, 0(x11)
csrrs x17, fflags, x0
sllw x20, x14, x15
li x12, 2415919061
lh x15, 10(x12)
li x8, 2415919047
fsw f15, 2(x8)
csrrs x18, fflags, x0
li x12, 2415919034
hlvx.hu x18, 0(x12)
li x8, 2415919050
amoxor.d.aq x15, x13, (x8)
xperm4 x20, x18, x14
vror.vv v20, v19, v19, v0.t
fmul.d f17, f19, f18, rmm
csrrs x15, fflags, x0
aes64es x17, x13, x19
fsgnjx.d f15, f14, f14
csrrs x18, fflags, x0
li x12, 2415919057
vlse16.v v14, (x12), x20, v0.t
li x10, 2415919033
vluxei64.v v20, (x10), v20, v0.t
fmv.w.x f15, x16
csrrs x14, fflags, x0
czero.nez x17, x20, x18
clz x17, x16
bclr x18, x17, x14
vmulhsu.vv v18, v18, v18
xperm4 x15, x18, x15
fmv.x.w x17, f20
csrrs x16, fflags, x0
and x16, x17, x15
clmulr x14, x14, x20
li x8, 2415919051
hlv.b x16, 0(x8)
fcvt.w.h x16, f16, dyn
csrrs x13, fflags, x0
fsgnjn.s f17, f16, f16
csrrs x13, fflags, x0
li x9, 2415919070
hsv.d x20, 0(x9)
fcvt.h.l f14, x20, rtz
csrrs x15, fflags, x0
li x8, 2415919034
vsoxseg7ei8.v v19, (x8), v16, v0.t
addiw x16, x19, -362
vaeskf1.vi v15, v20, 11
mop.rr.1 x19, x14, x13
li x8, 2415919068
fsh f14, 0(x8)
csrrs x17, fflags, x0
li x10, 2415919039
cbo.inval (x10)
fcvt.d.h f17, f14
csrrs x20, fflags, x0
fle.s x13, f16, f20
csrrs x15, fflags, x0
aes64ds x16, x13, x18
vbrev8.v v16, v18, v0.t
fclass.d x16, f20
csrrs x19, fflags, x0
sha256sum0 x17, x18
li x8, 2415919050
amocas.b.aq x19, x19, (x8)
vfadd.vv v13, v20, v17
c.addi16sp sp, 16
sha512sum0 x19, x18
mulhsu x19, x14, x16
bseti x17, x17, 28
li x10, 2415919068
vluxseg2ei32.v v13, (x10), v14, v0.t
li x9, 2415919036
lwu x17, 13(x9)
vfwcvtbf16.f.f.v v16, v13, v0.t
vsm4k.vi v20, v13, 2
clmulh x20, x13, x18
aes64dsm x13, x13, x18
fence.i
li x9, 2415919066
c.lw x14, 8(x9)
vbrev8.v v19, v19, v0.t
li x11, 2415919044
amocas.w.aqrl x14, x19, (x11)
fleq.h x18, f20, f17
csrrs x16, fflags, x0
c.sext.b x15
divuw x14, x16, x16
mop.rr.4 x16, x20, x14
fsgnjn.s f15, f13, f16
csrrs x16, fflags, x0
vclmulh.vx v14, v20, x16
vmslt.vx v17, v15, x18
fmv.x.h x18, f16
csrrs x15, fflags, x0
andn x17, x20, x14
fleq.d x16, f14, f15
csrrs x13, fflags, x0
li x11, 2415919033
hsv.d x13, 0(x11)
fcvt.wu.h x14, f16, rdn
csrrs x18, fflags, x0
fsqrt.s f16, f15, rup
csrrs x15, fflags, x0
fence.i
xperm8 x18, x20, x17
sllw x18, x13, x15
li x20, 8531015307395319323
csrrw x16, time, x20
roriw x15, x17, 21
c.xor x14, x14
mop.r.3 x18, x13
fnmsub.h f17, f17, f15, f19, dyn
csrrs x20, fflags, x0
li x9, 2415919034
vle16ff.v v13, (x9), v0.t
vfmax.vv v16, v18, v16
li x11, 2415919032
vloxseg4ei8.v v16, (x11), v18, v0.t
vfwmaccbf16.vv v14, v15, v15
sm3p1 x18, x15
fle.s x15, f17, f13
csrrs x15, fflags, x0
bseti x13, x19, 63
fmadd.s f17, f16, f17, f19, rtz
csrrs x20, fflags, x0
li x12, 2415919040
c.lh x13, 0(x12)
addw x18, x16, x14
c.sub x14, x15
fcvt.s.lu f16, x14, rtz
csrrs x18, fflags, x0
li x8, 2415919039
amoswap.w.rl x14, x20, (x8)
binv x19, x13, x18
fcvtmod.w.d x15, f15, rtz
csrrs x14, fflags, x0
vfncvtbf16.f.f.w v14, v17, v0.t
li x11, 2415919064
amocas.d.rl x14, x14, (x11)
vaesdf.vv v17, v13
vfwmaccbf16.vv v19, v13, v17, v0.t
fnmsub.s f19, f18, f18, f13, rtz
csrrs x19, fflags, x0
c.mul x13, x13
sh1add.uw x13, x14, x17
fdiv.d f20, f19, f19, rtz
csrrs x17, fflags, x0
li x11, 2415919058
flh f15, 10(x11)
csrrs x18, fflags, x0
fmax.d f13, f18, f13
csrrs x18, fflags, x0
li x10, 2415919048
vlseg8e8ff.v v14, (x10), v0.t
li x9, 2415919042
vsseg3e8.v v16, (x9), v0.t
vsha2ch.vv v19, v18, v14
feq.d x19, f15, f17
csrrs x18, fflags, x0
fcvt.lu.s x19, f17, dyn
csrrs x15, fflags, x0
li x9, 2415919059
vsoxseg5ei64.v v17, (x9), v19, v0.t
aes64es x20, x19, x18
li x11, 2415919060
sd x13, 16(x11)
vsm3c.vi v15, v19, 29
fsgnj.s f13, f14, f16
csrrs x14, fflags, x0
fence.i
mop.r.7 x15, x17
fltq.s x14, f16, f19
csrrs x18, fflags, x0
li x11, 2415919036
cbo.flush (x11)
rev8 x18, x16
aes64dsm x18, x13, x19
fcvt.l.s x14, f18, rup
csrrs x20, fflags, x0
li x12, 2415919068
cbo.zero (x12)
fsgnj.h f18, f16, f19
csrrs x14, fflags, x0
fround.h f16, f13, dyn
csrrs x16, fflags, x0
feq.s x13, f19, f14
csrrs x13, fflags, x0
xperm8 x13, x13, x18
binvi x14, x19, 43
vfmacc.vf v13, f18, v15, v0.t
csrrs x18, fflags, x0
mul x16, x19, x17
vclz.v v17, v13
or x16, x16, x18
vgmul.vv v13, v18
fcvt.l.d x18, f13, rne
csrrs x16, fflags, x0
fmv.x.d x17, f18
csrrs x13, fflags, x0
li x10, 2415919039
amoor.d.aq x20, x15, (x10)
fsqrt.d f13, f16, dyn
csrrs x19, fflags, x0
slti x13, x17, -243
fcvt.s.h f18, f13
csrrs x16, fflags, x0
aes64ks2 x20, x16, x13
fsub.s f18, f13, f15, rtz
csrrs x13, fflags, x0
li x11, 2415919039
amomin.d.rl x14, x17, (x11)
xor x18, x18, x14
andi x13, x19, -1607
fence.i
li x10, 2415919055
vlsseg3e64.v v15, (x10), x13, v0.t
li x9, 2415919034
hlvx.wu x16, 0(x9)
vfredmax.vs v14, v18, v15
li x9, 2415919043
vl2re32.v v20, (x9)
li x8, 2415919062
hsv.b x15, 0(x8)
li x9, 2415919065
amoadd.b x13, x17, (x9)
vfwmaccbf16.vf v17, f18, v20
csrrs x15, fflags, x0
c.and x14, x15
clmulr x17, x14, x19
vwmulu.vx v17, v18, x13
slliw x17, x20, 7
li x9, 2415919034
vlseg7e64.v v17, (x9)
srli x19, x14, 38
fmv.h.x f18, x19
csrrs x18, fflags, x0
li x8, 2415919058
sh x18, 3(x8)
sh2add x20, x16, x18
vrev8.v v19, v19
fnmadd.d f19, f19, f16, f13, rmm
csrrs x13, fflags, x0
fminm.s f20, f14, f14
csrrs x14, fflags, x0
binvi x20, x20, 24
li x12, 2415919057
lwu x15, 5(x12)
li x12, 2415919040
c.sh x15, 0(x12)
vaesef.vv v18, v14
li x11, 2415919034
c.fsd f15, 16(x11)
csrrs x18, fflags, x0
lpad 0
fcvt.h.w f14, x20, rtz
csrrs x18, fflags, x0
c.addw x13, x14
li x11, 2415919036
vl4re16.v v14, (x11)
fcvt.h.w f14, x17, rup
csrrs x13, fflags, x0
sraiw x14, x17, 7
divw x19, x20, x15
li x11, 2415919058
lbu x16, 14(x11)
c.sext.b x14
mop.rr.6 x13, x17, x13
vfwmaccbf16.vv v16, v17, v14, v0.t
aes64ks1i x13, x16, 6
vmsgtu.vi v13, v16, 3
divw x17, x20, x20
vaesdf.vv v15, v20
li x2, 2415919052
c.lwsp x15, 0(sp)
fcvt.bf16.s f16, f16, dyn
csrrs x19, fflags, x0
fsgnj.h f13, f14, f15
csrrs x19, fflags, x0
vaesef.vv v18, v16
sha512sig0 x19, x17
fcvt.s.h f18, f13
csrrs x15, fflags, x0
clmulh x13, x15, x14
li x10, 2415919055
vlseg4e16.v v16, (x10), v0.t
fltq.d x19, f17, f19
csrrs x17, fflags, x0
addiw x14, x13, 1706
li x10, 2415919049
vsoxei16.v v19, (x10), v19, v0.t
c.mv x19, x18
fle.h x15, f19, f16
csrrs x15, fflags, x0
vsha2ch.vv v19, v20, v16
fcvt.s.w f18, x13, rdn
csrrs x17, fflags, x0
aes64im x15, x18
vxor.vx v19, v19, x17
vgmul.vv v16, v18
vsha2ms.vv v18, v15, v19
fltq.d x13, f16, f13
csrrs x18, fflags, x0
aes64es x18, x20, x14
fcvt.wu.d x19, f14, rdn
csrrs x19, fflags, x0
aes64ks1i x13, x18, 1
sh3add x15, x19, x17
fmul.h f19, f14, f17, rdn
csrrs x19, fflags, x0
c.nop
li x2, 2415919048
c.fldsp f14, 0(sp)
csrrs x13, fflags, x0
li x12, 2415919045
amocas.q.aq x20, x20, (x12)
li x11, 2415919040
c.sb x15, 3(x11)
aes64es x14, x17, x14
c.mv x14, x15
vsll.vv v14, v20, v18, v0.t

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
    ret                          # Handler will actually adjust mepc to skip this spot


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