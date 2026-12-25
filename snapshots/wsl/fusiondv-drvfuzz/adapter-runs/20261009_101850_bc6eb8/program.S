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
li x13, 0xd849ab9a8ff73cea
li x14, 0x514871e9fe1187
li x15, 0x38994aea6ee404e8
li x16, 0x33b59a39a99dc229
li x17, 0x4f00eacbfed4bc78
li x18, 0x6ef65dd7899001a6
li x19, 0xcfdee81cd8ffab9e
li x20, 0x9343bd085dfe9240
li x8, 0xae04c39fa983d79b
fmv.d.x f13, x8
li x8, 0x70942fa1824e9f69
fmv.d.x f14, x8
li x8, 0x25432d3c779144e0
fmv.d.x f15, x8
li x8, 0xe24116a9aa8b5e17
fmv.d.x f16, x8
li x8, 0x414cbe843f90921c
fmv.d.x f17, x8
li x8, 0x92f052161daf1e7d
fmv.d.x f18, x8
li x8, 0x76ce4054473953e4
fmv.d.x f19, x8
li x8, 0x32816f9ff1e937a1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xec9804a504449343
sd x10, 0(x9)
li x10, 0xf0e067cfc6e870ce
sd x10, 8(x9)
li x10, 0xd850f0bae0ef7b
sd x10, 16(x9)
li x10, 0x8edceee8fef0b22f
sd x10, 24(x9)
li x10, 0xd0f9e59ee971ac82
sd x10, 32(x9)
li x10, 0x4d3f096e7f55938e
sd x10, 40(x9)
li x10, 0xe709a72438b793b6
sd x10, 48(x9)
li x10, 0xefc79e5118f3af18
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.w.s x16, f15, rne
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x17, x14, (x10)
li x12, 2415919050
amominu.d.aqrl x13, x13, (x12)
fcvt.l.d x15, f20, rmm
csrrs x19, fflags, x0
sll x14, x13, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x17, x17, (x12)
fround.d f16, f14, rup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1193166336 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3032582241 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.d x14, f14, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
subw x20, x14, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x17, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x19, x16
li x11, 2415919068
amoor.d x19, x17, (x11)
fdiv.d f14, f19, f15, rne
csrrs x18, fflags, x0
fence.i
mul x18, x16, x20
fminm.d f15, f19, f14
csrrs x19, fflags, x0
sltiu x19, x18, 90
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
srli x16, x14, 25
li x8, 2415919033
amoor.w.aqrl x14, x15, (x8)
fltq.d x19, f13, f13
csrrs x14, fflags, x0
c.xor x15, x14
fcvt.s.l f15, x20, dyn
csrrs x17, fflags, x0
c.addiw x17, 20
fcvt.d.l f16, x19, dyn
csrrs x20, fflags, x0
feq.s x15, f17, f14
csrrs x16, fflags, x0
fcvt.d.wu f16, x13
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f16, f13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addi x13, -27
divuw x15, x15, x17
li x2, 2415919047
c.swsp x13, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f14, f20, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 8(x11)
fltq.d x16, f15, f15
csrrs x15, fflags, x0
fmsub.d f17, f15, f16, f13, rdn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919038
amomaxu.w.aq x15, x13, (x11)
fmin.d f20, f18, f14
csrrs x16, fflags, x0
addw x14, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f20, f15, f13
csrrs x20, fflags, x0
li x12, 2415919053
amoand.d x13, x14, (x12)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f14, f16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x15, x14
sh3add.uw x14, x13, x17
c.xor x15, x13
li x10, 2415919070
amoadd.w x19, x13, (x10)
fminm.s f18, f20, f17
csrrs x18, fflags, x0
c.nop
froundnx.s f14, f18, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.sub x13, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, rne
csrrs x19, fflags, x0
min x17, x15, x13
fence irw, iorw
fcvt.l.d x18, f19, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -524327659393677646 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -3236095249481268579 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
bexti x15, x14, 42
fli.s f20, 4.0
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fcvtmod.w.d x20, f13, rtz
csrrs x17, fflags, x0
add x16, x20, x17
feq.s x17, f14, f15
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x17, x14, 61
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rdn
csrrs x17, fflags, x0
li x10, 2415919045
amoadd.d.aqrl x15, x16, (x10)
li x2, 2415919061
c.sdsp x14, 16(sp)
fle.s x20, f18, f15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x15, x17, (x10)
fence.i
fence.i
csrrsi x19, instret, 25
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x13, x18, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x20, x19, 362
fmv.w.x f14, x20
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x17
li x9, 2415919062
amomaxu.d.aq x15, x17, (x9)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add x15, x19, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x20
fsub.s f19, f14, f15, rtz
csrrs x13, fflags, x0
li x10, 2415919035
amominu.w.rl x17, x18, (x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x17, x13
flt.d x18, f16, f16
csrrs x19, fflags, x0
li x11, 2415919034
fsw f20, 0(x11)
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x15, x14, x15
sh1add x14, x18, x13
fcvt.s.wu f19, x15, rdn
csrrs x15, fflags, x0
li x12, 2415919072
fsd f16, 14(x12)
csrrs x17, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
srl x17, x17, x14
fmul.s f17, f17, f13, rtz
csrrs x20, fflags, x0
divuw x17, x16, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x14, fflags, x0
mulw x20, x20, x15
li x12, 2415919061
amoor.d.aqrl x13, x17, (x12)
fli.d f13, 0x1.0p-3
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x14, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919067
amoor.w x20, x19, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x17, x16, (x8)
c.slli x13, 42
sh1add.uw x14, x14, x17
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x15, x16
fmadd.s f15, f13, f20, f16, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f16, f20, dyn
csrrs x13, fflags, x0
fence.i
sllw x20, x16, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
slti x16, x18, -1690
fnmadd.d f18, f20, f19, f17, rmm
csrrs x15, fflags, x0
slliw x16, x16, 13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
ctzw x14, x13
mul x16, x15, x20
fltq.d x14, f19, f13
csrrs x13, fflags, x0
c.add x19, x19
fsgnjn.s f16, f17, f14
csrrs x15, fflags, x0
feq.d x13, f13, f13
csrrs x20, fflags, x0
sext.b x14, x18
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x16, x20
li x10, 2415919032
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x14, (x10)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 16(x12)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 8(x10)
csrrs x17, fflags, x0
mulhsu x20, x14, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 17
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 8(x10)
fcvt.d.l f20, x20, rtz
csrrs x17, fflags, x0
fcvt.d.w f17, x19
csrrs x19, fflags, x0
fence iow, or
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
xori x13, x17, -786
feq.s x16, f16, f16
csrrs x17, fflags, x0
li x10, 2415919062
amominu.w.rl x15, x17, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sext.h x19, x17
slliw x13, x20, 11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f20, f20, f14, rne
csrrs x14, fflags, x0
sltiu x15, x17, -1551
li x8, 2415919059
amomaxu.d x13, x18, (x8)
fmax.s f17, f18, f18
csrrs x16, fflags, x0
fsgnj.d f19, f20, f20
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, -1
li x12, 2415919047
amomax.d.rl x15, x16, (x12)
mul x14, x18, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x15, x14, 22
bseti x19, x20, 58
li x16, 1 # SDModel boundary_value: integer boundary operand
bseti x20, x16, 56
fcvt.wu.d x14, f17, rtz
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x18
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 9(x11)
remw x20, x19, x14
li x12, 2415919072
amoswap.w x18, x20, (x12)
mulhsu x15, x14, x16
li x2, 2415919063
c.lwsp x15, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
div x18, x17, x13
fltq.s x18, f18, f14
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x13, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f19, 0.5
csrrs x19, fflags, x0
c.addi16sp sp, 16
fminm.s f19, f20, f17
csrrs x16, fflags, x0
remuw x19, x18, x18
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x17, x16
divuw x15, x20, x14
li x8, 2415919039
sw x19, 13(x8)
bexti x20, x18, 45
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.l f15, x18, rne
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x16, x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
clzw x15, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
subw x17, x15, x20
fadd.d f20, f15, f18, rne
csrrs x15, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 3(x8)
fence.i
slli.uw x13, x14, 24
fclass.d x14, f16
csrrs x15, fflags, x0
srli x16, x20, 0
fltq.d x16, f16, f14
csrrs x13, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 9(x9)
fminm.s f19, f16, f16
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x19
clzw x16, x19
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x19, x14, x15
fnmadd.d f15, f16, f20, f20, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slli x14, x18, 54
li x11, 2415919045
amoor.d.rl x15, x19, (x11)
fmaxm.d f16, f14, f15
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f18, f17, f18
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x13, x19
fence.tso
fence.i
sh1add.uw x13, x14, x18
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 5(x8)
csrrs x20, fflags, x0
ori x13, x15, 489
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x14, x17
bset x17, x19, x17
fence ow, w
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x14, x19
sra x20, x16, x15
minu x20, x16, x18
fcvt.w.d x15, f18, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x13, 40
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 5(x10)
addw x19, x14, x13
bseti x17, x18, 62
fltq.d x20, f13, f18
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x13, x14
remw x14, x16, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x15
fround.d f13, f14, dyn
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x18
srl x18, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.s x18, f17, rne
csrrs x19, fflags, x0
fmadd.d f20, f15, f19, f13, rtz
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 23
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x17
li x8, 2415919049
li x18, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x14, (x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x19, x18, x19
fltq.d x13, f15, f17
csrrs x17, fflags, x0
li x10, 2415919040
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x20, (x10)
bseti x18, x13, 34
li x2, 2415919056
c.ldsp x15, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 41
c.mv x16, x13
sub x19, x14, x19
xori x20, x19, 52
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x15, -1679
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x13, x18, -1109
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3069689485213645012 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -2267052887128625610 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x13, f18
csrrs x19, fflags, x0
li x9, 2415919060
amomax.w.rl x19, x17, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
clzw x17, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 3
li x12, 2415919068
amomax.w.aq x13, x14, (x12)
li x15, 4013893321453592013
csrrs x14, dscratch0, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
bseti x13, x20, 39
fcvt.w.d x15, f19, dyn
csrrs x14, fflags, x0
fence.i
remuw x18, x17, x20
li x11, 2415919051
li x13, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x13, (x11)
c.addw x14, x13
li x9, 2415919042
li x19, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x15, (x9)
fcvt.s.wu f14, x19, rmm
csrrs x15, fflags, x0
fadd.s f14, f20, f17, rmm
csrrs x15, fflags, x0
fround.s f19, f15, rmm
csrrs x19, fflags, x0
sh2add.uw x13, x20, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x20, 30
fnmadd.s f18, f15, f15, f16, rdn
csrrs x15, fflags, x0
fmv.x.w x16, f20
csrrs x16, fflags, x0
fli.d f16, 0.5
csrrs x19, fflags, x0
fltq.d x13, f14, f17
csrrs x19, fflags, x0
sra x18, x13, x16
sext.h x15, x13
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 8(x12)
fmv.x.d x16, f18
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919066
li x15, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x13, (x12)
fence.i
fsgnj.s f19, f19, f20
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x15
li x11, 2415919072
amoor.d.aq x19, x18, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x2, 2415919033
c.ldsp x19, 16(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x13, x13
fmadd.s f14, f14, f16, f13, rup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x15
remuw x13, x19, x13
fnmadd.s f13, f13, f16, f17, dyn
csrrs x19, fflags, x0
fli.d f20, 1.25
csrrs x20, fflags, x0
fleq.s x13, f15, f18
csrrs x14, fflags, x0
li x9, 2415919066
c.ld x15, 0(x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
srliw x17, x18, 31
slt x18, x13, x16
fsub.d f20, f16, f13, rdn
csrrs x14, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x15, x14, x13
fadd.s f20, f14, f16, rup
csrrs x20, fflags, x0
fmax.s f14, f13, f13
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x16, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bset x17, x16, x20
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x11)
fsgnjx.d f18, f13, f19
csrrs x13, fflags, x0
li x8, 2415919059
amoswap.d x14, x18, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fmadd.d f17, f16, f16, f16, dyn
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x18, x15, x13
divuw x18, x18, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x16, x20, (x11)
li x19, 6
csrrw x13, fflags, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f19, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
bseti x19, x17, 20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 50
srliw x20, x15, 26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f17, x15, rup
csrrs x20, fflags, x0
slt x19, x20, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, rne
csrrs x17, fflags, x0
fsgnj.d f15, f15, f20
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x17, x18, x15
fcvtmod.w.d x18, f13, rtz
csrrs x20, fflags, x0
fleq.d x16, f18, f16
csrrs x20, fflags, x0
fcvt.d.s f16, f13
csrrs x20, fflags, x0
sraiw x17, x19, 11
xori x20, x17, 710
li x9, 2415919047
amoxor.d x20, x20, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x15, x13
li x8, 2415919071
c.sd x13, 16(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x13, (x11)
fence rw, ir
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.h x18, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x17, 44
froundnx.d f16, f18, rup
csrrs x13, fflags, x0
slli.uw x18, x14, 51
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 9(x8)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 4(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f13, f16, f20, dyn
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x15
fcvt.lu.s x14, f16, dyn
csrrs x15, fflags, x0
fdiv.d f15, f14, f16, dyn
csrrs x14, fflags, x0
slt x20, x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919049
c.sdsp x15, 8(sp)
c.srai x13, 39
csrrwi x14, dscratch0, 19
fclass.d x19, f20
csrrs x19, fflags, x0
or x13, x14, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x20, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.l f17, x18, rup
csrrs x16, fflags, x0
fcvt.s.lu f13, x13, rdn
csrrs x19, fflags, x0
and x15, x20, x20
li x10, 2415919060
amominu.d x16, x14, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x9)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x19, (x8)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 16(x10)
fence.tso
fmax.d f19, f18, f16
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1625541324437517852
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x14
fmadd.s f20, f19, f16, f15, rdn
csrrs x17, fflags, x0
subw x15, x18, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x18, x20, (x10)
slli x18, x17, 22
cpopw x18, x18
fsgnj.d f20, f19, f20
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x13, x15
addw x14, x20, x15
fcvt.wu.d x15, f20, rdn
csrrs x16, fflags, x0
c.subw x14, x14
divuw x19, x20, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x20, 265
fnmadd.d f20, f19, f18, f17, rtz
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
add x17, x19, x19
clzw x19, x16
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 9(x11)
csrrs x16, fflags, x0
xori x15, x19, -1708
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 4(x12)
fmsub.s f18, f17, f17, f14, rtz
csrrs x15, fflags, x0
fence.i
c.addi16sp sp, 16
fmin.s f16, f13, f14
csrrs x15, fflags, x0
remuw x18, x15, x20
fsub.s f13, f14, f14, rdn
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
fence.i
fmin.d f18, f20, f19
csrrs x14, fflags, x0
fli.d f19, min
csrrs x18, fflags, x0
sllw x14, x15, x19
li x11, 2415919063
amoxor.d x17, x14, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x16, x16, 27
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 18
c.addw x13, x15
remw x17, x16, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x15, x13, 62
sltiu x13, x13, 982
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
srlw x13, x19, x17
li x12, 2415919039
amoand.d.rl x16, x20, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
slt x16, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 63
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
clzw x20, x13
bset x15, x19, x18
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 6(x11)
divuw x18, x14, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x18
min x17, x16, x20
li x10, 2415919056
sb x20, 11(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x16, x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 6(x10)
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919064
sh x16, 10(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x16, x16, x18
fsgnjx.s f17, f16, f16
csrrs x15, fflags, x0
fcvt.d.s f18, f13
csrrs x14, fflags, x0
li x12, 2415919054
fld f13, 0(x12)
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x13, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x13, x14
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 9
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 1(x11)
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 22
li x8, 2415919037
fld f19, 12(x8)
csrrs x19, fflags, x0
fleq.s x18, f19, f18
csrrs x13, fflags, x0
li x10, 2415919056
amominu.d x15, x19, (x10)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 4(x10)
fcvt.w.s x19, f18, rne
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 15
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 15(x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x20, x15, x14
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 10(x10)
fminm.d f19, f17, f16
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x14, x15
fence.tso
fence r, iw
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 6(x12)
clz x20, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x17, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2107836900 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3653261271 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f16, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsqrt.s f14, f18, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, dyn
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
c.addiw x18, 3
max x15, x20, x18
cpopw x15, x16
ori x17, x20, -564
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x18, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 30
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x13, x14, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
mulw x14, x19, x14
li x11, 2415919052
lwu x16, 12(x11)
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 2(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x13, 57
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f16, f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x15, f18, f17
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x19, (x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x20
csrrs x20, fflags, x0
slliw x17, x17, 12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919059
amoswap.d.rl x19, x15, (x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x19, x18, -1879
li x2, 2415919057
c.ldsp x19, 8(sp)
fleq.s x18, f20, f19
csrrs x19, fflags, x0
li x12, 2415919072
sd x19, 5(x12)
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x19, x16, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x14, x20
divu x17, x14, x19
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 15(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x13
fcvt.l.s x20, f17, rtz
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x13, x16, 0
maxu x19, x18, x16
fence.i
li x8, 2415919062
amoor.d.rl x18, x13, (x8)
c.xor x13, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, rne
csrrs x14, fflags, x0
mul x19, x18, x13
andi x20, x19, 1518
fminm.s f14, f16, f15
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.s f14, f20, f18
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x15, x14, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f20, f19, f18, f15, dyn
csrrs x19, fflags, x0
fmul.s f13, f14, f14, rne
csrrs x18, fflags, x0
c.slli x13, 54
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x17, (x9)
fmsub.s f20, f14, f13, f15, rmm
csrrs x18, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 2(x9)
fsub.d f14, f14, f14, dyn
csrrs x15, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 9(x11)
feq.s x19, f18, f20
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x18, x16, 50
fmv.x.d x20, f13
csrrs x20, fflags, x0
fmadd.s f13, f18, f14, f13, rdn
csrrs x13, fflags, x0
li x8, 2415919064
sw x16, 6(x8)
slli x13, x17, 7
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x18, x16, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x15
fcvt.s.l f16, x17, dyn
csrrs x20, fflags, x0
c.srli x14, 45
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 15(x11)
csrrs x16, fflags, x0
li x11, 2415919066
lw x18, 0(x11)
srli x15, x20, 51
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
and x20, x19, x20
c.mv x15, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x20
c.lui x20, 0xffff1
or x14, x20, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x13, x17
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 2(x11)
li x10, 2415919036
amoswap.w.aq x16, x13, (x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x20, 733
sh1add x14, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
bext x20, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f14, f18, f19, f19, dyn
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x15, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x19
sh1add.uw x13, x20, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mul x16, x15, x18
li x9, 2415919065
fsw f16, 13(x9)
csrrs x19, fflags, x0
sh3add.uw x19, x17, x17
sext.b x14, x17
fence irw, r
c.and x15, x14
minu x15, x17, x19
addw x14, x19, x17
slt x16, x20, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x18, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x13, x15
froundnx.d f16, f20, dyn
csrrs x19, fflags, x0
srliw x18, x16, 28
fleq.s x15, f13, f15
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x13, x20
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 4(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x13, x17, (x9)
c.ebreak
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 63
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 12(x12)
fminm.d f19, f16, f19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.d x19, f20
csrrs x20, fflags, x0
fnmsub.d f15, f16, f16, f19, rne
csrrs x16, fflags, x0
c.or x14, x14
fround.s f17, f17, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.d x14, f17, f14
csrrs x14, fflags, x0
c.li x14, -23
sllw x19, x19, x19
binvi x17, x17, 44
c.add x14, x18
max x20, x14, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x20, -318
li x2, 2415919052
c.swsp x13, 4(sp)
li x8, 2415919059
sd x15, 8(x8)
c.addiw x16, 8
c.nop
li x12, 2415919048
c.ld x15, 16(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x18, x17, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x20, x15, (x12)
li x10, 2415919035
sd x14, 6(x10)
orc.b x18, x16
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
minu x13, x15, x15
fence.tso
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x18, x15, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x19, x19, (x10)
c.slli x18, 28
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, -14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rtz
csrrs x14, fflags, x0
xor x15, x20, x13
fcvt.w.d x19, f16, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
zext.h x19, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x13, x14, x17
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x16, x17, x17
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 9(x12)
csrrs x15, fflags, x0
froundnx.s f14, f15, dyn
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x16, 1413
fminm.d f19, f15, f17
csrrs x20, fflags, x0
sraw x15, x18, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x2, 2415919034
c.sdsp x17, 8(sp)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 1(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x19, 729
fmv.x.w x18, f20
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x17, x20, (x11)
c.nop
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x13
fence.i
fround.d f20, f14, rdn
csrrs x13, fflags, x0
fcvt.w.s x18, f19, rne
csrrs x18, fflags, x0
cpop x14, x13
c.li x16, 5
fmax.s f17, f15, f20
csrrs x19, fflags, x0
fmsub.d f13, f13, f17, f17, dyn
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 28
fltq.s x20, f15, f17
csrrs x17, fflags, x0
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