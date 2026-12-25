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
li x13, 0x8e2512a16e9d1577
li x14, 0x3684f506b1fca951
li x15, 0xcc690a4d3d76a9c3
li x16, 0xa89a0b5140157a47
li x17, 0x41110d332c20375f
li x18, 0x4c29b31f73e74b09
li x19, 0xcb96725dd95b2590
li x20, 0x3385934314b75ffd
li x8, 0x69b7abcb94edef40
fmv.d.x f13, x8
li x8, 0xbf0eafb5cd006eeb
fmv.d.x f14, x8
li x8, 0x55bad7e1c3073793
fmv.d.x f15, x8
li x8, 0xab821185bedd5c10
fmv.d.x f16, x8
li x8, 0x5fc9239c87ae4e97
fmv.d.x f17, x8
li x8, 0x9bee35872a8dea56
fmv.d.x f18, x8
li x8, 0x4a30824a17beea0
fmv.d.x f19, x8
li x8, 0x4fde14201bc0abc6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdc4b69c5c0f89266
sd x10, 0(x9)
li x10, 0xa4e3f21c721265f2
sd x10, 8(x9)
li x10, 0xb865dc6a8990370b
sd x10, 16(x9)
li x10, 0xcdc011c3504a9578
sd x10, 24(x9)
li x10, 0x68c36d75a5c8109c
sd x10, 32(x9)
li x10, 0x22bdd29f41d2793b
sd x10, 40(x9)
li x10, 0x34bf9a1461c8928d
sd x10, 48(x9)
li x10, 0x4c124dfd8c9f319
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x14, x18, x13
cpopw x16, x14
cpop x18, x14
fsub.d f16, f13, f13, rup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x17, x19
srli x20, x16, 51
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x18, x19, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x16, x19, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x13, x17, x13
li x10, 2415919069
amoxor.d.aq x18, x16, (x10)
li x12, 2415919070
fsw f14, 0(x12)
csrrs x17, fflags, x0
fsub.s f20, f19, f18, rtz
csrrs x18, fflags, x0
li x9, 2415919045
amoand.d.aqrl x17, x13, (x9)
clz x15, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, rup
csrrs x16, fflags, x0
sltiu x18, x13, 150
li x10, 2415919054
amominu.d.rl x20, x14, (x10)
fnmsub.s f20, f19, f16, f16, rtz
csrrs x19, fflags, x0
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.s f13, f19, f19
csrrs x19, fflags, x0
li x12, 2415919068
lw x15, 1(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 11(x12)
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 14(x8)
li x2, 2415919071
c.swsp x17, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh2add.uw x15, x14, x14
c.li x16, -12
c.lui x15, 0xffff0
fcvt.wu.s x14, f14, dyn
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x19, x14
bexti x19, x19, 23
slt x15, x14, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x17, x18
addw x17, x20, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, rtz
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x17, x19, 2011
fcvt.d.l f18, x15, dyn
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x14, (x9)
fminm.s f16, f16, f17
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x20, f20
csrrs x16, fflags, x0
divu x13, x18, x14
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x14, x14
c.or x14, x13
divw x15, x15, x19
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 16(x11)
csrrs x16, fflags, x0
fcvt.w.d x20, f18, rdn
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, rmm
csrrs x13, fflags, x0
ctzw x13, x15
fle.d x20, f18, f13
csrrs x18, fflags, x0
slli x19, x13, 15
sh1add.uw x15, x19, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x19, x18, x20
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 6(x10)
c.srai x13, 10
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 48
fcvt.l.s x14, f18, rtz
csrrs x13, fflags, x0
c.sub x14, x13
li x12, 2415919055
amomax.w.aq x13, x20, (x12)
mulhu x19, x13, x14
srai x13, x18, 53
fminm.s f17, f16, f17
csrrs x14, fflags, x0
bclr x18, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x19, time, 18
li x8, 2415919068
c.sd x14, 0(x8)
orc.b x15, x18
fmaxm.s f19, f17, f20
csrrs x13, fflags, x0
fsgnjx.s f17, f16, f15
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence io, irw
remuw x17, x20, x17
c.or x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x18, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x17, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x14, x20, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x15, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
cpopw x20, x20
srlw x14, x16, x19
subw x17, x19, x13
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 6(x9)
fcvt.s.d f18, f17, rne
csrrs x17, fflags, x0
sllw x13, x15, x20
cpopw x19, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 44
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x16, 1867
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x13
fcvt.l.s x14, f16, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3527508384 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sra x18, x13, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f13, f20, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulh x15, x14, x17
li x10, 2415919049
fld f16, 16(x10)
csrrs x16, fflags, x0
subw x14, x20, x19
slt x20, x18, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
or x17, x18, x13
ori x15, x15, -303
li x8, 2415919059
lw x18, 2(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f17, f17, f15, f15, dyn
csrrs x13, fflags, x0
c.mv x16, x18
ori x18, x20, 66
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x16, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x17, (x10)
flt.d x17, f17, f15
csrrs x17, fflags, x0
c.addw x14, x14
div x18, x13, x19
sub x18, x14, x16
bclr x19, x19, x19
c.subw x15, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x20, x14, (x11)
max x16, x16, x16
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 3
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 0(x10)
c.lui x17, 0xffff4
li x9, 2415919038
lhu x17, 6(x9)
fli.s f17, 2.0
csrrs x16, fflags, x0
fcvt.w.s x14, f18, dyn
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x15, x16, (x12)
fnmadd.d f14, f19, f19, f15, dyn
csrrs x14, fflags, x0
c.addw x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x18, x17
bset x15, x18, x19
c.nop
li x10, 2415919049
lwu x20, 2(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, rmm
csrrs x14, fflags, x0
li x10, 2415919071
c.sd x13, 16(x10)
fli.s f13, 0x1.0p-4
csrrs x18, fflags, x0
fleq.s x16, f20, f16
csrrs x19, fflags, x0
c.slli x19, 27
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2511258012 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 864042249 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x16, x13, 623
li x2, 2415919054
c.swsp x20, 16(sp)
c.addi x17, -28
li x18, 1 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
fcvt.lu.s x14, f18, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x13, x20, x19
fcvt.lu.d x15, f13, dyn
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.b x17, x18
fdiv.d f14, f15, f20, dyn
csrrs x14, fflags, x0
fminm.s f17, f13, f16
csrrs x16, fflags, x0
fence.i
mulhsu x19, x17, x15
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.d f18, 0x1.0p-15
csrrs x19, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919072
li x15, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x20, (x10)
fence.i
c.subw x13, x15
c.add x13, x14
fcvt.d.w f15, x15
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x16, 29
fmaxm.s f19, f15, f19
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x20, (x8)
c.sub x13, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x15
fsub.d f20, f13, f13, rne
csrrs x20, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 15(x11)
fle.d x18, f13, f20
csrrs x20, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, rtz
csrrs x14, fflags, x0
fcvt.d.w f17, x16
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 51
fli.s f13, 0.3125
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x15, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, dyn
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 40
fmaxm.d f14, f19, f13
csrrs x19, fflags, x0
fmax.d f17, f20, f20
csrrs x14, fflags, x0
addw x13, x20, x18
c.li x18, 31
li x11, 2415919060
lw x14, 12(x11)
flt.d x15, f20, f16
csrrs x19, fflags, x0
c.lui x14, 0xfffeb
subw x20, x17, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x19, 31
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x19, x18, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
sltu x16, x14, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x19, x16, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, -32
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 2(x8)
fence.tso
divu x16, x14, x20
sh3add.uw x13, x20, x17
fmin.s f13, f19, f19
csrrs x14, fflags, x0
fclass.s x13, f20
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x15, x15, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919042
c.lwsp x14, 16(sp)
fminm.s f15, f18, f19
csrrs x19, fflags, x0
fdiv.d f17, f16, f19, rtz
csrrs x18, fflags, x0
xor x19, x13, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -1432
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rdn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 8(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x20, x17
sh1add.uw x17, x17, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x17
sext.b x18, x18
cpop x18, x14
froundnx.d f16, f14, dyn
csrrs x17, fflags, x0
fleq.s x16, f20, f15
csrrs x13, fflags, x0
fmv.x.w x14, f19
csrrs x13, fflags, x0
fround.s f20, f15, rup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x17
mulhu x19, x19, x16
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x14
sraiw x17, x15, 7
li x10, 2415919045
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x20, (x10)
zext.h x19, x20
c.lui x16, 0xfffe2
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x19, 8
sh1add.uw x18, x15, x17
sltiu x13, x15, -185
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3145726342 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sllw x14, x16, x15
c.slli x20, 3
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x18
fsgnj.d f14, f13, f18
csrrs x20, fflags, x0
fminm.d f19, f16, f16
csrrs x13, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 8(x9)
fnmadd.s f14, f16, f19, f19, rtz
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x17, x13
c.addi x20, 27
mulh x19, x13, x18
fmsub.s f16, f16, f15, f18, dyn
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x13, x15
zext.h x18, x20
li x9, 2415919038
lw x13, 3(x9)
li x8, 2415919034
amoand.w.aqrl x16, x13, (x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x14, fflags, x0
div x18, x13, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x18, x17, x18
li x8, 2415919066
li x16, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x19, (x8)
fmaxm.d f19, f19, f20
csrrs x19, fflags, x0
li x9, 2415919069
amomin.w.rl x16, x15, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
slt x17, x15, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x19, x17, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -32
c.li x18, -1
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
divu x16, x15, x20
slli.uw x13, x16, 13
cpop x14, x20
c.ebreak
clzw x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 3
slliw x16, x16, 20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 30
fsgnjn.s f19, f14, f18
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 11(x10)
csrrs x18, fflags, x0
fence r, orw
feq.d x19, f18, f20
csrrs x15, fflags, x0
min x17, x20, x20
c.and x15, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fsub.s f16, f17, f20, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srli x20, x19, 4
addiw x14, x15, -1197
add x14, x20, x17
c.lui x17, 0xffff4
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x18, x14
rem x14, x16, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x20, x17
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 5(x8)
divw x14, x16, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x20, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 6
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x16, -1538
minu x15, x20, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x18, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x18, x18
remu x17, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sext.h x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f19, f13, f16, f18, rtz
csrrs x13, fflags, x0
srli x19, x16, 43
mulw x20, x14, x20
fsgnjx.s f17, f16, f17
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
subw x17, x20, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x20, -4
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4940359795294353179 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 5519626882381164462 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sext.b x18, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x17, (x9)
c.srli x14, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
sraiw x20, x19, 15
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x13, x13
add x19, x17, x17
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 6(x9)
fclass.d x14, f13
csrrs x17, fflags, x0
divw x19, x19, x16
fnmsub.s f20, f15, f18, f15, rne
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1141440596
csrrw x15, dcsr, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x15, x16, 60
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x16, x20, (x8)
li x11, 2415919047
amomaxu.w.rl x20, x17, (x11)
li x11, 2415919049
c.lw x13, 8(x11)
fnmsub.s f16, f15, f15, f13, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.s x19, f18
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x15, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x19, x17
li x10, 2415919057
amoand.d.aq x15, x15, (x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x13, 38
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919058
c.sd x14, 0(x8)
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 6(x8)
clz x20, x15
min x13, x18, x13
fsub.s f18, f20, f20, dyn
csrrs x20, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 2(x12)
csrrs x14, fflags, x0
li x11, 2415919042
amoor.d.rl x13, x20, (x11)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 5(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, -13
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x18, x14
max x16, x20, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7973136139497241025 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -5269044805616465890 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x20, x14, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x17, x16, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
slt x20, x19, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x19, x17, x17
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x9)
fsgnjn.d f14, f15, f15
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x16
fcvt.d.s f18, f16
csrrs x20, fflags, x0
c.addi x19, -12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f20, f20, f19, f13, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.d x19, f15, f18
csrrs x20, fflags, x0
fence.i
li x10, 2415919071
amoxor.d x19, x20, (x10)
sra x19, x13, x19
fmul.s f14, f18, f20, rdn
csrrs x16, fflags, x0
feq.d x16, f16, f18
csrrs x13, fflags, x0
fcvtmod.w.d x20, f17, rtz
csrrs x14, fflags, x0
fle.d x20, f13, f20
csrrs x17, fflags, x0
subw x20, x19, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x17
csrrs x17, fflags, x0
addi x14, x14, 718
fmadd.s f18, f19, f20, f18, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919040
sb x14, 15(x10)
c.lui x13, 0xfffe7
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 1(x12)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.d x13, f19, dyn
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x19, (x12)
fleq.d x19, f19, f15
csrrs x15, fflags, x0
fleq.d x18, f17, f17
csrrs x15, fflags, x0
li x8, 2415919064
fsd f14, 4(x8)
csrrs x16, fflags, x0
fcvt.d.wu f20, x20
csrrs x13, fflags, x0
fence r, io
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
bset x20, x13, x17
binvi x14, x17, 62
c.sub x14, x14
ctz x17, x13
c.sub x13, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clz x13, x14
fcvt.s.wu f16, x16, rmm
csrrs x18, fflags, x0
min x20, x20, x15
li x10, 2415919066
amoxor.d.rl x15, x17, (x10)
fsgnjx.d f14, f19, f19
csrrs x19, fflags, x0
sh2add.uw x16, x17, x20
c.lui x20, 0xd
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
fence rw, iow
sh1add.uw x14, x19, x20
ctzw x18, x17
remw x15, x17, x14
fcvt.d.l f18, x18, rdn
csrrs x16, fflags, x0
fsgnj.d f14, f20, f16
csrrs x13, fflags, x0
c.nop
fnmadd.d f14, f18, f18, f13, rdn
csrrs x17, fflags, x0
sh1add x15, x14, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x17, x18, x15
fcvtmod.w.d x15, f15, rtz
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
orc.b x17, x17
or x13, x13, x15
addw x13, x20, x16
fli.d f18, 0.625
csrrs x13, fflags, x0
li x20, -276546142818741140
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval2, x20
slti x19, x16, -1315
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, rtz
csrrs x15, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 5(x11)
fence.i
li x11, 2415919044
amoadd.d.aq x17, x17, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x12)
li x8, 2415919068
sh x15, 0(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x17, 1064
binvi x15, x20, 18
fcvt.s.d f16, f18, rup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 0(x10)
li x9, 2415919042
amomin.w.rl x16, x17, (x9)
fminm.s f16, f15, f18
csrrs x15, fflags, x0
fminm.s f16, f18, f14
csrrs x14, fflags, x0
li x12, 2415919054
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x14, (x12)
fmul.s f14, f20, f14, rdn
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x17, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.w f18, x19
csrrs x16, fflags, x0
li x9, 2415919059
lb x18, 10(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f18, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919070
c.lwsp x15, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x14, x20
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 6(x8)
sh2add.uw x14, x20, x19
fli.s f19, 0x1.0p-4
csrrs x18, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x20, 60
fdiv.s f19, f18, f15, rtz
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x13
cpopw x16, x16
fence.i
fadd.s f15, f18, f17, rup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x16, x19, x13
fence w, or
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x13, fflags, x0
fltq.d x15, f20, f19
csrrs x16, fflags, x0
fsqrt.s f16, f17, rtz
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x13, x18, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x19, (x10)
fcvt.d.s f19, f17
csrrs x17, fflags, x0
fltq.d x14, f19, f18
csrrs x16, fflags, x0
fdiv.d f15, f15, f16, rtz
csrrs x18, fflags, x0
fcvt.s.w f20, x14, dyn
csrrs x16, fflags, x0
binv x20, x17, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, rne
csrrs x16, fflags, x0
slli.uw x15, x15, 23
li x11, 2415919053
sw x13, 8(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -29
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x15
fmaxm.s f18, f13, f15
csrrs x19, fflags, x0
c.slli x20, 23
fence.i
li x10, 2415919047
sb x20, 13(x10)
li x8, 2415919040
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x13, (x8)
li x10, 2415919057
c.ld x13, 0(x10)
c.srli x15, 33
c.li x14, 2
fcvt.d.w f13, x17
csrrs x18, fflags, x0
fcvt.s.wu f13, x13, dyn
csrrs x14, fflags, x0
fleq.d x15, f18, f19
csrrs x17, fflags, x0
li x14, 2
csrrw x17, frm, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x17, 3
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
ori x16, x20, 328
li x8, 2415919061
amomin.d x20, x17, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x20, x16, (x9)
li x12, 2415919063
flw f13, 15(x12)
csrrs x13, fflags, x0
slli x15, x14, 29
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x13, x16, 5
li x9, 2415919059
amoor.d.aqrl x14, x16, (x9)
fence i, rw
fnmsub.d f15, f16, f17, f20, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
min x15, x14, x13
li x12, 2415919070
sw x14, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 16(x10)
li x12, 2415919067
lh x14, 12(x12)
lui x17, 81920
fli.d f14, 256.0
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x14
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 7(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919039
lhu x17, 12(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032
ld x20, 4(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x15, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 9
c.or x14, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x17, x15, (x10)
ori x17, x14, 976
c.sub x15, x14
fmadd.d f13, f19, f19, f16, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3837539662196561449 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919055
amoor.d.rl x19, x20, (x8)
fcvt.d.l f18, x17, rmm
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x16, rup
csrrs x13, fflags, x0
fround.s f20, f13, rne
csrrs x19, fflags, x0
bclri x17, x13, 44
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x14, x19, x14
mulh x13, x13, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x18, x20, (x11)
fminm.d f13, f19, f15
csrrs x18, fflags, x0
slli.uw x16, x13, 43
fnmadd.d f18, f19, f15, f20, dyn
csrrs x17, fflags, x0
li x10, 2415919035
amomin.w x19, x19, (x10)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 2(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
max x14, x16, x14
slt x15, x16, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x20
fcvt.s.wu f13, x14, rtz
csrrs x14, fflags, x0
slt x16, x16, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x19, x15, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
xori x14, x14, -265
li x11, 2415919060
sw x14, 11(x11)
sltiu x15, x18, 186
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x14, x19, (x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x13, rtz
csrrs x14, fflags, x0
lui x18, 270336
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x16, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 22
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x20, x15, x15
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 7(x10)
fence.i
froundnx.d f19, f19, rtz
csrrs x16, fflags, x0
fltq.s x15, f20, f16
csrrs x20, fflags, x0
li x8, 2415919065
amomin.d.rl x14, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f20, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919040
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x16, (x12)
slli.uw x14, x18, 47
li x11, 2415919040
amoxor.w.aqrl x16, x18, (x11)
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x16, (x11)
fdiv.d f14, f20, f16, rmm
csrrs x17, fflags, x0
fnmadd.s f15, f17, f16, f16, rdn
csrrs x14, fflags, x0
li x17, 3
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x16, frm, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x16, frm, 31
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x14, x13
fsgnjn.s f18, f14, f14
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fence.tso
fmul.d f18, f20, f20, rmm
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x14, 1510
slli x19, x17, 47
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
srl x14, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f13, f19, f16, f17, rdn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x13, f13, f14
csrrs x20, fflags, x0
fcvt.s.l f13, x16, rup
csrrs x13, fflags, x0
li x9, 2415919033
amomaxu.d.aqrl x16, x17, (x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, dyn
csrrs x16, fflags, x0
fence.i
fence.i
fmadd.d f19, f15, f19, f20, rdn
csrrs x19, fflags, x0
fle.s x17, f20, f20
csrrs x13, fflags, x0
li x10, 2415919053
ld x14, 5(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -5
fsgnjn.d f15, f16, f18
csrrs x15, fflags, x0
fence.i
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 4(x10)
csrrs x13, fflags, x0
mulhu x15, x16, x13
c.nop
li x20, 1 # SDModel boundary_value: integer boundary operand
ctz x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f20, f14, dyn
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bseti x19, x17, 25
srlw x15, x13, x17
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x15
fnmadd.s f16, f13, f13, f16, rtz
csrrs x19, fflags, x0
sh1add x15, x18, x20
fmax.s f13, f19, f17
csrrs x15, fflags, x0
fclass.d x14, f13
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slli.uw x17, x19, 59
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, 25
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x16, x19, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x17, x18, (x11)
bclr x16, x14, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x15, x13, x14
fcvt.d.wu f20, x15
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x18, x19, x14
c.li x13, -9
li x2, 2415919050
c.swsp x20, 16(sp)
fle.d x14, f20, f15
csrrs x16, fflags, x0
fence.i
binvi x16, x18, 7
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x13
lui x19, 925696
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x20, -1999
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x16, x17, (x12)
fsgnjx.d f15, f13, f19
csrrs x15, fflags, x0
fence.i
fmsub.s f14, f17, f18, f18, rne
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