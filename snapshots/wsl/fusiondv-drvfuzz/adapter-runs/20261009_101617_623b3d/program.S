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
li x13, 0xa5eecf2798a640b4
li x14, 0x108de678c480b846
li x15, 0x75b316227295fb3e
li x16, 0xd374443934e13d34
li x17, 0xc47a09d3a95559ac
li x18, 0xc526c0cb44514843
li x19, 0xdc51f8a91200f732
li x20, 0xc744e97310acf4d9
li x8, 0xdbe1b850f829fcb3
fmv.d.x f13, x8
li x8, 0xe837d3f09cf98ee2
fmv.d.x f14, x8
li x8, 0xf206bd1bc1ca6c0e
fmv.d.x f15, x8
li x8, 0x584b22592622b290
fmv.d.x f16, x8
li x8, 0x19e87be5436377f6
fmv.d.x f17, x8
li x8, 0x7384d3dcc25b64f7
fmv.d.x f18, x8
li x8, 0xd73aef78cfeb4e46
fmv.d.x f19, x8
li x8, 0x70362b2cadbf7898
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x13ee1e52d47b2fb8
sd x10, 0(x9)
li x10, 0xef6d563ac624b538
sd x10, 8(x9)
li x10, 0xc148b4e7632ff588
sd x10, 16(x9)
li x10, 0x6c7b8fccd3c4d382
sd x10, 24(x9)
li x10, 0x813b5c373ebe4875
sd x10, 32(x9)
li x10, 0xc68969b4b1de92db
sd x10, 40(x9)
li x10, 0x733f09a8cefadeaf
sd x10, 48(x9)
li x10, 0x5d6e67e73a76c304
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f13, f16, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 12(x10)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
fcvt.d.lu f13, x19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f15, 0.625
csrrs x14, fflags, x0
li x11, 2415919055
ld x19, 1(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x16, x13, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, dyn
csrrs x14, fflags, x0
addw x14, x16, x20
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x14
fcvt.d.s f13, f13
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 22
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 12
fence.i
slli x20, x20, 37
li x9, 2415919051
lhu x19, 9(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sraiw x14, x19, 28
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x14, (x11)
fmsub.d f18, f15, f13, f13, rne
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x14, x17, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fminm.d f15, f16, f15
csrrs x15, fflags, x0
fsgnjn.d f15, f14, f19
csrrs x20, fflags, x0
li x10, 2415919050
amominu.w.aq x15, x17, (x10)
mulw x19, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -5894988109604260259
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrc x16, mscratch, x20
fleq.d x14, f16, f19
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x16
binvi x16, x17, 12
fmax.s f19, f18, f16
csrrs x19, fflags, x0
fnmadd.d f13, f16, f18, f18, rdn
csrrs x18, fflags, x0
fcvt.d.s f19, f20
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rne
csrrs x20, fflags, x0
fdiv.d f20, f16, f18, rdn
csrrs x15, fflags, x0
fmv.x.w x17, f17
csrrs x19, fflags, x0
fcvt.d.w f18, x18
csrrs x18, fflags, x0
fnmadd.s f17, f14, f14, f15, rdn
csrrs x19, fflags, x0
fcvt.d.s f16, f13
csrrs x19, fflags, x0
bclri x20, x16, 2
li x9, 2415919042
amoswap.d x17, x13, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
bclri x17, x20, 32
sh3add.uw x16, x17, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x20, fflags, x0
sh1add.uw x15, x19, x20
srai x17, x18, 36
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
slli.uw x14, x16, 36
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 16(x8)
fmaxm.s f15, f19, f17
csrrs x20, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rdn
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x13, x20
srli x13, x20, 58
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x18, x15, 14
slliw x16, x18, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 6138992107380646968 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x20
remuw x13, x14, x20
sub x14, x13, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x14, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f17, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x16
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x20, x17, 15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rup
csrrs x18, fflags, x0
lui x15, 532480
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x19, x18, x19
fence.i
remuw x17, x19, x19
maxu x18, x13, x20
li x9, 2415919059
flw f14, 1(x9)
csrrs x16, fflags, x0
fsgnjn.d f19, f16, f18
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fcvt.s.lu f18, x20, rdn
csrrs x14, fflags, x0
mulhu x18, x18, x17
sll x20, x20, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fmax.d f20, f19, f17
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x16, 11
csrrsi x13, dscratch0, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 23
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x19
c.lui x14, 0xfffe2
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
li x8, 2415919036
amoand.w.rl x20, x13, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fmsub.s f16, f19, f19, f13, rne
csrrs x19, fflags, x0
c.nop
li x11, 2415919065
amoadd.w.aqrl x19, x15, (x11)
fnmadd.s f20, f13, f17, f13, rdn
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x18, (x9)
li x10, 2415919062
sb x18, 12(x10)
c.slli x13, 41
ctz x16, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x14, x13
fmul.d f16, f13, f17, rtz
csrrs x14, fflags, x0
fli.s f19, 16.0
csrrs x16, fflags, x0
c.add x19, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x17, x20
fmv.x.d x20, f17
csrrs x20, fflags, x0
fsgnjn.s f15, f17, f14
csrrs x14, fflags, x0
c.srai x13, 16
li x10, 2415919051
flw f20, 0(x10)
csrrs x20, fflags, x0
fleq.d x20, f18, f14
csrrs x15, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x8)
fmin.d f13, f20, f13
csrrs x14, fflags, x0
subw x13, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 14(x8)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 5(x11)
li x10, 2415919065
c.sw x15, 0(x10)
sh2add.uw x16, x13, x13
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 5(x11)
fsgnjn.s f16, f15, f20
csrrs x17, fflags, x0
fmin.s f13, f14, f16
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
fence.i
fadd.s f20, f13, f20, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
srli x17, x16, 30
fence.i
srlw x17, x13, x16
fsgnj.d f13, f18, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x19
sh2add x16, x18, x14
bset x17, x15, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x19, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x13, x18, (x11)
fmaxm.d f13, f18, f17
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 51
fcvt.s.d f14, f14, dyn
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x20, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, 8
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 5(x11)
fence.i
fclass.d x19, f13
csrrs x18, fflags, x0
c.slli x17, 3
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, dyn
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x17, x17
fence.i
fltq.d x13, f16, f15
csrrs x15, fflags, x0
csrrsi x16, dscratch1, 15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 5
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x10)
li x11, 2415919048
lbu x13, 5(x11)
fmsub.d f15, f19, f16, f13, rup
csrrs x13, fflags, x0
srl x13, x19, x20
fadd.s f20, f16, f13, rne
csrrs x15, fflags, x0
binvi x15, x15, 46
fence.i
li x2, 2415919055
c.swsp x16, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x14
fcvt.s.l f19, x15, dyn
csrrs x16, fflags, x0
c.li x19, 13
fmaxm.s f13, f18, f14
csrrs x19, fflags, x0
li x2, 2415919057
c.ldsp x15, 16(sp)
fmv.w.x f18, x14
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 20
li x9, 2415919036
lbu x20, 7(x9)
add.uw x20, x17, x19
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 5(x12)
fence.i
fleq.d x13, f14, f15
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
sllw x13, x14, x14
max x18, x19, x18
sh1add x16, x17, x16
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x20
min x16, x17, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 63
li x12, 2415919064
amomin.w x17, x15, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 5
binvi x16, x19, 20
mulhsu x18, x18, x13
fmul.d f15, f18, f19, rtz
csrrs x14, fflags, x0
c.srli x14, 10
li x14, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
fcvt.lu.d x18, f19, rne
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x14, fflags, x0
fcvt.l.s x18, f15, rne
csrrs x17, fflags, x0
fence.i
slti x15, x19, 1307
li x13, 0 # SDModel boundary_value: integer boundary operand
or x16, x13, x13
sltu x14, x15, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x20, x15, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
minu x14, x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 921452613402184997 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8728457370937898634 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fcvt.wu.s x18, f17, rmm
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x19, x13
fmaxm.s f19, f20, f20
csrrs x13, fflags, x0
li x2, 2415919066
c.lwsp x19, 4(sp)
mulhsu x18, x17, x16
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 11(x8)
csrrs x14, fflags, x0
li x8, 2415919071
amomax.d x19, x16, (x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x20, x20
addi x18, x17, -1367
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x15, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x16, x19, x13
li x11, 2415919045
sd x15, 11(x11)
li x12, 2415919070
lh x18, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
ori x20, x13, 750
fence iw, iow
fleq.d x17, f17, f19
csrrs x15, fflags, x0
fli.d f20, 0x1.0p-4
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x19
feq.d x18, f16, f15
csrrs x14, fflags, x0
fcvt.d.lu f20, x13, rne
csrrs x18, fflags, x0
li x12, 2415919039
lhu x15, 12(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f20, f20, rmm
csrrs x18, fflags, x0
li x10, 2415919065
li x13, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x17, (x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
clzw x19, x18
li x12, 2415919055
lw x15, 11(x12)
fence.i
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x19, x20
fsgnjn.d f15, f17, f20
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x18, x20, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x20, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919043
amoxor.w.aqrl x17, x13, (x10)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f13, f20, f16, f19, dyn
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
fsgnj.s f17, f17, f13
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
minu x20, x18, x16
addi x17, x18, -497
fmin.d f13, f18, f14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 2(x10)
fmsub.d f15, f14, f17, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919067
amominu.d.aqrl x17, x19, (x12)
sh2add.uw x14, x16, x20
minu x20, x17, x20
fcvt.l.d x18, f16, dyn
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 22
li x14, -1 # SDModel boundary_value: integer boundary operand
and x13, x14, x17
c.srai x13, 47
flt.s x16, f18, f20
csrrs x13, fflags, x0
xori x14, x16, 490
srl x15, x20, x18
fleq.d x19, f19, f20
csrrs x18, fflags, x0
feq.s x19, f13, f13
csrrs x16, fflags, x0
li x12, 2415919052
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x14, (x12)
li x10, 2415919041
sd x18, 3(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, rne
csrrs x18, fflags, x0
fence.i
li x8, 2415919051
c.ld x13, 0(x8)
addiw x15, x13, -1359
fence.i
li x12, 2415919050
lw x17, 5(x12)
froundnx.s f13, f14, dyn
csrrs x18, fflags, x0
ctzw x15, x18
fmaxm.s f14, f17, f20
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f18, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 46
li x2, 2415919062
c.lwsp x17, 4(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x14, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x13
mulhsu x19, x13, x18
fsgnjx.d f13, f20, f14
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x20, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x15
andi x15, x16, -597
li x8, 2415919049
lhu x14, 6(x8)
bclri x14, x16, 34
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srli x13, x14, 14
div x15, x18, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3766324330 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1310395040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence iw, iow
fcvt.d.s f19, f15
csrrs x20, fflags, x0
srai x15, x19, 47
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli x16, x20, 58
fcvt.wu.s x18, f19, rtz
csrrs x18, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 11(x10)
csrrs x14, fflags, x0
div x15, x17, x19
fcvt.wu.s x13, f19, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x14, fflags, x0
slt x20, x15, x15
sh3add x14, x17, x19
fltq.s x15, f17, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f19, x16
csrrs x17, fflags, x0
li x11, 2415919035
lbu x14, 12(x11)
sraiw x18, x17, 23
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x16
flt.s x15, f16, f19
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, rne
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x20, x16, (x12)
li x9, 2415919047
amoxor.w.aqrl x13, x16, (x9)
sh3add.uw x16, x19, x14
li x2, 2415919039
c.lwsp x17, 0(sp)
slliw x19, x18, 27
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 30
li x2, 2415919063
c.swsp x14, 16(sp)
flt.d x16, f20, f13
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2614513267 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 219998370 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919056
amoadd.w.aq x16, x14, (x11)
min x15, x15, x19
sltu x19, x16, x14
c.ebreak
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x20, -10
fleq.d x19, f20, f13
csrrs x20, fflags, x0
c.li x15, -32
li x8, 2415919047
li x14, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x18, (x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x15, x15, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x13, x20, (x11)
slt x15, x17, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 5
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 23
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrci x13, instret, 18
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
subw x14, x16, x13
li x11, 2415919057
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x17, (x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, rne
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 4(x9)
csrrs x20, fflags, x0
divuw x15, x15, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x13, 51
fli.d f17, 1.25
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x15, 1816
fmax.d f13, f18, f18
csrrs x16, fflags, x0
sllw x18, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x19, x16, 53
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rne
csrrs x14, fflags, x0
slti x20, x16, -953
c.and x13, x15
fclass.s x17, f15
csrrs x16, fflags, x0
li x10, 2415919063
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x13, (x10)
fdiv.d f17, f13, f15, rmm
csrrs x15, fflags, x0
fsgnjn.d f20, f13, f14
csrrs x14, fflags, x0
li x11, 2415919061
amoxor.w x16, x13, (x11)
li x10, 2415919065
lwu x18, 1(x10)
fleq.d x20, f18, f17
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f17, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x19, x15
li x11, 2415919038
amomax.w.aqrl x16, x13, (x11)
sub x13, x19, x17
c.lui x14, 0xe
fsgnjn.d f18, f19, f19
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919050
amomaxu.w.aqrl x16, x15, (x12)
li x12, 2415919056
sh x16, 12(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x13, 16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x14, mcause, x13
li x12, 2415919057
amoor.w x13, x16, (x12)
li x9, 2415919048
c.sd x15, 16(x9)
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
binv x18, x17, x15
fclass.d x14, f19
csrrs x19, fflags, x0
fltq.s x13, f13, f14
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x15, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f16, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
fclass.s x18, f13
csrrs x13, fflags, x0
c.slli x16, 39
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x13
fence.i
fence.tso
clzw x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slli.uw x19, x13, 44
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f20, f14, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x19, 33
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x14
fround.s f16, f15, rdn
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x20
fcvt.l.s x16, f14, rmm
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, rmm
csrrs x17, fflags, x0
c.addiw x16, 31
li x8, 2415919070
amoadd.d x19, x18, (x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 1991
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 11(x10)
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
fcvt.wu.s x13, f20, dyn
csrrs x18, fflags, x0
fsgnjn.d f17, f13, f13
csrrs x19, fflags, x0
mulw x20, x13, x13
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 2(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x20, x17, x17
li x12, 2415919039
amoxor.w x14, x17, (x12)
feq.s x20, f16, f16
csrrs x17, fflags, x0
sh1add x16, x20, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x14, x16
ctzw x13, x20
fence.i
fmaxm.d f14, f18, f18
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x16, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x16
sext.h x17, x14
li x9, 2415919067
amoand.d x18, x14, (x9)
divuw x17, x19, x19
sltu x19, x16, x18
fmax.d f16, f16, f17
csrrs x13, fflags, x0
c.addi x20, 8
fcvtmod.w.d x14, f17, rtz
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x15
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 1(x11)
xor x16, x18, x15
fcvt.wu.s x17, f15, rmm
csrrs x20, fflags, x0
fmaxm.s f13, f14, f14
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x13, x14, x15
add x14, x20, x16
add.uw x13, x15, x16
remu x17, x14, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x14, x20, (x12)
fcvt.s.l f15, x17, rtz
csrrs x18, fflags, x0
fcvt.d.wu f17, x18
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4074333692546291883 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 222290430077060878 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x20, x18, (x8)
li x10, 2415919068
amomin.w.rl x16, x18, (x10)
li x9, 2415919053
c.lw x13, 8(x9)
fmul.d f16, f15, f17, dyn
csrrs x17, fflags, x0
flt.s x19, f14, f19
csrrs x17, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 10(x8)
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.s f13, f15, rup
csrrs x17, fflags, x0
li x19, 2448422501194153273
csrrs x18, dscratch1, x19
fltq.s x19, f18, f13
csrrs x14, fflags, x0
csrrci x17, mtval2, 16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x18, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 2
li x11, 2415919051
amoswap.d x17, x16, (x11)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 12(x12)
fli.d f20, min
csrrs x16, fflags, x0
srli x14, x14, 60
cpopw x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f13, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.d f14, f19, f17
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x13, (x9)
c.li x17, 17
fcvt.d.lu f20, x14, dyn
csrrs x18, fflags, x0
fnmadd.s f13, f15, f19, f15, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919051
amoxor.w.rl x20, x20, (x8)
li x12, 2415919069
sb x20, 12(x12)
li x12, 2415919070
amomax.d.aqrl x15, x15, (x12)
c.addi x17, -14
c.li x16, -15
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x18
divu x13, x13, x13
fcvt.s.lu f17, x15, dyn
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
clzw x18, x18
fence.i
fence.i
li x9, 2415919043
amoor.d.aq x14, x18, (x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x20
fence.i
li x11, 2415919040
amoor.w.aq x15, x18, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x20, x15
c.xor x14, x15
minu x16, x15, x18
li x9, 2415919056
lh x20, 14(x9)
addiw x13, x14, 872
fli.d f20, 1.5
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x13, x18, (x10)
li x12, 2415919063
sd x17, 14(x12)
li x11, 2415919062
lbu x14, 15(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 215380641 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x19, x14, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x15, x17
c.ebreak
cpopw x18, x17
fmadd.d f18, f16, f16, f16, dyn
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x15, x19, (x11)
c.addiw x13, -29
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bclr x15, x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x18
fcvt.d.s f16, f16
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x16, -441
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sll x17, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x20, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x20, rup
csrrs x15, fflags, x0
bext x20, x15, x20
fence.tso
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, -20
csrrci x20, mscratch, 8
li x19, -6959464983467768215
csrrs x16, dscratch0, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x18, x14, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 27
fmsub.s f20, f15, f17, f20, rdn
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x15, x17, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x13, x19
c.addw x15, x14
fmaxm.s f18, f19, f19
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
srai x17, x19, 42
fmul.s f20, f14, f20, dyn
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x13
fleq.s x19, f18, f13
csrrs x18, fflags, x0
li x8, 2415919048
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x20, x18, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bext x18, x20, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x11, 2415919035
sd x15, 4(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x20, rup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x16, x20, x15
fli.s f18, 0.375
csrrs x18, fflags, x0
fround.d f17, f13, dyn
csrrs x18, fflags, x0
li x11, 2415919041
amomin.w.aqrl x14, x19, (x11)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 8(x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x20, x17
slt x15, x15, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x13, rup
csrrs x13, fflags, x0
fleq.s x13, f18, f20
csrrs x15, fflags, x0
orc.b x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.lu f15, x17, rne
csrrs x19, fflags, x0
li x10, 2415919056
flw f17, 13(x10)
csrrs x19, fflags, x0
fsqrt.s f18, f14, dyn
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x14, x17
fmadd.s f20, f19, f18, f15, dyn
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.lu f20, x19, dyn
csrrs x16, fflags, x0
fmadd.s f15, f19, f14, f17, rdn
csrrs x17, fflags, x0
sh1add.uw x17, x19, x16
li x11, 2415919061
amomaxu.d.aq x13, x13, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 24
srl x17, x13, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x14, x19, -1879
fclass.s x13, f17
csrrs x16, fflags, x0
bclr x19, x15, x18
minu x13, x19, x19
c.li x14, 22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f14, f15, f15, f16, rup
csrrs x15, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 14(x9)
li x2, 2415919069
c.ldsp x20, 8(sp)
li x9, 2415919057
amomin.d.aqrl x16, x19, (x9)
fcvt.s.wu f14, x14, rmm
csrrs x19, fflags, x0
fclass.s x18, f14
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x17, x18, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x19, x13, (x10)
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, dyn
csrrs x17, fflags, x0
li x12, 2415919061
sd x19, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
binv x15, x15, x17
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x10)
fcvt.w.s x16, f16, dyn
csrrs x16, fflags, x0
sra x13, x17, x15
li x12, 2415919065
amoadd.d.aqrl x13, x16, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x19, x19, (x11)
fence.tso
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x19, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
srli x18, x19, 18
mulhu x17, x13, x16
fcvt.s.lu f17, x14, dyn
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x13, x18
fmaxm.s f15, f18, f19
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x17
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addiw x14, -13
fcvt.w.d x16, f19, rmm
csrrs x17, fflags, x0
srlw x13, x16, x19
li x8, 2415919061
lw x20, 0(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919049
fsw f15, 0(x9)
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, 1060
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x13, x19, (x11)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
fminm.s f15, f15, f14
csrrs x20, fflags, x0
li x11, 2415919071
sw x14, 16(x11)
c.srli x15, 27
rem x14, x17, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x16, x18, x19
li x8, 2415919057
amomax.w x20, x17, (x8)
li x10, 2415919057
c.lw x13, 4(x10)
li x12, 2415919047
c.sd x13, 8(x12)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f13, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.mv x14, x20
xori x13, x20, -1179
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f16, f15, f20, f19, rmm
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x19, x13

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