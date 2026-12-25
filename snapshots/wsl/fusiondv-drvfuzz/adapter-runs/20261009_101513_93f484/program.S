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
li x13, 0x74fa5b1b82dc8e53
li x14, 0x9ce69f771126fb79
li x15, 0x503b4101f2d838c1
li x16, 0x578ed9be34074f4f
li x17, 0xa78a913cd422661a
li x18, 0xc116c3f04a193bab
li x19, 0xcc7d36e15ea63357
li x20, 0x7fe6f7d1cbab9eef
li x8, 0x3634d736b06564da
fmv.d.x f13, x8
li x8, 0x6f9c68ca16652ead
fmv.d.x f14, x8
li x8, 0x7deb845737f91e0d
fmv.d.x f15, x8
li x8, 0x792fde4ebd375623
fmv.d.x f16, x8
li x8, 0x721257017f6a3d84
fmv.d.x f17, x8
li x8, 0x8c91db4ce74d928d
fmv.d.x f18, x8
li x8, 0xeb043c10f29c45ad
fmv.d.x f19, x8
li x8, 0x46b7f8bb12f93ee3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4c0e223607412f40
sd x10, 0(x9)
li x10, 0x9fc1aa786a3f3722
sd x10, 8(x9)
li x10, 0x9053c659539a074
sd x10, 16(x9)
li x10, 0x12f5ad93355fe0e7
sd x10, 24(x9)
li x10, 0x2099bf0669672fee
sd x10, 32(x9)
li x10, 0x5c0e0f6bcefde442
sd x10, 40(x9)
li x10, 0xe76272bd48488da3
sd x10, 48(x9)
li x10, 0xe3432496f24f9b1f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.d f19, f17, f13, dyn
csrrs x15, fflags, x0
remw x13, x16, x18
c.andi x15, -30
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f16, f19, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x18, 0xfffe5
divuw x20, x17, x20
li x11, 2415919063
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x19, (x11)
remw x19, x20, x18
c.li x13, 29
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x20, x19, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 8
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x16, x14, x13
fleq.d x18, f17, f20
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x18, x20
remuw x17, x13, x15
li x9, 2415919044
amoswap.d.aq x17, x20, (x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x18, x19, x18
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 11(x9)
fltq.s x17, f17, f20
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x14, x14, x18
c.xor x15, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x18, x18, x18
li x12, 2415919046
ld x17, 12(x12)
fsgnjx.d f15, f19, f14
csrrs x20, fflags, x0
c.ebreak
c.subw x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x14, x14, 35
sext.b x17, x16
li x12, 2415919063
li x18, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x16, (x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
binv x20, x17, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
or x19, x20, x16
fcvt.s.lu f16, x14, dyn
csrrs x14, fflags, x0
fdiv.s f15, f16, f15, dyn
csrrs x15, fflags, x0
fmsub.d f13, f14, f18, f18, dyn
csrrs x18, fflags, x0
remuw x18, x13, x18
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 7(x8)
li x12, 2415919054
amoand.w x13, x16, (x12)
li x10, 2415919063
amomaxu.w.aq x18, x18, (x10)
fence.i
c.srli x15, 27
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.d x18, f13, dyn
csrrs x19, fflags, x0
fcvt.lu.d x13, f17, dyn
csrrs x13, fflags, x0
li x9, 2415919055
amominu.w x17, x20, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x18, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x17, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x19, x13, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rmm
csrrs x17, fflags, x0
c.srli x14, 3
fminm.s f17, f18, f15
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f18, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f13, f20, f17
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x16, x14
ori x20, x16, -382
slli.uw x20, x13, 48
ctz x13, x16
fcvt.d.lu f19, x15, rne
csrrs x14, fflags, x0
li x12, 2415919060
lbu x20, 0(x12)
sext.h x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f17, f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.s x20, f16, f13
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f15, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f13, 0x1.0p-15
csrrs x16, fflags, x0
fdiv.d f18, f16, f15, rtz
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
fmv.x.d x15, f19
csrrs x13, fflags, x0
li x9, 2415919034
amominu.w.aq x14, x17, (x9)
fmul.s f14, f17, f16, rdn
csrrs x17, fflags, x0
fmadd.s f15, f14, f17, f18, dyn
csrrs x20, fflags, x0
fadd.s f15, f18, f15, dyn
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 0(x10)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 11(x12)
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, rtz
csrrs x13, fflags, x0
li x11, 2415919066
amomax.w.aqrl x13, x17, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
fcvt.s.l f18, x20, rtz
csrrs x17, fflags, x0
li x11, 2415919069
lhu x17, 5(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
clzw x18, x18
fcvt.wu.d x20, f16, rtz
csrrs x14, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x14, fflags, x0
sh3add x14, x19, x14
fence.i
li x8, 2415919058
lb x15, 3(x8)
remu x13, x15, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x18, -1949
fnmsub.d f15, f17, f20, f18, dyn
csrrs x14, fflags, x0
li x9, 2415919050
fsd f13, 13(x9)
csrrs x13, fflags, x0
fclass.s x17, f14
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919035
c.sd x14, 8(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
zext.h x14, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x14
subw x15, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhu x19, x19, x16
li x8, 2415919056
amoor.d x19, x17, (x8)
fmsub.d f14, f13, f13, f19, rmm
csrrs x18, fflags, x0
addi x20, x16, 1857
c.lui x13, 0xc
sll x14, x19, x18
fmul.s f19, f14, f17, rmm
csrrs x19, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x14, x14, 37
li x9, 2415919068
c.sd x15, 16(x9)
addiw x16, x17, 1861
li x14, 0 # SDModel boundary_value: integer boundary operand
sub x15, x14, x13
fli.d f18, 65536.0
csrrs x20, fflags, x0
li x9, 2415919063
sh x16, 10(x9)
c.or x14, x14
fcvt.l.d x18, f15, rup
csrrs x14, fflags, x0
fnmsub.d f13, f15, f18, f13, rdn
csrrs x19, fflags, x0
srai x20, x13, 39
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x16, x13, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x17, -278
li x8, 2415919037
c.sd x13, 16(x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 12(x12)
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x19, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x15, x19, x14
srli x13, x15, 53
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x17, x15, x20
lui x20, 770048
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slt x14, x13, x13
li x10, 2415919043
amoadd.d.aq x16, x13, (x10)
fsgnj.d f19, f15, f20
csrrs x20, fflags, x0
fcvt.lu.d x17, f15, dyn
csrrs x18, fflags, x0
fcvt.d.wu f13, x14
csrrs x17, fflags, x0
c.slli x18, 19
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add x19, x20, x13
fle.s x20, f16, f15
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x18
c.mv x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -8086190500248940191 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -7557227889516722172 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919072
amoadd.d x13, x16, (x8)
fence o, orw
fcvt.d.s f13, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slli x18, x20, 16
divu x19, x15, x18
li x10, 2415919033
c.sd x15, 0(x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 48
csrrsi x16, mtval2, 22
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 15(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x18, x16
andi x15, x14, 675
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x19, x19, x16
sllw x18, x18, x19
sh3add x16, x13, x14
li x2, 2415919055
c.sdsp x17, 0(sp)
fcvt.d.lu f14, x18, rdn
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x14, x19
c.addi x15, 8
li x11, 2415919056
flw f13, 12(x11)
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x20
sext.b x15, x14
li x9, 2415919070
fsd f13, 16(x9)
csrrs x17, fflags, x0
minu x14, x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x17, x18
sub x17, x16, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x18
li x9, 2415919041
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x13, (x9)
fence rw, r
fsub.s f17, f20, f19, dyn
csrrs x14, fflags, x0
slli.uw x14, x19, 54
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rne
csrrs x19, fflags, x0
fcvt.wu.d x15, f15, rup
csrrs x19, fflags, x0
binvi x19, x17, 0
li x20, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x19
fmadd.d f15, f16, f13, f16, rmm
csrrs x15, fflags, x0
fltq.s x18, f18, f19
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.d f17, f14, f16
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -482
fsqrt.d f18, f19, dyn
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
cpop x13, x16
li x8, 2415919063
amomaxu.d.aq x16, x18, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x17, 3
li x2, 2415919032
c.lwsp x19, 0(sp)
sext.h x14, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srli x15, x17, 1
fmsub.d f19, f17, f15, f15, rdn
csrrs x18, fflags, x0
slt x20, x13, x14
sltu x13, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x17, fflags, x0
fence.tso
fminm.d f18, f13, f19
csrrs x13, fflags, x0
fcvt.lu.d x16, f20, rtz
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x13
fleq.s x14, f13, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f17, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
bext x14, x18, x17
sext.h x15, x20
c.li x16, 0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, dyn
csrrs x19, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2491955660 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fnmsub.s f17, f15, f18, f19, dyn
csrrs x18, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 7
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x16, fflags, x0
fmv.w.x f17, x20
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x20, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.d x13, f18, f19
csrrs x19, fflags, x0
fnmadd.s f15, f20, f20, f20, rtz
csrrs x18, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x20, (x10)
fclass.s x13, f16
csrrs x14, fflags, x0
li x12, 2415919035
amoand.d.rl x17, x15, (x12)
fnmadd.s f13, f13, f13, f14, rmm
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
fleq.s x18, f18, f20
csrrs x17, fflags, x0
mulw x13, x17, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x18, fflags, x0
ctz x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
minu x16, x14, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x13, x19
fcvt.d.w f13, x16
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f13, 0x1.0p-16
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, 1755
fmax.s f17, f15, f15
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x15, x17
srlw x16, x15, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x20, fflags, x0
li x9, 2415919045
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x17, (x9)
divw x14, x17, x14
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 3(x8)
mulhu x14, x19, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x16, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add x14, x15, x16
fence.i
li x20, -8893025575511644543
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x13, dscratch1, x20
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 4(x8)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x17, x13
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 3(x11)
csrrs x17, fflags, x0
fmin.d f16, f13, f15
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
c.lui x14, 0xffffe
li x10, 2415919070
amoadd.w.aqrl x18, x20, (x10)
fence.i
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x11)
c.and x13, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 46
fltq.d x19, f20, f19
csrrs x13, fflags, x0
mulhu x14, x19, x18
slli x15, x16, 44
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x18, x14, (x12)
li x10, 2415919044
sw x19, 3(x10)
slli.uw x19, x17, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
bclr x19, x18, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
lui x15, 446464
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x14, 5
fcvt.s.d f16, f20, rup
csrrs x18, fflags, x0
cpopw x14, x14
fround.d f15, f19, rne
csrrs x15, fflags, x0
flt.s x16, f14, f14
csrrs x14, fflags, x0
addw x17, x19, x14
fmin.d f15, f14, f19
csrrs x20, fflags, x0
c.and x13, x15
c.ebreak
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x16, x14, x13
fclass.d x18, f18
csrrs x14, fflags, x0
lui x14, 225280
fence.i
li x9, 2415919037
amoxor.d x18, x18, (x9)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 8(x8)
csrrs x16, fflags, x0
li x2, 2415919066
c.swsp x16, 8(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x17, fflags, x0
fminm.s f19, f16, f15
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
mulh x13, x15, x15
fence.i
li x11, 2415919046
fsw f16, 7(x11)
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
cpopw x16, x18
sllw x16, x19, x19
fltq.s x18, f15, f20
csrrs x19, fflags, x0
srai x18, x13, 17
fle.s x18, f16, f13
csrrs x20, fflags, x0
li x18, 4870922993205170012
csrrc x18, dpc, x18
sh2add x18, x19, x13
slli x18, x18, 55
li x8, 2415919061
amoswap.d.aqrl x14, x15, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x20, x17, x18
fence.i
orc.b x16, x20
slli x13, x17, 31
fnmadd.s f19, f18, f16, f16, rmm
csrrs x18, fflags, x0
c.addi16sp sp, 16
feq.s x15, f15, f16
csrrs x18, fflags, x0
slti x20, x18, -1985
li x19, -1 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x19, x15
li x10, 2415919069
sd x20, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
sext.b x16, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x20, x13, (x12)
fdiv.d f15, f14, f20, rne
csrrs x19, fflags, x0
sub x14, x20, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x20, x15, x18
fclass.s x17, f17
csrrs x13, fflags, x0
sub x19, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x15, f17
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x20, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x13, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srai x16, x15, 41
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
fmaxm.d f17, f13, f17
csrrs x17, fflags, x0
bseti x19, x14, 4
li x10, 2415919059
fsw f13, 9(x10)
csrrs x18, fflags, x0
fleq.s x19, f14, f16
csrrs x14, fflags, x0
sll x16, x20, x17
li x11, 2415919046
sw x17, 14(x11)
slli x14, x13, 22
li x19, 0 # SDModel boundary_value: integer boundary operand
xor x18, x19, x16
li x8, 2415919070
fsd f17, 8(x8)
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x20, x14, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fclass.d x19, f13
csrrs x14, fflags, x0
csrrwi x14, fcsr, 19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
ori x18, x15, -923
li x10, 2415919060
amominu.w.aqrl x18, x14, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 0(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x19, x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x18, 29
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fence.tso
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 3(x9)
li x9, 2415919044
lhu x15, 15(x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x13, x18, (x8)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 42
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x20, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x19, x17, 0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x13, x19, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x14, dyn
csrrs x19, fflags, x0
srliw x15, x16, 22
fcvt.d.lu f15, x17, rup
csrrs x18, fflags, x0
fmadd.d f15, f14, f16, f19, dyn
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 13
li x9, 2415919036
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x17, (x9)
fround.d f16, f14, dyn
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x19, -1227
li x11, 2415919061
sh x14, 3(x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x18, (x9)
fcvt.wu.d x13, f18, dyn
csrrs x15, fflags, x0
feq.d x15, f17, f15
csrrs x16, fflags, x0
fence iorw, ir
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x14, x18, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x18, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
add.uw x20, x19, x18
bseti x16, x16, 11
fmul.d f20, f16, f20, rup
csrrs x15, fflags, x0
sraiw x20, x17, 9
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x19, x18
fence.i
addiw x15, x13, 1448
li x10, 2415919056
sw x19, 7(x10)
fmax.s f19, f17, f17
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x15, x16
fcvt.w.s x13, f13, dyn
csrrs x17, fflags, x0
li x14, -5210232809437371977
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, mscratch, x14
sext.b x16, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
xori x20, x15, 303
rem x16, x20, x16
fminm.s f17, f16, f16
csrrs x19, fflags, x0
fcvt.s.wu f17, x18, rmm
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x14, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bset x18, x16, x18
fleq.d x17, f19, f14
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f14, f16, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919061
c.swsp x16, 12(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 4(x12)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 1(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x18, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x16, x13
slliw x14, x15, 8
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x16, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rtz
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 30
fcvt.lu.s x20, f16, rne
csrrs x13, fflags, x0
fmul.d f19, f13, f14, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 382726715031969775 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4050837435739770556 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x19, x16, (x8)
c.add x16, x20
fmin.s f16, f14, f14
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x20, x18
bclri x19, x13, 61
zext.h x19, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 14(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f18, f20, f20, dyn
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x17, x18, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x15, x16, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x17, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 0(x8)
csrrs x15, fflags, x0
fmin.s f19, f19, f19
csrrs x13, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x13, x14, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
andi x14, x16, -1033
fsqrt.s f20, f19, dyn
csrrs x20, fflags, x0
sext.h x13, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x19
subw x20, x19, x19
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 14(x12)
csrrs x19, fflags, x0
fmaxm.s f13, f20, f16
csrrs x17, fflags, x0
li x9, 2415919032
amominu.d x13, x16, (x9)
fcvt.w.s x18, f13, rmm
csrrs x14, fflags, x0
remuw x14, x14, x19
fmv.x.d x14, f16
csrrs x13, fflags, x0
fsgnj.d f17, f15, f15
csrrs x18, fflags, x0
fdiv.s f13, f17, f18, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x19, x18, (x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 24
slli.uw x14, x19, 58
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x14
fdiv.s f14, f15, f16, rup
csrrs x17, fflags, x0
li x11, 2415919055
amoswap.w.rl x17, x14, (x11)
fcvt.d.w f16, x16
csrrs x17, fflags, x0
remuw x19, x19, x18
li x10, 2415919037
c.lw x13, 0(x10)
fround.d f17, f20, dyn
csrrs x20, fflags, x0
flt.d x18, f20, f14
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x14, x19, x15
fminm.d f16, f18, f14
csrrs x13, fflags, x0
li x11, 2415919039
amoswap.w.aq x16, x20, (x11)
xori x15, x18, -506
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f20, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x20, x18
li x10, 2415919061
ld x20, 16(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, rmm
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x14
flt.d x13, f16, f13
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x17, 247
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f17, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919052
amomaxu.w.aq x20, x18, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rne
csrrs x16, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 3
sra x15, x17, x14
froundnx.d f20, f15, dyn
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, 415
li x9, 2415919042
amoor.w.aqrl x15, x20, (x9)
fnmadd.s f15, f17, f20, f16, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x20, x19, 8
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x14, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x16, x19, 7
fence.i
fence.i
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x9)
clzw x14, x19
fminm.s f16, f14, f16
csrrs x14, fflags, x0
fminm.s f14, f13, f16
csrrs x18, fflags, x0
fence.i
xor x18, x17, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, dyn
csrrs x16, fflags, x0
fnmadd.s f16, f16, f16, f17, rmm
csrrs x17, fflags, x0
minu x14, x16, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 0
li x9, 2415919053
amoswap.d x19, x20, (x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x14, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x19, x16
ctz x15, x17
add x16, x13, x18
and x18, x15, x20
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 13(x11)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
fsgnjx.s f13, f14, f15
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x16, x16, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 38
li x19, 1 # SDModel boundary_value: integer boundary operand
ctzw x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x20, f20, f13
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x19, x19, (x9)
c.nop
fround.d f16, f13, rne
csrrs x16, fflags, x0
c.and x14, x15
fmadd.d f16, f19, f18, f14, rmm
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x18
c.nop
fnmsub.s f20, f14, f18, f14, rdn
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x19, rup
csrrs x13, fflags, x0
c.li x20, -6
sh1add.uw x19, x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x17, fflags, x0
li x2, 2415919047
c.ldsp x14, 16(sp)
li x8, 2415919065
lb x15, 13(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
bclri x13, x17, 60
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x18, x15, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x19
li x8, 2415919034
c.lw x14, 0(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x19, x17, (x9)
fclass.s x15, f15
csrrs x18, fflags, x0
li x10, 2415919045
amoxor.w.rl x15, x20, (x10)
fle.d x14, f16, f14
csrrs x14, fflags, x0
li x10, 2415919041
amoand.d.aq x14, x14, (x10)
fltq.s x18, f15, f16
csrrs x16, fflags, x0
fmsub.d f19, f13, f18, f19, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.s x18, f14, rtz
csrrs x19, fflags, x0
clz x13, x15
li x12, 2415919039
li x19, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x13, (x12)
li x2, 2415919066
c.swsp x19, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addw x14, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x15, (x12)
fsgnj.d f19, f16, f20
csrrs x16, fflags, x0
or x16, x14, x16
fadd.s f14, f17, f18, dyn
csrrs x19, fflags, x0
fcvt.l.s x16, f17, dyn
csrrs x13, fflags, x0
c.xor x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f14, f13, f18, f14, rmm
csrrs x17, fflags, x0
c.ebreak
fcvt.s.w f16, x15, dyn
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
min x17, x16, x20
c.andi x13, 16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x17, x20, 54
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x17, x18, x14
fdiv.d f15, f13, f17, rne
csrrs x19, fflags, x0
c.addi x16, 8
li x9, 2415919034
amominu.d.rl x14, x18, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x19, x15
li x10, 2415919062
c.ld x14, 16(x10)
li x10, 2415919039
amoswap.d.rl x16, x20, (x10)
li x9, 2415919065
amomin.d.aqrl x18, x19, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x14, x20, (x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
bclr x15, x14, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x14, x19, 43
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f19, f18, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 0(x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x17, x18
fcvt.wu.s x14, f13, dyn
csrrs x13, fflags, x0
li x11, 2415919058
sd x17, 12(x11)
fle.d x16, f19, f15
csrrs x17, fflags, x0
fmadd.s f17, f13, f20, f15, rne
csrrs x19, fflags, x0
sll x14, x19, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.d f19, f13, rdn
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
clzw x14, x19
binv x19, x13, x13
fmv.d.x f19, x18
csrrs x13, fflags, x0
c.subw x13, x15
c.mv x13, x17
li x8, 2415919059
c.sd x15, 8(x8)
andi x18, x13, 1398
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f14, f18, f18, dyn
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
fcvt.l.s x15, f20, rup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x19, x14, x20
bexti x14, x18, 51
sllw x13, x17, x19
fcvt.wu.d x15, f16, rtz
csrrs x16, fflags, x0
fmin.d f14, f19, f14
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x20, x17, (x9)
fmadd.s f20, f15, f15, f16, rtz
csrrs x16, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 12(x12)
li x11, 2415919046
amoadd.d x13, x14, (x11)
orc.b x15, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, rne
csrrs x17, fflags, x0
li x9, 2415919069
c.lw x15, 8(x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x19, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x15
bseti x15, x18, 35
li x18, -1 # SDModel boundary_value: integer boundary operand
srli x15, x18, 32
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x13
csrrs x20, fflags, x0
add.uw x14, x17, x15
li x10, 2415919066
amoor.w.aqrl x13, x19, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x13
csrrs x15, fflags, x0
fnmsub.s f18, f16, f16, f17, rup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.lu f13, x20, rne
csrrs x17, fflags, x0
div x14, x18, x13
c.ebreak
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x15, x20
fsgnj.s f13, f16, f18
csrrs x16, fflags, x0
mulh x19, x13, x17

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