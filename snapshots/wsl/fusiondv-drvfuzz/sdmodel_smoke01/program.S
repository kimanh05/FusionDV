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
li x13, 0xffc2a1fb9285f9eb
li x14, 0xc80a0620897068c2
li x15, 0xa86cc69bd58a9f3c
li x16, 0x1e7f7777c7577b4f
li x17, 0x4e6357ff9b11a645
li x18, 0x933e0125f59ea5e8
li x19, 0xe79d994871e24ccb
li x20, 0x8798eff49d1ab429
li x8, 0x620b744dddd21d50
fmv.d.x f13, x8
li x8, 0x4b59d2863ec74bd0
fmv.d.x f14, x8
li x8, 0x1854b96558a7ef6f
fmv.d.x f15, x8
li x8, 0x43cdf44bdb173ef2
fmv.d.x f16, x8
li x8, 0x49eab3ffd7bb75f9
fmv.d.x f17, x8
li x8, 0x768ce88d624c5320
fmv.d.x f18, x8
li x8, 0x1c55ee0424012e72
fmv.d.x f19, x8
li x8, 0xacbe1fbd879d6bc7
fmv.d.x f20, x8
vsetvli x9, x0, e64, m1
li x8, 0x46f68d25e2b705dc
vmv.v.x v13, x8
li x8, 0x8d77b822381964aa
vmv.v.x v14, x8
li x8, 0xb6ceaf714aa7d51
vmv.v.x v15, x8
li x8, 0x9f8683e2e0d6fb1a
vmv.v.x v16, x8
li x8, 0x24b8189a897c520f
vmv.v.x v17, x8
li x8, 0xf75fd02b1093c9d0
vmv.v.x v18, x8
li x8, 0xc66a08f6c3d503d4
vmv.v.x v19, x8
li x8, 0xa6b58c70c606600c
vmv.v.x v20, x8
li x9, 0x8fffffb8
li x10, 0x47925d8956f0ef8a
sd x10, 0(x9)
li x10, 0x292b914cfb87b080
sd x10, 8(x9)
li x10, 0x284cc6855f0adcad
sd x10, 16(x9)
li x10, 0xa4f084fb77431d6c
sd x10, 24(x9)
li x10, 0x706a544770fbbfb6
sd x10, 32(x9)
li x10, 0xce57be79cd3708a9
sd x10, 40(x9)
li x10, 0xe3f1ea8c567bc08c
sd x10, 48(x9)
li x10, 0x2b235db03127cf
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
vnclip.wx v20, v17, x18, v0.t
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
hsv.b x14, 0(x10)
fsgnj.s f18, f15, f18
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64esm x17, x19, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sha512sum1 x15, x13
fmadd.h f14, f19, f19, f13, rtz
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919050
amoswap.w.aq x15, x16, (x8)
sltu x17, x20, x16
lpad 0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 1(x9)
csrrs x14, fflags, x0
fminm.d f17, f17, f15
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 2
clmulh x14, x13, x16
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 12(x12)
c.andi x15, -24
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x16, x20, 444
vsrl.vi v17, v16, 21
li x13, 1 # SDModel boundary_value: integer boundary operand
czero.eqz x14, x13, x14
czero.nez x19, x14, x19
li x10, 2415919045
vloxei32.v v19, (x10), v18
fnmsub.d f14, f20, f15, f14, rup
csrrs x17, fflags, x0
vwsll.vi v19, v14, 17
vwredsum.vs v16, v14, v19
vfwcvtbf16.f.f.v v13, v16, v0.t
li x10, 2415919052
vsuxei8.v v13, (x10), v17, v0.t
fcvt.w.d x16, f15, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
hlv.wu x18, 0(x12)
aes64ks1i x19, x17, 1
vnclip.wi v19, v17, 25, v0.t
slli x19, x13, 48
mulh x15, x14, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
aes64dsm x17, x16, x17
fmaxm.h f14, f14, f16
csrrs x13, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.h f16, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
lpad 0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
flt.h x17, f14, f15
csrrs x20, fflags, x0
aes64es x14, x15, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
amoadd.h x19, x18, (x9)
fnmadd.d f13, f17, f17, f15, dyn
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
ror x14, x15, x18
c.sub x14, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x18, x19, (x8)
li x10, 2415919054
vluxseg7ei64.v v19, (x10), v18
vmsif.m v15, v14
lpad 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919053
vlseg8e64.v v18, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
aes64ks1i x18, x17, 9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
vmor.mm v14, v16, v17
fmin.s f13, f14, f16
csrrs x16, fflags, x0
vaeskf1.vi v20, v20, 29
vfncvtbf16.f.f.w v14, v16, v0.t
fminm.h f14, f20, f16
csrrs x20, fflags, x0
li x11, 2415919053
vluxseg2ei8.v v16, (x11), v13
lpad 0
vclmul.vx v13, v13, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x20, x14, (x11)
aes64ds x13, x20, x13
li x12, 2415919036
cbo.inval (x12)
vsha2ms.vv v19, v19, v15
vnsra.wi v13, v17, 8, v0.t
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x14
fence.i
vsm4r.vv v14, v19
bext x17, x17, x18
fcvt.h.d f14, f18, rne
csrrs x14, fflags, x0
fcvt.d.s f16, f17
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, 31
vgmul.vv v14, v17
fcvt.w.h x14, f19, dyn
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.h.x f18, x13
csrrs x19, fflags, x0
divuw x17, x14, x15
vghsh.vv v19, v13, v19
li x9, 2415919035
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amocas.q.aqrl x20, x14, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
c.lbu x13, 0(x12)
vaesdm.vs v17, v19
bext x16, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x20, x19
lpad 0
zext.h x19, x17
fsqrt.h f17, f15, dyn
csrrs x16, fflags, x0
vfncvtbf16.f.f.w v13, v13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
czero.nez x13, x16, x16
li x11, 2415919056
cbo.clean (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.b x20, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xperm4 x20, x16, x19
li x8, 31744 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 64512 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.h f19, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mop.r.10 x18, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
hlv.bu x13, 0(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, dyn
csrrs x18, fflags, x0
vnmsac.vv v16, v14, v19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
vaesdf.vv v14, v18
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2415919058
vsuxseg2ei64.v v15, (x8), v16, v0.t
li x9, 2415919044
vssseg2e16.v v13, (x9), x18
li x10, 2415919050
cbo.flush (x10)
li x8, 2415919033
hlvx.wu x20, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
amoor.h x14, x17, (x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x13
subw x16, x18, x19
li x10, 2415919056
amomin.b.aq x20, x15, (x10)
fcvt.wu.s x17, f15, rne
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x14, x17, x19
vaesdf.vs v19, v15
fcvt.l.d x19, f13, rmm
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x14
li x10, 2415919052
c.fsd f15, 16(x10)
csrrs x16, fflags, x0
roriw x17, x15, 19
fsub.h f16, f13, f20, dyn
csrrs x19, fflags, x0
fmsub.d f17, f17, f15, f17, dyn
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x14, x15
fmsub.s f20, f19, f19, f16, dyn
csrrs x16, fflags, x0
li x12, 2415919048
amomin.b.aqrl x19, x18, (x12)
c.lui x15, 0xffffb
sext.h x18, x16
mop.r.30 x15, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x16, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xperm4 x15, x13, x17
vsm4r.vv v19, v16
fence.tso
vfwcvtbf16.f.f.v v17, v20, v0.t
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, 7
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x17, x19, -1490
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.zext.w x15
li x9, 2415919061
vssseg3e16.v v16, (x9), x17
vaesef.vv v16, v17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
rori x14, x16, 42
vaeskf2.vi v20, v16, 7
li x9, 2415919056
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x13, (x9)
li x12, 2415919047
amoand.h.aqrl x14, x14, (x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.h.l f19, x16, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1023 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.h f18, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
czero.nez x19, x14, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x16, 7
vfwcvtbf16.f.f.v v13, v14, v0.t
li x11, 2415919034
vsuxseg4ei64.v v17, (x11), v17
li x9, 2415919065
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amocas.q.aqrl x20, x14, (x9)
li x2, 2415919037
c.lwsp x13, 0(sp)
vor.vi v18, v18, -1
c.addi16sp sp, 16
li x8, 2415919055
cbo.flush (x8)
li x9, 2415919064
cbo.zero (x9)
vaesdm.vv v14, v19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sm4ks x18, x15, x14, 3
xperm8 x18, x15, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 0(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
aes64ks2 x20, x19, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
sm3p1 x13, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x18, x16, (x8)
li x13, 143
csrrw x15, fcsr, x13
fcvt.w.d x13, f17, rup
csrrs x13, fflags, x0
xperm8 x13, x17, x18
lpad 0
slliw x18, x20, 23
li x9, 2415919046
vlsseg8e8.v v17, (x9), x16, v0.t
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x16
lpad 0
lpad 0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1023 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.h f13, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.h.x f14, x17
csrrs x15, fflags, x0
fli.h f19, 3.0
csrrs x13, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.h f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
vclmulh.vv v17, v17, v19, v0.t
fround.s f13, f15, dyn
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x14, x16, x14
c.ebreak
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, 1566
li x12, 2415919032
c.lbu x15, 3(x12)
vrev8.v v15, v17
li x9, 2415919053
hlv.bu x20, 0(x9)
fcvt.l.h x17, f19, dyn
csrrs x14, fflags, x0
fcvt.w.s x20, f17, dyn
csrrs x18, fflags, x0
vclmulh.vx v19, v13, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
andi x19, x19, 1482
sha256sum1 x20, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x17, -766
c.or x14, x15
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.h.s f19, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sha256sum0 x18, x17
mop.r.19 x17, x15
li x11, 2415919036
vse64.v v18, (x11), v0.t
vmsleu.vi v19, v19, -5, v0.t
feq.h x17, f19, f18
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
aes64es x15, x14, x18
fmsub.s f14, f20, f13, f16, dyn
csrrs x14, fflags, x0
clmulr x18, x19, x19
li x10, 2415919069
vlsseg8e32.v v20, (x10), x15, v0.t
c.sext.h x15
li x20, -1 # SDModel boundary_value: integer boundary operand
czero.nez x15, x20, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
slti x19, x15, 941
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.h x14, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
lpad 0
cpopw x18, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
clmulr x13, x15, x20
li x9, 2415919053
c.sh x15, 0(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x14, fflags, x0
minu x14, x13, x15
vwsll.vx v20, v20, x17, v0.t
fsgnj.h f14, f13, f20
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
amoand.h x20, x19, (x11)
li x12, 2415919063
amocas.q.aq x18, x14, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64ds x20, x19, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clmulr x20, x13, x16
li x11, 2415919056
amomaxu.h.aq x15, x19, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fldsp f15, 8(sp)
csrrs x13, fflags, x0
vnclipu.wi v13, v13, 18
packh x19, x17, x13
czero.eqz x17, x20, x15
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.h f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.h f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.h.w f13, x19, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
rolw x18, x19, x19
li x12, 2415919062
ld x19, 13(x12)
aes64ks2 x19, x17, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.h.l f18, x16, rtz
csrrs x13, fflags, x0
c.li x20, 13
li x12, 2415919072
vsoxseg7ei32.v v14, (x12), v19, v0.t
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hsv.w x20, 0(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64es x19, x13, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
aes64im x15, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
orn x20, x17, x16
li x20, 1239519558662155654
csrrc x17, cycle, x20
li x10, 2415919046
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x18, x13, (x10)
vmfge.vf v18, v15, f15
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sm3p0 x18, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x11, 2415919058
vlseg8e16.v v13, (x11), v0.t
clz x20, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fsdsp f16, 0(sp)
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 45
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x13, x18, x19
li x8, 2415919042
amoand.d.aq x18, x20, (x8)
sllw x16, x19, x19
fsgnj.h f14, f16, f20
csrrs x17, fflags, x0
li x9, 2415919042
vse64.v v15, (x9)
vbrev8.v v20, v20, v0.t
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
packw x14, x13, x16
fmsub.s f17, f17, f20, f19, rtz
csrrs x17, fflags, x0
fence.i
sm3p1 x14, x14
vclmulh.vx v16, v19, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
c.lh x13, 0(x11)
li x11, 2415919042
hlv.b x13, 0(x11)
fnmadd.h f16, f14, f18, f17, dyn
csrrs x19, fflags, x0
zext.h x15, x19
li x10, 2415919064
lh x20, 12(x10)
vsm3c.vi v14, v14, 30
li x11, 2415919054
lwu x18, 10(x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clmulr x16, x17, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
cpop x16, x18
vrev8.v v20, v17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
amoxor.h.aq x19, x18, (x10)
li x11, 2415919061
sw x18, 6(x11)
froundnx.h f13, f13, rne
csrrs x19, fflags, x0
li x9, 2415919044
vlseg8e16ff.v v13, (x9), v0.t
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x17, x18, x20
mop.rr.0 x13, x15, x19
fsub.h f13, f15, f19, dyn
csrrs x16, fflags, x0
li x10, 2415919059
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amocas.d.aqrl x18, x14, (x10)
li x9, 2415919045
vluxseg8ei8.v v18, (x9), v19, v0.t
slli.uw x17, x19, 23
vfncvtbf16.f.f.w v19, v15
li x8, 2415919072
amocas.w.aqrl x18, x13, (x8)
sllw x16, x13, x16
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.h.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
lpad 0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
minu x18, x14, x18
li x9, 2415919056
vl2re16.v v18, (x9)
fcvt.lu.d x14, f18, dyn
csrrs x18, fflags, x0
fcvt.lu.h x15, f14, dyn
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fld f15, 0(x10)
csrrs x13, fflags, x0
vfmsub.vf v14, f15, v16, v0.t
csrrs x13, fflags, x0
sha256sum0 x15, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sha256sig0 x16, x13
aes64ks2 x19, x18, x17
c.add x20, x17
li x10, 2415919061
amocas.w.aqrl x15, x16, (x10)
li x2, 2415919048
c.ldsp x18, 0(sp)
aes64ks2 x14, x15, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
aes64esm x14, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
vwsll.vx v19, v18, x15
vsha2cl.vv v18, v14, v18
fmax.s f14, f20, f18
csrrs x14, fflags, x0
mop.r.11 x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 10(x8)
vfwcvtbf16.f.f.v v17, v15, v0.t
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sha512sig0 x14, x17
li x10, 2415919052
cbo.clean (x10)
vctz.v v16, v20
mop.rr.2 x17, x13, x18
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hlv.w x18, 0(x12)
fmadd.s f20, f16, f14, f17, rne
csrrs x14, fflags, x0
vclmul.vx v14, v17, x15, v0.t
li x8, 2415919054
vlseg8e8ff.v v17, (x8), v0.t
vfwnmacc.vf v16, f18, v20
csrrs x20, fflags, x0
vsha2ch.vv v19, v16, v20
vfwmaccbf16.vv v15, v18, v19
vaesdm.vv v16, v15
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fsd f13, 16(x11)
csrrs x14, fflags, x0
fsgnjn.s f15, f15, f19
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
amomin.h.rl x18, x20, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
vsm4k.vi v15, v17, 26
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x20, x20
fcvt.bf16.s f13, f17, rdn
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clmulr x20, x19, x13
li x8, 2415919036
amoor.w x15, x16, (x8)
fence.i
li x8, 2415919041
vsuxseg2ei16.v v13, (x8), v19, v0.t
vclmulh.vv v20, v18, v13, v0.t
c.nop
fcvt.h.w f14, x20, dyn
csrrs x17, fflags, x0
vclmulh.vx v18, v15, x14
czero.eqz x14, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.h f13, f13, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919072
vluxei64.v v20, (x11), v19, v0.t
li x2, 2415919066
c.fsdsp f13, 0(sp)
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amocas.w x20, x13, (x9)
li x8, 64512 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 64512 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.h f17, f16, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
vfwmaccbf16.vv v14, v20, v18, v0.t
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 8(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
mulw x14, x18, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -215331961718801152 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -8116768570255186626 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
aes64es x20, x19, x19
vrol.vv v15, v16, v20, v0.t
li x12, 2415919062
hsv.d x15, 0(x12)
li x10, 2415919071
vssseg3e64.v v18, (x10), x18, v0.t
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fld f13, 0(x8)
csrrs x15, fflags, x0
li x11, 2415919069
amominu.b x15, x16, (x11)
vror.vv v17, v19, v14, v0.t
or x16, x14, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amocas.w.rl x20, x16, (x11)
fcvt.bf16.s f13, f15, dyn
csrrs x14, fflags, x0
li x10, 2415919049
amominu.d.rl x20, x19, (x10)
vrol.vx v15, v13, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
vwaddu.vv v14, v14, v15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x13, -225
srai x18, x19, 39
vnclipu.wv v16, v19, v16, v0.t
li x10, 2415919049
vlseg8e32ff.v v17, (x10), v0.t
vfmin.vf v17, v16, f17, v0.t
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, rdn
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x20, x14, 58
li x9, 2415919046
lwu x16, 1(x9)
lui x20, 823296
li x17, -1 # SDModel boundary_value: integer boundary operand
pack x13, x17, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fsd f14, 0(x8)
csrrs x20, fflags, x0
li x11, 2415919034
vsoxseg6ei8.v v14, (x11), v20
vror.vv v13, v18, v18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
c.lhu x13, 0(x10)
li x9, 2415919038
vl4re32.v v15, (x9)
li x8, 32641 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.bf16 f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x19, (x11)
li x11, 2415919052
vluxseg8ei32.v v18, (x11), v14, v0.t
froundnx.s f14, f14, dyn
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amoand.b.aq x13, x15, (x12)
fltq.s x14, f19, f15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
vmsne.vv v14, v19, v16
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fsd f13, 8(x9)
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 21
sllw x19, x14, x16
li x10, 2415919069
c.lw x15, 0(x10)
vmsif.m v13, v15, v0.t
li x11, 2415919049
amocas.w.rl x18, x13, (x11)
vsha2ms.vv v15, v15, v16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 16-byte access
amocas.q.rl x18, x16, (x10)
vclmul.vv v20, v20, v16
vfwmaccbf16.vv v13, v15, v16
li x12, 2415919051
vssseg7e8.v v16, (x12), x19
li x14, -1 # SDModel boundary_value: integer boundary operand
sm4ks x19, x14, x19, 0
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x14
vwsll.vv v19, v13, v13
li x11, 2415919066
cbo.flush (x11)
fminm.h f19, f14, f17
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
aes64es x13, x16, x15
fmax.s f20, f18, f14
csrrs x14, fflags, x0
vror.vx v13, v15, x16
fadd.s f14, f19, f20, rmm
csrrs x16, fflags, x0
vclmulh.vx v19, v13, x16, v0.t
li x12, 2415919045
vsseg6e32.v v14, (x12), v0.t
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hsv.h x19, 0(x9)
fcvt.l.s x15, f13, rmm
csrrs x16, fflags, x0
fmv.w.x f14, x14
csrrs x20, fflags, x0
bseti x15, x18, 40
fcvt.wu.d x19, f18, dyn
csrrs x20, fflags, x0
vmandn.mm v14, v14, v20
li x19, 0 # SDModel boundary_value: integer boundary operand
xperm4 x17, x19, x15
vor.vi v16, v19, -16, v0.t
fminm.s f15, f18, f13
csrrs x16, fflags, x0
fsqrt.s f20, f13, rne
csrrs x13, fflags, x0
fdiv.d f15, f14, f16, rup
csrrs x16, fflags, x0
flt.d x13, f20, f13
csrrs x16, fflags, x0
li x12, 2415919054
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.h.aqrl x14, x20, (x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
minu x16, x20, x13
li x2, 2415919044
c.fldsp f15, 16(sp)
csrrs x20, fflags, x0
li x10, 2415919072
amomax.h.aq x13, x15, (x10)
vbrev8.v v16, v20, v0.t
li x15, 1 # SDModel boundary_value: integer boundary operand
c.not x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x19, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x14, x20, (x11)
vctz.v v18, v20
vsha2ch.vv v19, v18, v14
li x11, 2415919039
hlv.w x20, 0(x11)
sha256sig0 x14, x15
li x11, 2415919071
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x16, (x11)
vsra.vx v13, v15, x16, v0.t
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
sha512sig1 x19, x13
li x12, 2415919063
vlseg8e8.v v20, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hsv.w x15, 0(x11)
fsgnj.s f19, f13, f18
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x18, 437
li x16, 0 # SDModel boundary_value: integer boundary operand
bseti x13, x16, 38
c.sext.b x15
li x9, 2415919063
vle64.v v14, (x9), v0.t
vwsub.vv v20, v19, v18, v0.t
li x17, 0 # SDModel boundary_value: integer boundary operand
ctz x19, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xnor x14, x19, x20
li x9, 2415919044
cbo.inval (x9)
add x18, x13, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x13, x17, (x10)
fltq.h x15, f13, f19
csrrs x16, fflags, x0
li x9, 2415919064
vse32.v v13, (x9), v0.t
li x8, 2415919040
c.lbu x13, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919063
cbo.zero (x11)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 7(x8)
div x14, x15, x18
vror.vi v13, v18, 35, v0.t
li x8, 2415919051
li x18, 0 # SDModel boundary_value: integer boundary operand
amocas.q.aqrl x18, x16, (x8)
li x10, 2415919038
amoswap.d.aq x13, x16, (x10)
li x11, 2415919046
hsv.b x20, 0(x11)
c.li x14, -11
fence.i
li x8, 2415919072
vlse8.v v17, (x8), x20
pack x18, x18, x13
czero.nez x17, x13, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x13
fcvt.h.d f18, f13, dyn
csrrs x17, fflags, x0
fli.d f16, 0.75
csrrs x18, fflags, x0
froundnx.d f15, f16, dyn
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
packh x17, x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032
vlsseg5e32.v v18, (x8), x20
li x11, 2415919038
vle8.v v20, (x11)
feq.d x18, f16, f13
csrrs x15, fflags, x0
fcvt.d.s f16, f15
csrrs x13, fflags, x0
vsm3c.vi v13, v20, 11
li x11, 2415919045
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x17, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
czero.eqz x15, x19, x14
li x8, 2415919062
vssseg3e8.v v15, (x8), x19, v0.t
sm4ed x18, x15, x16, 1
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x15, x20, (x10)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clmulh x16, x15, x18
c.add x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f13, f16, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
xperm8 x13, x13, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x19, x20, x14
sha256sig1 x16, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
czero.eqz x13, x15, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x19, 19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clmulr x17, x16, x19
vfncvt.f.f.w v18, v18, v0.t
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.h.d f15, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919040
vlsseg4e64.v v19, (x8), x16, v0.t
vcpop.v v15, v14
li x12, 2415919055
vloxseg2ei64.v v18, (x12), v13
vfncvtbf16.f.f.w v16, v15
vsm3c.vi v19, v15, 30
fmv.x.w x18, f17
csrrs x16, fflags, x0
lpad 0
li x11, 2415919072
vl8re8.v v16, (x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
pack x14, x14, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
sm4ed x15, x18, x20, 2
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x20
aes64ds x13, x19, x16
vwaddu.wx v17, v18, x20, v0.t
vclmulh.vv v13, v13, v16
vsm3me.vv v19, v16, v14
vandn.vx v13, v20, x17, v0.t
vfwmaccbf16.vf v14, f19, v15, v0.t
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
czero.eqz x14, x15, x19
fnmsub.h f14, f16, f18, f14, rne
csrrs x19, fflags, x0
mop.r.14 x17, x18
csrrsi x19, fflags, 8
li x19, 0 # SDModel boundary_value: integer boundary operand
xperm8 x13, x19, x13
c.zext.h x13
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x14, x15
vgmul.vv v19, v19
li x13, 1 # SDModel boundary_value: integer boundary operand
clmulr x18, x13, x18
remw x16, x17, x18
li x9, 2415919059
amoxor.w x20, x16, (x9)
fcvt.lu.s x13, f17, rdn
csrrs x20, fflags, x0
vsha2cl.vv v17, v16, v20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, dyn
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
flh f13, 9(x10)
csrrs x16, fflags, x0
vsm4r.vs v18, v19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
rolw x16, x19, x18
cpopw x14, x17
fcvt.lu.s x17, f15, rup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.h f15, f13, f18, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.bf16.s f17, f19, dyn
csrrs x18, fflags, x0
mulh x13, x16, x17
fle.d x15, f20, f13
csrrs x18, fflags, x0
fence.i
fence.i
li x12, 2415919050
cbo.zero (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x16, x18
vror.vv v18, v17, v16
fmin.h f19, f13, f17
csrrs x18, fflags, x0
li x9, 2415919038
vloxseg7ei8.v v13, (x9), v18, v0.t
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x19, x15
fence.i
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.h x15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
roriw x14, x16, 28
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
c.sh x15, 0(x10)
c.and x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919064
amominu.w.aqrl x20, x15, (x12)
li x10, 2415919062
amoxor.w x20, x15, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919052
c.fld f15, 0(x9)
csrrs x19, fflags, x0
srl x16, x14, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
aes64ds x14, x14, x15
li x2, 2415919051
c.sdsp x19, 0(sp)
fence ir, iow
c.addw x14, x15
fsqrt.s f18, f19, rne
csrrs x13, fflags, x0
clz x14, x20
vfwnmsac.vf v18, f17, v13, v0.t
csrrs x20, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.h f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
aes64ds x15, x17, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
czero.eqz x20, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
vclmul.vv v19, v17, v14, v0.t
vfwcvt.f.xu.v v20, v13
fmsub.s f15, f19, f19, f16, rmm
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
amoxor.h.aq x16, x19, (x8)
lui x19, 487424
li x20, 0 # SDModel boundary_value: integer boundary operand
sha256sig1 x13, x20
lpad 0
fli.h f19, 0x1.0p-15
csrrs x17, fflags, x0
vsha2ch.vv v17, v18, v15
c.and x13, x13
vfwcvtbf16.f.f.v v19, v20
mop.r.17 x14, x19
fnmsub.d f19, f17, f19, f19, dyn
csrrs x19, fflags, x0
li x12, 2415919055
c.sb x13, 0(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
czero.eqz x20, x14, x18
vbrev.v v20, v16
li x8, 2415919067
amoswap.d.rl x17, x20, (x8)
vaadd.vx v15, v13, x15, v0.t
sm4ks x13, x15, x19, 3
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64ks1i x18, x16, 8
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fldsp f16, 16(sp)
csrrs x14, fflags, x0
li x8, 2415919039
amominu.h.aqrl x18, x13, (x8)
li x10, 2415919033
amocas.w.aq x19, x14, (x10)
vgmul.vv v20, v20
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 12(sp)
vaesdm.vv v18, v16
vfmin.vv v20, v20, v17
slli x19, x13, 54
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64dsm x17, x15, x15
fence.i
vfncvtbf16.f.f.w v15, v19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amomaxu.b x15, x17, (x10)
li x11, 2415919046
vsseg3e64.v v15, (x11)
vsm4r.vs v18, v18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
amocas.h.rl x18, x19, (x11)
li x2, 2415919067
c.fsdsp f20, 16(sp)
csrrs x19, fflags, x0
li x12, 2415919041
hlvx.wu x19, 0(x12)
vbrev.v v19, v14, v0.t
li x20, -1 # SDModel boundary_value: integer boundary operand
sha256sig1 x20, x20
aes64ds x17, x15, x19
vfwcvtbf16.f.f.v v17, v20
fcvt.s.wu f19, x15, rne
csrrs x13, fflags, x0
aes64ds x19, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 17999 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 56620 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.h f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
clmul x17, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 939581067 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 398289935 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
vmin.vx v17, v15, x14
li x12, 2415919057
amoadd.d x18, x14, (x12)
fadd.h f20, f20, f18, rtz
csrrs x18, fflags, x0
fcvt.wu.s x13, f17, rne
csrrs x17, fflags, x0
li x8, 2415919038
vsuxseg5ei32.v v16, (x8), v15, v0.t
fmul.h f14, f15, f15, dyn
csrrs x14, fflags, x0
li x11, 2415919072
flh f18, 9(x11)
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64esm x17, x18, x18
sha512sig0 x14, x16
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.h f16, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919064
cbo.clean (x9)
fnmadd.d f19, f13, f13, f14, rdn
csrrs x20, fflags, x0
fcvt.lu.d x13, f13, rtz
csrrs x14, fflags, x0
li x9, 2415919050
amoswap.w.aq x16, x14, (x9)
li x10, 2415919051
vssseg5e32.v v14, (x10), x16
fnmsub.h f14, f14, f18, f19, rtz
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xperm4 x15, x17, x16
c.addi16sp sp, 16
vclmul.vv v16, v14, v14, v0.t
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.h x15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x18, f16, f15
csrrs x14, fflags, x0
sh2add.uw x18, x14, x19
vror.vi v16, v16, 60, v0.t
li x10, 2415919062
vsse32.v v13, (x10), x18
li x10, 2415919049
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.b.aqrl x15, x15, (x10)
c.mv x14, x19
vfcvt.rtz.xu.f.v v20, v14, v0.t
sha512sum0 x15, x20
vghsh.vv v16, v13, v17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, dyn
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x20
vwadd.wv v14, v13, v17
li x11, 2415919062
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x20, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919051
vl4re8.v v18, (x10)
vwsub.vx v13, v13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919051
vsseg4e32.v v18, (x11), v0.t
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clmulr x16, x19, x16
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.h.s f20, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
rev8 x15, x18
sh2add x18, x19, x16
fmul.h f18, f17, f20, rne
csrrs x19, fflags, x0
sm4ed x14, x14, x15, 0
vfcvt.xu.f.v v15, v17, v0.t
fli.d f17, 0x1.0p-8
csrrs x20, fflags, x0
li x10, 2415919064
vloxseg3ei8.v v13, (x10), v15
vaesdm.vv v20, v13
ror x16, x16, x19
fmin.d f13, f17, f15
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
packw x14, x15, x16
lui x20, 57344
vfncvtbf16.f.f.w v17, v20, v0.t
li x9, 2415919060
amoswap.w.aq x19, x19, (x9)
li x8, 2415919071
amoxor.h.rl x13, x15, (x8)
fround.h f15, f16, rtz
csrrs x20, fflags, x0
c.mul x15, x14
sm3p1 x20, x15
li x9, 2415919060
amoor.d.aqrl x15, x17, (x9)
pack x16, x14, x20
cpopw x20, x16
li x10, 2415919046
vsoxseg7ei8.v v17, (x10), v17
fli.h f19, 0x1.0p-3
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x20, x19
vgmul.vv v15, v19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x20, 19
vmv4r.v v16, v20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
aes64ks2 x18, x15, x16
csrrsi x16, mcause, 15
fence ow, i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
vaesdm.vs v20, v15
vaesem.vv v13, v14
aes64es x14, x16, x17
sha512sig1 x16, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fldsp f17, 0(sp)
csrrs x20, fflags, x0
vsm3c.vi v18, v18, 14
li x10, 2415919032
amoxor.w.aq x17, x18, (x10)
fclass.s x13, f16
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
xperm4 x17, x14, x18
fmaxm.s f14, f17, f20
csrrs x16, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 13(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
amomaxu.h x15, x19, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
xperm4 x19, x13, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64es x20, x16, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x16, 924
fround.h f20, f20, rmm
csrrs x20, fflags, x0
packw x17, x19, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amoor.b.aq x20, x15, (x10)
addi x16, x20, -800
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
xperm4 x15, x17, x15
li x10, 2415919039
cbo.zero (x10)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 12(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
clmulr x18, x13, x15
fence orw, rw
li x11, 2415919042
hlvx.wu x14, 0(x11)
aes64ds x15, x13, x20
ror x14, x14, x17
li x11, 2415919064
vsoxseg4ei16.v v18, (x11), v19
vfwmaccbf16.vf v19, f17, v15
csrrs x16, fflags, x0
xnor x14, x17, x16
fmadd.s f15, f17, f14, f18, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 31743 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 31743 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.h f13, f15, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x17, f13, f13
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f16, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
vwsub.vx v13, v18, x16, v0.t
li x11, 2415919068
amomin.w x18, x15, (x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
aes64ks2 x17, x17, x15
vsha2cl.vv v17, v20, v20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
mop.r.18 x19, x19
li x12, 2415919066
vlseg5e16ff.v v18, (x12)
li x12, 2415919068
fsh f19, 8(x12)
csrrs x19, fflags, x0
li x11, 2415919058
vluxseg5ei32.v v15, (x11), v19
vfsub.vf v16, v14, f14
csrrs x18, fflags, x0
li x9, 2415919056
vlsseg6e32.v v15, (x9), x17, v0.t
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f16, f13, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x17
and x20, x17, x18
li x9, 2415919069
vlsseg3e8.v v16, (x9), x17
fcvt.h.w f19, x19, rup
csrrs x19, fflags, x0
li x8, 2415919070
vsseg7e32.v v19, (x8), v0.t
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
czero.nez x14, x16, x16
fmsub.s f15, f19, f14, f14, dyn
csrrs x14, fflags, x0
fmaxm.d f13, f18, f19
csrrs x18, fflags, x0
vfwcvtbf16.f.f.v v14, v16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64im x15, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sha256sum0 x15, x14
mul x16, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919057
vlse16.v v19, (x8), x15
li x12, 2415919072
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.b.aqrl x20, x18, (x12)
li x8, 31744 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 64512 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.h f15, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
roriw x15, x16, 8
vsra.vv v14, v14, v17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033
vsoxseg7ei32.v v16, (x12), v14, v0.t
li x15, 1 # SDModel boundary_value: integer boundary operand
clmulr x14, x15, x13
sm4ed x16, x18, x17, 1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x17, 609
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, -8
slli x19, x17, 26
li x15, 0 # SDModel boundary_value: integer boundary operand
c.not x15
fcvt.d.l f20, x19, rup
csrrs x20, fflags, x0
vgmul.vv v17, v15
vghsh.vv v20, v19, v13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
aes64esm x18, x20, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x13, x18
li x8, 32641 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.bf16 f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919070
c.lh x14, 0(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x13
li x11, 2415919063
cbo.zero (x11)
li x8, 2415919042
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x17, (x8)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x19, x17
fle.d x19, f16, f17
csrrs x15, fflags, x0
vsha2ch.vv v15, v18, v17
li x11, 2415919055
flh f14, 9(x11)
csrrs x13, fflags, x0
vsll.vx v13, v14, x16, v0.t
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
sm3p0 x15, x19
fcvt.lu.d x13, f15, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
lpad 0
vclmul.vx v18, v14, x13, v0.t
c.mv x18, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x17, x17
mop.rr.6 x20, x15, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64ks2 x16, x16, x19
vgmul.vv v15, v14
li x10, 2415919032
vlseg6e16.v v13, (x10), v0.t
fcvt.s.lu f19, x20, rne
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x14, x20, 63
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919038
vluxseg3ei16.v v15, (x11), v14, v0.t
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, dyn
csrrs x18, fflags, x0
mop.r.28 x13, x16
li x2, 2415919062
c.lwsp x19, 16(sp)
vaesef.vv v20, v19
li x8, 2415919068
vlse8.v v15, (x8), x20
vfwmaccbf16.vf v17, f18, v15
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x17, -31
li x9, 2415919058
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x20, (x9)
vfwmsac.vv v14, v17, v14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amoswap.b.aq x15, x14, (x8)
li x12, 2415919034
vlsseg8e32.v v14, (x12), x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hlv.wu x16, 0(x9)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
fmadd.d f20, f18, f17, f18, rtz
csrrs x18, fflags, x0
sm4ks x15, x16, x14, 0
zext.h x20, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f17, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clmulr x15, x15, x14
li x9, 2415919055
cbo.inval (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
binv x14, x15, x14
lpad 0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
pack x17, x20, x14
vaesdm.vs v14, v20
vfmv.v.f v18, f20
csrrs x18, fflags, x0
viota.m v19, v17, v0.t
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
czero.eqz x14, x19, x18
mop.rr.3 x15, x13, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
xperm8 x16, x18, x17
sllw x20, x16, x15
li x9, 2415919038
cbo.inval (x9)
li x11, 2415919057
li x20, -1 # SDModel boundary_value: integer boundary operand
amoxor.b.aqrl x20, x16, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clmulr x15, x18, x15
fleq.h x17, f19, f17
csrrs x19, fflags, x0
fsgnj.s f17, f19, f13
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
amoand.h.aq x16, x16, (x11)
li x12, 2415919052
vssseg4e64.v v13, (x12), x17
fcvt.s.lu f17, x16, rtz
csrrs x14, fflags, x0
lpad 0
li x11, 2415919050
cbo.zero (x11)
aes64ks2 x18, x14, x16
fmax.d f17, f15, f14
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x19, 17
sha512sum0 x19, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
rori x17, x17, 51
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 14(x10)
sha256sig0 x20, x15
li x12, 2415919057
vsuxseg8ei32.v v18, (x12), v14, v0.t
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.h f14, f13, rne
csrrs x16, fflags, x0
vclmul.vx v16, v18, x19
vclmul.vv v16, v19, v19, v0.t
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919057
fsw f18, 4(x10)
csrrs x19, fflags, x0
li x8, 2415919050
vlseg5e32ff.v v13, (x8), v0.t
li x9, 2415919044
hlvx.hu x13, 0(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xperm8 x16, x16, x19
li x8, 2415919069
vsoxseg7ei64.v v19, (x8), v16, v0.t
li x10, 2415919070
hsv.d x20, 0(x10)
li x12, 2415919052
vsoxseg7ei16.v v18, (x12), v15, v0.t
li x12, 2415919048
vl2re16.v v16, (x12)
fsgnjx.d f14, f20, f19
csrrs x15, fflags, x0
vwsll.vi v15, v18, 2
li x9, 2415919039
vlse16.v v17, (x9), x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
clmulh x16, x14, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hlvx.hu x18, 0(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, -18
ori x15, x19, -1862
sha512sum1 x14, x18
fli.d f17, 1.0
csrrs x20, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
sm3p0 x16, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
amomin.h.rl x14, x18, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
amoadd.h x14, x16, (x11)
fcvt.h.d f18, f20, dyn
csrrs x16, fflags, x0
li x11, 2415919054
amoswap.d.aq x18, x14, (x11)
vwredsum.vs v20, v19, v18, v0.t
c.xor x13, x15
li x12, 2415919069
amoswap.b.rl x15, x14, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amoxor.b.rl x17, x16, (x12)
li x12, 2415919055
vluxseg2ei8.v v19, (x12), v20, v0.t
li x11, 2415919035
lw x19, 8(x11)
xnor x15, x18, x16
bext x14, x18, x13
fcvt.l.h x19, f16, rup
csrrs x16, fflags, x0
c.addiw x19, 26
srlw x16, x15, x14
vwsll.vv v16, v15, v16, v0.t
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.h.x f20, x16
csrrs x18, fflags, x0
vfredmax.vs v17, v20, v15
fcvt.s.bf16 f15, f15
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amocas.d x18, x18, (x12)
vaesem.vs v13, v15
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f17, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
vslide1up.vx v14, v16, x19, v0.t
vclz.v v16, v13, v0.t
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
aes64im x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1023 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.h f14, f13, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919038
cbo.clean (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
aes64ds x20, x14, x16
li x9, 2415919063
hlvx.hu x13, 0(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
rol x14, x14, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
sm4ks x17, x13, x17, 2
pack x16, x19, x20
fmsub.s f16, f15, f14, f20, rup
csrrs x13, fflags, x0
fclass.d x18, f14
csrrs x18, fflags, x0
vfncvtbf16.f.f.w v19, v15, v0.t
fclass.d x13, f20
csrrs x15, fflags, x0
vwsll.vv v18, v15, v15, v0.t
fence.i
fadd.s f18, f15, f16, dyn
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f18, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919064
vsuxseg7ei64.v v18, (x12), v16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x17, (x10)
li x11, 2415919059
amomin.b.aqrl x15, x14, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 6509650973677303641 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6420268770226190476 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
bset x14, x17, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
add.uw x14, x19, x18
li x8, 32641 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.bf16.s f19, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919057
hlv.wu x16, 0(x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x17, x18, 7
vdivu.vx v20, v17, x19, v0.t
vsha2ch.vv v16, v13, v16
divu x20, x13, x16
vsm4k.vi v14, v14, 8
li x8, 32641 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.bf16 f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x15, x19, 2
vsbc.vvm v19, v16, v16, v0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x11, 2415919054
amoadd.h.aq x20, x18, (x11)
fcvt.bf16.s f19, f20, rtz
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
amominu.h x15, x16, (x9)
fence.i
fcvt.wu.d x15, f17, rne
csrrs x15, fflags, x0
li x12, 2415919045
cbo.zero (x12)
li x8, 32704 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.bf16.s f18, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.s x18, f19, dyn
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
czero.eqz x16, x19, x19
sha256sum0 x20, x20
li x12, 2415919053
c.fld f13, 16(x12)
csrrs x13, fflags, x0
fcvt.h.wu f18, x18, dyn
csrrs x20, fflags, x0
li x10, 2415919049
amocas.h.aqrl x16, x15, (x10)
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.h f15, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x20, x19, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.b x18, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 31
vaesem.vv v20, v18
fadd.d f18, f15, f20, rup
csrrs x14, fflags, x0
li x8, 2415919053
amominu.b.aq x17, x14, (x8)
li x9, 2415919060
vlm.v v15, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x20, x14, x15
li x8, 2415919043
vlsseg5e32.v v16, (x8), x15
vsm4k.vi v18, v20, 3
li x18, 1 # SDModel boundary_value: integer boundary operand
rolw x15, x18, x20
vfmin.vf v19, v15, f19, v0.t
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64esm x20, x18, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x16, x15, 24
fcvt.s.bf16 f14, f13
csrrs x18, fflags, x0
froundnx.d f15, f19, rne
csrrs x15, fflags, x0
vfncvtbf16.f.f.w v18, v20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.not x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
aes64esm x20, x19, x19
fence.i
li x8, 2415919039
hlv.wu x17, 0(x8)
li x9, 2415919056
ld x18, 14(x9)
li x12, 2415919053
amoswap.w.aq x14, x16, (x12)
li x12, 2415919070
amoswap.d x13, x15, (x12)
fnmsub.s f13, f14, f19, f19, rmm
csrrs x13, fflags, x0
li x12, 2415919062
hsv.d x18, 0(x12)
sll x18, x15, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hsv.h x15, 0(x12)
roriw x13, x20, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.h f14, f13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.h x19, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
vwsll.vi v15, v15, 10, v0.t
vzext.vf8 v14, v13
li x19, 0 # SDModel boundary_value: integer boundary operand
czero.eqz x20, x19, x19
mop.r.6 x19, x17
vsha2ch.vv v15, v16, v20
li x11, 2415919061
vsoxseg2ei64.v v20, (x11), v19, v0.t
li x10, 2415919037
amomaxu.b x14, x19, (x10)
zext.h x20, x17
add.uw x17, x16, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64es x19, x14, x13
vclmul.vx v19, v15, x17
fmin.d f16, f20, f14
csrrs x16, fflags, x0
vghsh.vv v20, v19, v19
vandn.vx v16, v15, x13, v0.t
fltq.s x17, f15, f16
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
rev8 x17, x16
vsra.vi v16, v19, 16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x13, x20, x18
li x11, 2415919070
vsoxseg5ei64.v v20, (x11), v15, v0.t
or x13, x17, x20
fmv.x.h x16, f18
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.h f15, f16, f20
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x16
vfdiv.vv v18, v19, v19, v0.t
vfwmaccbf16.vf v15, f20, v14
csrrs x18, fflags, x0
li x11, 2415919040
vsoxseg2ei32.v v14, (x11), v17
fminm.d f14, f13, f20
csrrs x18, fflags, x0
packw x20, x18, x17
li x8, 32704 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.bf16.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919034
vle64.v v20, (x10), v0.t
mop.rr.3 x13, x20, x16
li x9, 2415919041
sh x18, 10(x9)
vmax.vx v15, v19, x13, v0.t
vfwsub.wv v15, v17, v18, v0.t
c.lui x19, 0xfffeb
and x20, x17, x13
fclass.d x17, f19
csrrs x16, fflags, x0
li x10, 2415919039
lbu x13, 9(x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
amomaxu.h x19, x14, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x17, x14, x18
vfwmaccbf16.vf v19, f14, v19
csrrs x19, fflags, x0
fminm.s f20, f13, f17
csrrs x17, fflags, x0
li x8, 2415919044
sh x20, 11(x8)
c.andi x15, -8
li x9, 2415919061
amoxor.h.aq x19, x13, (x9)
xor x15, x20, x18
vsha2cl.vv v20, v18, v14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.h.wu f19, x20, rtz
csrrs x20, fflags, x0
fli.d f20, 0.5
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x20, (x9)
vaesdf.vv v14, v14
vnclip.wx v17, v13, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64esm x18, x19, x17
li x9, 2415919040
amocas.w.rl x20, x13, (x9)
fmv.x.d x18, f13
csrrs x19, fflags, x0
li x10, 2415919054
li x15, -1 # SDModel boundary_value: integer boundary operand
amoswap.b.aqrl x15, x18, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x20, x17, 24
fmv.x.w x17, f20
csrrs x13, fflags, x0
aes64dsm x20, x20, x18
vgmul.vv v19, v15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
c.lhu x15, 0(x8)
vfwcvtbf16.f.f.v v19, v18
fcvt.l.d x13, f14, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.h f19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
aes64esm x18, x19, x19
clmulr x17, x16, x13
li x9, 2415919040
amocas.q x16, x16, (x9)
li x12, 2415919052
cbo.zero (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x14, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
minu x16, x16, x17
li x10, 2415919036
c.fld f13, 8(x10)
csrrs x18, fflags, x0
fsub.d f15, f20, f15, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64ds x16, x18, x16
li x9, 2415919036
lbu x15, 5(x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 17
vghsh.vv v14, v15, v18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sm4ed x19, x13, x20, 2
flt.h x17, f13, f20
csrrs x19, fflags, x0
fsgnjn.s f19, f13, f15
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919034
c.sd x14, 8(x11)
vaesem.vs v19, v18
vsha2cl.vv v14, v18, v16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x17, x16, x14
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x16, x20
li x8, 2415919065
vsuxseg5ei64.v v19, (x8), v17, v0.t
li x9, 2415919059
vlsseg2e16.v v13, (x9), x16
li x10, 2415919059
amominu.w x16, x13, (x10)
fli.s f20, 1.0
csrrs x19, fflags, x0
li x9, 2415919064
vl1re8.v v16, (x9)
vfwmaccbf16.vv v13, v16, v14
c.add x17, x14
c.ebreak
flt.d x19, f17, f15
csrrs x17, fflags, x0
li x12, 2415919067
lhu x17, 10(x12)
li x12, 2415919037
c.lh x14, 0(x12)
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.h f15, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clmulr x19, x17, x20
addw x18, x16, x20
li x12, 2415919034
sh x18, 7(x12)
li x11, 2415919035
hlv.hu x20, 0(x11)
mulhu x14, x13, x14
vfsgnjx.vv v15, v20, v20, v0.t
fcvtmod.w.d x18, f18, rtz
csrrs x13, fflags, x0
vfwmaccbf16.vv v20, v13, v15, v0.t
bseti x16, x19, 18
froundnx.s f15, f17, dyn
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x18
li x9, 2415919065
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.h.aqrl x16, x15, (x9)
li x10, 2415919065
li x14, 1 # SDModel boundary_value: integer boundary operand
amoadd.b.aqrl x14, x19, (x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x13, x13, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f17, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x19
mop.rr.6 x19, x14, x15
li x8, 2415919053
vssseg3e64.v v19, (x8), x19
li x9, 2415919054
vluxseg5ei32.v v14, (x9), v16
li x9, 2415919036
vlsseg6e32.v v15, (x9), x19, v0.t
csrrwi x13, time, 13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x13, 12
fminm.d f18, f16, f17
csrrs x20, fflags, x0
fmv.x.w x17, f19
csrrs x13, fflags, x0
clmulr x13, x16, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
sha512sig1 x13, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x19
clmulr x16, x18, x20
li x11, 2415919062
vlseg7e64.v v16, (x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clmulh x20, x20, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 28
fmadd.s f19, f18, f20, f20, dyn
csrrs x16, fflags, x0
fsgnjx.d f17, f17, f20
csrrs x18, fflags, x0
li x9, 2415919037
cbo.flush (x9)
lpad 0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amoor.b.rl x13, x19, (x8)
fmaxm.d f19, f15, f18
csrrs x13, fflags, x0
li x10, 2415919072
amomaxu.d.aq x14, x17, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x15
li x10, 2415919068
vssseg3e8.v v16, (x10), x19
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.h x15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hsv.h x20, 0(x12)
vmv.x.s x17, v13
li x8, 2415919071
hlv.b x13, 0(x8)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 12(x12)
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x20, x16, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
li x9, 2415919054
hlv.w x17, 0(x9)
vzext.vf2 v16, v20
addw x16, x14, x17
fcvt.w.s x16, f15, rdn
csrrs x20, fflags, x0
vaesef.vs v18, v16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orn x14, x13, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xperm8 x17, x20, x14
li x12, 2415919037
amoor.h.rl x19, x19, (x12)
vmaxu.vx v19, v20, x20, v0.t
bclri x13, x17, 23
vfcvt.rtz.xu.f.v v16, v18, v0.t
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.h.w f20, x13, rdn
csrrs x15, fflags, x0
mop.rr.2 x19, x18, x19
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.h x17, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amoswap.b.aq x20, x15, (x12)
fminm.h f13, f18, f20
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
rorw x16, x20, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
clmul x16, x15, x19
vfncvtbf16.f.f.w v20, v14, v0.t
srai x13, x18, 59
lpad 0
aes64dsm x17, x13, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x16, x18, x20
fadd.h f17, f17, f17, rtz
csrrs x19, fflags, x0
vaesef.vv v19, v13
li x12, 2415919071
vsoxseg5ei8.v v17, (x12), v18
li x19, -1 # SDModel boundary_value: integer boundary operand
add.uw x16, x19, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x20, fflags, x0
vfwmaccbf16.vf v16, f14, v14
csrrs x14, fflags, x0
vaesdf.vs v17, v14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
vfmax.vf v17, v17, f16, v0.t
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x16, x16, 1920
fmin.s f19, f17, f17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919043
fsd f14, 6(x8)
csrrs x18, fflags, x0
fcvt.h.w f16, x18, dyn
csrrs x17, fflags, x0
li x9, 2415919045
cbo.zero (x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
hlv.h x13, 0(x10)
bseti x19, x20, 34
li x9, 2415919047
fsd f17, 16(x9)
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 50
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
vwmacc.vx v16, x18, v20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, -3
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
addw x13, x15, x15
packw x14, x15, x14
fence irw, o
vsrl.vx v16, v19, x13, v0.t
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919069
amoor.h x16, x20, (x9)
li x11, 2415919037
amoxor.w.rl x20, x19, (x11)
vcpop.v v16, v14, v0.t
li x18, 1 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 6
fle.s x20, f16, f18
csrrs x18, fflags, x0
sra x20, x14, x13
vmadc.vim v13, v14, -10, v0
vfmsub.vf v13, f16, v20
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2642226849 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 839975802 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
bseti x14, x16, 1
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, dyn
csrrs x13, fflags, x0
aes64ds x15, x16, x19
vfadd.vf v18, v19, f13, v0.t
csrrs x15, fflags, x0
fmaxm.d f15, f18, f15
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64ks2 x20, x15, x13
divw x14, x19, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amoadd.b.aq x15, x17, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x15, x14, x14
fltq.s x15, f20, f13
csrrs x15, fflags, x0
vaesdm.vv v19, v13
li x11, 2415919054
cbo.zero (x11)
vfwcvt.f.xu.v v19, v19
li x9, 2415919050
vlseg6e8ff.v v16, (x9), v0.t
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
c.sb x13, 0(x10)
li x9, 2415919049
lhu x18, 13(x9)
li x8, 2415919052
cbo.zero (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, dyn
csrrs x19, fflags, x0
fmaxm.d f20, f20, f17
csrrs x13, fflags, x0
cpopw x18, x13
fltq.h x15, f17, f18
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
hlv.b x20, 0(x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f17, f13, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
min x19, x13, x20
aes64ks2 x14, x18, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x13, -654
vfmsub.vv v13, v17, v16
li x11, 2415919053
amominu.d.aq x13, x19, (x11)
li x9, 2415919065
amomaxu.w x13, x16, (x9)
vghsh.vv v15, v14, v16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
c.lbu x13, 0(x9)
c.nop
fnmadd.s f17, f13, f13, f16, dyn
csrrs x13, fflags, x0
li x12, 2415919036
vl2re32.v v15, (x12)
aes64ks2 x19, x19, x18
fnmsub.s f13, f16, f19, f17, rmm
csrrs x15, fflags, x0
vrol.vx v18, v15, x19
sm3p0 x14, x18
fleq.h x20, f20, f17
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x19, x18
vghsh.vv v20, v17, v19
lui x19, 176128
vsm3me.vv v17, v19, v15
flt.s x18, f16, f18
csrrs x13, fflags, x0
vfncvtbf16.f.f.w v14, v20, v0.t
li x8, 2415919060
vloxseg6ei16.v v13, (x8), v15
vwsll.vi v13, v20, 0, v0.t
clmulr x15, x18, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sm4ks x19, x13, x16, 2
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
hsv.h x18, 0(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.h.w f16, x16, dyn
csrrs x13, fflags, x0
vmadc.vim v17, v19, -3, v0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1023 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.h f13, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
vaesdf.vv v16, v18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x14, 59
vrol.vx v13, v19, x13
li x10, 2415919042
amocas.h x17, x19, (x10)
sm3p1 x18, x14
vrol.vv v14, v19, v16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 6
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amocas.b.rl x15, x13, (x11)
fli.d f20, 0.5
csrrs x18, fflags, x0
vfwmaccbf16.vv v18, v13, v15, v0.t
vfsgnjx.vf v20, v18, f19
csrrs x16, fflags, x0
fmadd.d f16, f18, f15, f14, rtz
csrrs x15, fflags, x0
c.sext.h x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919042
amominu.d.rl x13, x19, (x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
brev8 x13, x16
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.h f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.bf16.s f13, f18, dyn
csrrs x14, fflags, x0
c.xor x15, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xperm4 x14, x14, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x20, x20, (x12)
sm3p0 x14, x14
li x9, 2415919048
cbo.clean (x9)
li x10, 2415919065
c.lhu x13, 0(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64ks2 x16, x17, x18
vsrl.vi v17, v20, 15
vfwmaccbf16.vf v16, f14, v14, v0.t
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 2415919050
vl8re64.v v18, (x8)
li x9, 2415919057
c.lhu x14, 0(x9)
packh x18, x19, x20
fsgnj.s f16, f16, f20
csrrs x17, fflags, x0
vsha2ms.vv v15, v18, v19
pack x18, x19, x17
vaesef.vv v14, v16
vslidedown.vi v16, v15, 14
vaesdm.vs v15, v17
li x8, 2415919041
amominu.b x13, x15, (x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x14, x16, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amomaxu.b.rl x16, x16, (x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
packh x13, x16, x16
vghsh.vv v15, v15, v18
li x9, 2415919045
cbo.zero (x9)
fence.i
vor.vv v17, v16, v18, v0.t
sha512sig0 x18, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xperm4 x14, x19, x17
mop.rr.2 x17, x14, x14
vadd.vi v17, v19, 4
c.addi16sp sp, 16
sub x20, x18, x13
xperm8 x16, x19, x16
binvi x13, x17, 37
vsext.vf8 v13, v17, v0.t
li x8, 2415919033
cbo.zero (x8)
vfwmaccbf16.vf v14, f17, v17
csrrs x17, fflags, x0
li x10, 2415919059
hlv.b x15, 0(x10)
fmsub.h f20, f17, f17, f15, rmm
csrrs x16, fflags, x0
li x12, 2415919041
vlm.v v17, (x12)
c.lui x17, 0x5
fsgnjn.s f14, f13, f19
csrrs x15, fflags, x0
fcvt.wu.d x14, f18, rdn
csrrs x20, fflags, x0
li x10, 2415919055
fsd f19, 13(x10)
csrrs x20, fflags, x0
vclmulh.vx v13, v14, x16, v0.t
fmv.d.x f15, x19
csrrs x14, fflags, x0
aes64es x20, x19, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fsdsp f19, 0(sp)
csrrs x19, fflags, x0
vsm4k.vi v18, v17, 3
li x9, 2415919068
amoxor.d.aqrl x13, x13, (x9)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.h.w f19, x14, rtz
csrrs x13, fflags, x0
fmsub.h f19, f16, f17, f19, rdn
csrrs x15, fflags, x0
li x8, 2415919041
c.sw x14, 12(x8)
c.sext.b x15
li x11, 2415919048
fld f20, 3(x11)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f20, f16, f18, f18, rup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
amoadd.h.aq x17, x16, (x9)
andn x15, x20, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
rol x19, x13, x19
bset x17, x17, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x18, x17, -13
li x9, 2415919051
vloxei64.v v18, (x9), v16, v0.t
li x9, 2415919048
c.lhu x13, 0(x9)
vfwmaccbf16.vv v20, v17, v13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
lpad 0
li x12, 2415919061
vlsseg5e8.v v17, (x12), x18
vfwmaccbf16.vf v14, f15, v13, v0.t
csrrs x14, fflags, x0
vxor.vx v14, v15, x19, v0.t
fleq.h x13, f13, f19
csrrs x19, fflags, x0
srliw x13, x14, 13
li x8, 2415919067
c.sb x15, 2(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64dsm x19, x18, x15
c.subw x14, x14
fmax.h f20, f15, f17
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sext.b x13
vfwmaccbf16.vf v19, f13, v20
csrrs x17, fflags, x0
vfwcvtbf16.f.f.v v20, v13, v0.t
vror.vi v20, v13, 2
fnmadd.s f20, f13, f15, f13, dyn
csrrs x19, fflags, x0
vfwmaccbf16.vv v13, v16, v15, v0.t
li x11, 2415919071
flw f19, 10(x11)
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sext.b x15
bseti x16, x19, 45
vredxor.vs v17, v15, v16
sext.h x13, x16
li x9, 2415919066
cbo.flush (x9)
vwsll.vv v19, v20, v19, v0.t
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, dyn
csrrs x15, fflags, x0
li x10, 2415919036
vsseg4e8.v v14, (x10), v0.t
fmin.d f20, f15, f19
csrrs x18, fflags, x0
minu x17, x18, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x17, (x8)
li x9, 2415919052
amoswap.h.rl x13, x20, (x9)
vaesdf.vv v20, v17
rev8 x14, x18
vaesem.vv v17, v19
c.sub x13, x13
fence.i
li x11, 2415919058
amoswap.h.aq x13, x20, (x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
packh x19, x16, x16
li x8, 32641 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.bf16 f13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
vmfgt.vf v18, v18, f15
csrrs x18, fflags, x0
vclmul.vv v19, v13, v19
fmax.h f19, f18, f18
csrrs x13, fflags, x0
fcvt.wu.s x17, f18, rtz
csrrs x14, fflags, x0
li x11, 2415919069
amoxor.h.aq x15, x17, (x11)
li x11, 2415919049
sw x17, 2(x11)
c.sub x15, x15
li x8, 2415919065
hsv.w x19, 0(x8)
fnmsub.h f13, f17, f18, f15, dyn
csrrs x13, fflags, x0
vsha2cl.vv v19, v14, v15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x16, x14, (x8)
fcvt.bf16.s f19, f19, rtz
csrrs x19, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.h f15, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
vadc.vvm v15, v13, v15, v0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amomin.b x20, x20, (x10)
vror.vx v15, v19, x20
fltq.s x14, f19, f18
csrrs x17, fflags, x0
clmulr x13, x14, x18
vfwnmacc.vv v16, v18, v16, v0.t
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.h f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919067
vsuxseg3ei32.v v18, (x8), v19, v0.t
c.sub x15, x13
li x8, 2415919065
cbo.zero (x8)
vfrec7.v v13, v20, v0.t
vmfne.vv v14, v13, v16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x18, fflags, x0
li x9, 2415919035
amomin.d.rl x13, x19, (x9)
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x16, x15
fcvt.s.h f13, f20
csrrs x19, fflags, x0
li x8, 2415919040
hsv.w x18, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919051
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x19, (x11)
li x8, 32704 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.bf16.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64ks2 x18, x18, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
hlv.bu x17, 0(x8)
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.h f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919042
cbo.zero (x9)
li x12, 2415919042
vssseg2e32.v v16, (x12), x14
li x8, 2415919033
vluxseg2ei64.v v20, (x8), v20, v0.t
fence.i
li x12, 2415919053
cbo.zero (x12)
vbrev8.v v14, v13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
hlv.bu x13, 0(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
czero.eqz x13, x20, x20
binvi x17, x16, 60
vsm3c.vi v20, v17, 26
c.xor x15, x13
fcvt.h.d f18, f19, rdn
csrrs x20, fflags, x0
fmin.s f15, f15, f18
csrrs x16, fflags, x0
li x9, 2415919042
hlvx.hu x13, 0(x9)
mop.rr.7 x13, x18, x16
mulhu x13, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x13, x16, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x14, -1501
li x2, 2415919033
c.fsdsp f20, 8(sp)
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x16, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.h.w f14, x15, dyn
csrrs x16, fflags, x0
fmax.h f17, f17, f15
csrrs x15, fflags, x0
fcvt.s.d f13, f20, rdn
csrrs x20, fflags, x0
li x8, 32641 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.bf16 f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
vbrev.v v18, v14, v0.t
li x9, 2415919046
vsuxseg7ei64.v v20, (x9), v14
aes64ks1i x19, x19, 7
li x12, 2415919037
lwu x15, 4(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.h.s f20, f15, dyn
csrrs x18, fflags, x0
vaesef.vv v20, v19
li x11, 2415919036
sb x20, 16(x11)
vfmsub.vf v14, f15, v20, v0.t
csrrs x19, fflags, x0
fsqrt.h f16, f18, rtz
csrrs x17, fflags, x0
li x11, 2415919058
vsuxei16.v v19, (x11), v18
fminm.d f15, f14, f14
csrrs x17, fflags, x0
li x8, 2415919035
amocas.d.aq x20, x16, (x8)
vgmul.vv v13, v18
fltq.h x13, f17, f17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919035
hlvx.wu x20, 0(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x18, (x9)
orc.b x17, x18
li x12, 2415919068
amominu.d.rl x18, x13, (x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
xor x16, x16, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amocas.d.rl x16, x18, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
hsv.b x14, 0(x10)
fli.h f16, 8.0
csrrs x16, fflags, x0
vsha2ms.vv v17, v14, v19
vrem.vx v20, v17, x18
vsha2cl.vv v20, v15, v13
li x12, 2415919065
ld x17, 8(x12)
bset x16, x18, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x13, x13
vsm4r.vs v19, v14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x20, x20
srai x14, x18, 37
vaesef.vs v17, v13
rolw x20, x18, x17
li x9, 2415919044
c.sh x15, 0(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1023 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.h f16, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.h f13, f14, f15, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 15(x11)
csrrs x20, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.h f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence iw, iw
vwsll.vv v14, v19, v19, v0.t
li x11, 2415919051
fsd f20, 3(x11)
csrrs x14, fflags, x0
vasubu.vx v15, v19, x17, v0.t
fmadd.s f16, f18, f17, f13, dyn
csrrs x17, fflags, x0
vfwmaccbf16.vv v20, v19, v18, v0.t
li x11, 2415919070
vlseg4e16ff.v v18, (x11), v0.t
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x15, dyn
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x18, fflags, x0
li x10, 2415919067
cbo.zero (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64ks1i x19, x15, 3
vwsll.vi v13, v13, 29
c.addi16sp sp, 16
li x9, 2415919037
fsw f16, 14(x9)
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 8
sh1add x14, x13, x17
vghsh.vv v20, v19, v20
ror x16, x18, x17
fsgnjn.d f19, f16, f16
csrrs x14, fflags, x0
xor x16, x14, x14
fmaxm.h f15, f20, f19
csrrs x16, fflags, x0
fleq.s x18, f17, f14
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x15, (x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x17, x18
li x11, 2415919065
hlv.h x14, 0(x11)
vsha2ch.vv v20, v16, v20
li x9, 2415919037
amocas.h x19, x18, (x9)
fence orw, w
vmaxu.vx v18, v15, x16
csrrsi x15, mscratch, 16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x17, x16, x20
min x20, x20, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
czero.eqz x14, x14, x20
vmsof.m v17, v18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
rol x19, x16, x19
li x8, 32641 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.bf16.s f13, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
vror.vx v20, v16, x16, v0.t
vaesdf.vs v20, v19
ctzw x20, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64ks2 x16, x18, x16
vsha2ms.vv v15, v16, v16
fmul.s f16, f16, f13, rne
csrrs x16, fflags, x0
vgmul.vv v15, v17
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 10(x8)
csrrs x14, fflags, x0
packh x14, x16, x13
li x11, 2415919056
li x13, -1 # SDModel boundary_value: integer boundary operand
amocas.w.aqrl x13, x13, (x11)
vctz.v v13, v14, v0.t
c.li x17, -25
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x16, 43
li x9, 2415919064
cbo.flush (x9)
fcvt.d.h f20, f14
csrrs x17, fflags, x0
vslide1down.vx v16, v20, x18, v0.t
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, rmm
csrrs x19, fflags, x0
li x11, 2415919072
lb x17, 2(x11)
vcpop.v v15, v14, v0.t
vwsll.vx v13, v14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x15
li x12, 2415919032
hsv.d x19, 0(x12)
remu x16, x15, x20
aes64im x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sha256sig1 x14, x13
sh2add.uw x20, x14, x20
li x12, 2415919032
cbo.flush (x12)
vaesdm.vv v20, v18
vfwadd.vf v15, v13, f13, v0.t
csrrs x19, fflags, x0
vmand.mm v14, v19, v17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amocas.d.aq x18, x20, (x8)
remw x15, x14, x13
lpad 0
vmulhsu.vx v13, v17, x20, v0.t
vrev8.v v13, v13
sh3add x17, x16, x19
li x8, 2415919060
cbo.inval (x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 11
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x14, x15
fence.i
vfnmacc.vf v17, f20, v16
csrrs x19, fflags, x0
li x10, 2415919060
cbo.zero (x10)
li x12, 2415919057
amomax.h.aq x18, x14, (x12)
vfcvt.rtz.x.f.v v15, v17
mul x18, x15, x19
clmul x17, x19, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.zext.w x13
fcvt.d.l f19, x18, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f20, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
vfwcvtbf16.f.f.v v16, v15
li x9, 2415919047
cbo.zero (x9)
li x20, 1
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x15, frm, x20
sha256sig1 x14, x19
fsgnjx.h f15, f15, f15
csrrs x14, fflags, x0
vsm4r.vv v14, v20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
amoand.b.rl x19, x19, (x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.h.wu f13, x19, rmm
csrrs x15, fflags, x0
li x9, 2415919058
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x19, (x9)
li x12, 2415919063
vsuxseg5ei32.v v16, (x12), v18
lpad 0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.h f17, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
aes64es x15, x16, x15
li x9, 2415919069
vlsseg4e64.v v13, (x9), x19
li x9, 2415919046
vsseg4e8.v v13, (x9)
li x11, 2415919059
hsv.d x19, 0(x11)
vclz.v v15, v20
slliw x13, x16, 13
li x11, 2415919059
amoand.d.aq x19, x19, (x11)
vaesef.vv v16, v19
li x12, 2415919055
vse16.v v19, (x12), v0.t
aes64ks1i x13, x16, 6
clmulr x19, x19, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
xperm8 x14, x16, x20
li x10, 2415919038
c.fld f15, 8(x10)
csrrs x13, fflags, x0
sext.b x18, x14
li x8, 2415919063
sw x18, 0(x8)
vsm4k.vi v20, v13, 24
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x13, x18
li x8, 2415919066
cbo.clean (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
clmulr x13, x17, x17
mop.rr.4 x15, x19, x17
fcvt.d.h f19, f17
csrrs x19, fflags, x0
vsm4r.vs v14, v20
slliw x17, x19, 6
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x8)
sh2add x16, x16, x14
xnor x16, x15, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
hlvx.wu x17, 0(x12)
li x10, 2415919040
cbo.inval (x10)
fcvt.lu.d x18, f16, dyn
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64es x16, x19, x18
czero.eqz x14, x16, x13
mop.rr.2 x18, x14, x16
li x8, 31744 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 64512 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.h f14, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
li x12, 2415919069
vlsseg5e32.v v19, (x12), x17, v0.t
xperm4 x19, x19, x19
li x11, 2415919037
amocas.d.rl x18, x18, (x11)
sha256sig1 x13, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x14, (x11)
c.not x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.zext.b x14
vwaddu.wx v14, v16, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
c.sh x13, 0(x11)
vgmul.vv v17, v17
li x10, 2415919032
lbu x13, 12(x10)
aes64esm x15, x17, x13
vfwmaccbf16.vf v15, f19, v17, v0.t
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fsdsp f19, 0(sp)
csrrs x18, fflags, x0
vfwcvt.rtz.x.f.v v20, v17, v0.t
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
flh f13, 11(x9)
csrrs x17, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 13(x12)
remw x13, x15, x19
vwsub.wv v14, v13, v20
vsha2ms.vv v20, v20, v18
fsgnjx.d f16, f15, f17
csrrs x16, fflags, x0
li x12, 2415919058
cbo.zero (x12)
li x8, 2415919065
cbo.flush (x8)
vsm4r.vv v13, v15
li x9, 2415919056
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.b.aqrl x19, x16, (x9)
andn x19, x13, x19
divu x17, x19, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
vclmul.vv v13, v17, v14, v0.t
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.h f15, f16, f16, f19, dyn
csrrs x19, fflags, x0
vgmul.vv v13, v19
li x9, 2415919065
vlseg7e32.v v19, (x9)
vadc.vvm v17, v20, v18, v0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 16(sp)
li x8, 32641 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.bf16 f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
vaesem.vs v13, v16
fnmadd.h f16, f19, f16, f20, rmm
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x14, (x11)
brev8 x20, x20
fnmsub.h f20, f18, f16, f16, rtz
csrrs x16, fflags, x0
c.mul x15, x14
or x18, x19, x19
mulhsu x16, x16, x13
li x8, 32704 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.bf16 f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
xperm4 x15, x16, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
c.lh x15, 0(x9)
vclz.v v14, v18, v0.t
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x14, x16, 1242
li x11, 2415919044
amoxor.b x19, x20, (x11)
fence ir, or
fence.i
li x10, 2415919058
vlseg8e16.v v16, (x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x14, x16, x14
vclmul.vx v19, v15, x16
li x12, 2415919040
amoadd.h.rl x17, x16, (x12)
vwsll.vv v15, v15, v18, v0.t
fsgnjx.h f20, f17, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x19
sh3add.uw x13, x13, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x17, x13, x15
sh2add.uw x18, x16, x16
fcvt.d.l f19, x15, rtz
csrrs x17, fflags, x0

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