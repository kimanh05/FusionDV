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
li x13, 0x68640027de9c1cf5
li x14, 0x5af8cbb1fb953f55
li x15, 0x4418bc28eee3b4c
li x16, 0xac369ada3ab49dad
li x17, 0x318767a62d524a1f
li x18, 0x5dbe960862bdd809
li x19, 0x5202abbb950f1023
li x20, 0x413b607cc9800bec
li x8, 0xf73347076ad04dd
fmv.d.x f13, x8
li x8, 0x799a6d03b4e7b1e0
fmv.d.x f14, x8
li x8, 0x58b08a898d2ff7ad
fmv.d.x f15, x8
li x8, 0x320514915ac59cd7
fmv.d.x f16, x8
li x8, 0x2a4d9d1a9ae251cf
fmv.d.x f17, x8
li x8, 0x581490293f3e0a5a
fmv.d.x f18, x8
li x8, 0x621541fe1d59b0f7
fmv.d.x f19, x8
li x8, 0xcdb65d2ac1794498
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x930b28721d09f627
sd x10, 0(x9)
li x10, 0xdb3afb1605428c5d
sd x10, 8(x9)
li x10, 0x7ad1cf364972d965
sd x10, 16(x9)
li x10, 0xf890682a9a7ab64c
sd x10, 24(x9)
li x10, 0x346ab044738626d4
sd x10, 32(x9)
li x10, 0x89828684d5e4418b
sd x10, 40(x9)
li x10, 0x73d75fc18eea7bef
sd x10, 48(x9)
li x10, 0x749891854bcbc54d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.andi x13, 13
sext.h x14, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x16, x19, -658
fcvt.s.w f20, x18, rdn
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x18, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x13, x14
fcvt.l.d x17, f18, dyn
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binv x19, x19, x14
fmul.d f15, f16, f15, rdn
csrrs x13, fflags, x0
li x12, 2415919043
lh x16, 13(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x17, x20, x20
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 11(x10)
binvi x15, x13, 46
ctz x19, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x17, x16, 54
mulhsu x18, x16, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 5271807645897828009
csrrc x19, time, x13
c.nop
or x13, x20, x15
li x8, 2415919032
amoswap.w.rl x17, x15, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sub x13, x16, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sext.b x13, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 37
li x8, 2415919065
lh x13, 6(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x20, x20
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 11(x8)
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 30
slt x13, x20, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x20, x20, x13
zext.h x13, x14
min x19, x18, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
add x20, x17, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
li x10, 2415919045
li x17, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x14, (x10)
fle.d x14, f20, f16
csrrs x20, fflags, x0
fadd.d f19, f15, f16, dyn
csrrs x18, fflags, x0
fround.d f19, f14, rtz
csrrs x17, fflags, x0
c.lui x13, 0xfffff
fcvt.s.d f16, f15, rmm
csrrs x15, fflags, x0
c.lui x15, 0x9
fli.s f14, 128.0
csrrs x13, fflags, x0
feq.d x18, f14, f14
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x15, x16
mulw x17, x15, x20
fcvt.wu.d x20, f19, rmm
csrrs x13, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 6(x12)
fltq.s x14, f14, f18
csrrs x20, fflags, x0
fsqrt.d f19, f19, dyn
csrrs x20, fflags, x0
min x19, x16, x18
fle.d x17, f17, f20
csrrs x14, fflags, x0
li x9, 2415919066
lw x20, 13(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x13
mulhu x14, x13, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x16, 52
div x16, x20, x18
c.and x15, x13
fsgnjx.d f20, f19, f18
csrrs x17, fflags, x0
li x8, 2415919041
amomaxu.w x13, x16, (x8)
subw x18, x17, x20
srl x15, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 1(x10)
c.li x20, 9
li x9, 2415919039
fld f17, 2(x9)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f18, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.d f20, f19, f19, f14, rup
csrrs x15, fflags, x0
fsgnj.d f20, f14, f16
csrrs x16, fflags, x0
fcvt.s.w f19, x16, rdn
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x20, x18
li x2, 2415919047
c.ldsp x18, 16(sp)
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x20, 20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
bset x19, x20, x18
li x9, 2415919051
sw x18, 16(x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x17, x19, x20
c.and x13, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x8)
c.srai x13, 21
fsub.s f16, f16, f16, dyn
csrrs x15, fflags, x0
li x11, 2415919048
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x19, (x11)
flt.s x20, f19, f20
csrrs x14, fflags, x0
fmaxm.s f16, f14, f19
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
bext x19, x18, x13
li x11, 2415919061
amomax.d.rl x17, x20, (x11)
fadd.s f20, f18, f19, rdn
csrrs x17, fflags, x0
li x9, 2415919041
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x17, (x9)
c.andi x13, 2
fclass.s x15, f15
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x17, x19
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 11(x9)
fence.tso
sraw x16, x18, x18
remuw x14, x17, x14
fadd.s f15, f18, f18, rmm
csrrs x14, fflags, x0
fmsub.s f16, f13, f15, f13, rtz
csrrs x14, fflags, x0
fadd.d f18, f20, f20, rmm
csrrs x20, fflags, x0
slli.uw x19, x19, 60
mulhu x18, x17, x18
li x10, 2415919066
amomin.d.rl x16, x14, (x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x14, x14
sh2add.uw x17, x20, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltiu x19, x20, 529
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x15
fence.i
fnmsub.s f17, f19, f14, f16, dyn
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
ori x16, x15, 74
fence.i
fcvt.d.w f19, x14
csrrs x16, fflags, x0
fli.d f16, 0x1.0p-16
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.d f14, f13, f15, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f15, f15, f18
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 9(x8)
fcvt.s.l f19, x19, rtz
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
clz x13, x17
fence iow, irw
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x9)
fcvt.s.d f13, f19, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
clz x15, x17
fadd.d f15, f14, f15, rmm
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x18, (x12)
fmaxm.s f20, f17, f20
csrrs x20, fflags, x0
fcvt.wu.s x16, f13, dyn
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x12)
fminm.s f15, f19, f13
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x18, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, dyn
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x13, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sll x16, x14, x18
li x11, 2415919055
amomaxu.d.rl x17, x20, (x11)
fnmadd.d f16, f17, f16, f17, rup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.s f15, f15, f20, rdn
csrrs x16, fflags, x0
c.ebreak
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x18, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f14, f20, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x17, f19, f18
csrrs x16, fflags, x0
fli.s f13, 1.5
csrrs x18, fflags, x0
li x8, 2415919053
c.lw x15, 0(x8)
fcvt.d.s f16, f16
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sra x13, x16, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 19
sraiw x13, x17, 12
clzw x18, x17
divu x17, x16, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
bclri x14, x13, 14
fcvt.d.wu f14, x17
csrrs x14, fflags, x0
mul x15, x16, x18
li x12, 2415919032
sb x14, 12(x12)
fclass.s x15, f19
csrrs x15, fflags, x0
fadd.s f13, f17, f20, dyn
csrrs x18, fflags, x0
fcvt.l.d x15, f14, rmm
csrrs x19, fflags, x0
zext.h x19, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x20, 41
li x8, 2415919061
amominu.w x18, x14, (x8)
c.xor x14, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 1783
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x15, (x11)
li x12, 2415919040
amominu.w.rl x20, x19, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srl x13, x13, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x16, x14
fcvt.w.d x16, f20, dyn
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x18
li x11, 2415919057
amoadd.w.rl x16, x15, (x11)
fence.i
fle.s x17, f13, f17
csrrs x16, fflags, x0
fcvt.lu.s x15, f19, rne
csrrs x16, fflags, x0
li x13, -3826910726218140947
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrw x14, mscratch, x13
remuw x16, x13, x18
xori x20, x18, 876
fmaxm.s f18, f16, f19
csrrs x18, fflags, x0
min x16, x17, x20
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 4(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x18, -1448
li x11, 2415919032
amoor.d x14, x20, (x11)
li x11, 2415919039
sb x19, 8(x11)
feq.d x18, f13, f18
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x18, x19, (x10)
ctzw x18, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x13, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x18, x18, (x9)
fli.d f16, 0x1.0p-7
csrrs x20, fflags, x0
fleq.d x17, f15, f17
csrrs x18, fflags, x0
divuw x13, x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.s x18, f19, f13
csrrs x20, fflags, x0
c.mv x15, x19
fadd.s f17, f14, f13, dyn
csrrs x14, fflags, x0
li x12, 2415919037
amoor.d.aqrl x20, x13, (x12)
fsub.s f19, f16, f13, rdn
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
clz x14, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x16, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x19, x16, x13
sraiw x18, x13, 25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, rdn
csrrs x19, fflags, x0
mulhu x15, x13, x20
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x15, x14
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 13(x11)
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x17, x17, (x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x14, 35
fcvt.s.lu f18, x17, rmm
csrrs x17, fflags, x0
sh2add.uw x15, x20, x17
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 2(x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x14, x20, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x2, 2415919036
c.swsp x18, 4(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x19, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x16, x13, (x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fsgnj.d f17, f13, f18
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x14
li x12, 2415919043
amoxor.w.aq x18, x20, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x18, x20, x19
ctz x20, x16
c.li x17, 0
fmadd.d f16, f14, f14, f14, rne
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, rne
csrrs x17, fflags, x0
fmaxm.d f18, f15, f15
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x14, (x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
fence.i
fltq.d x16, f19, f20
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
remu x17, x14, x15
bset x18, x17, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
or x13, x19, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x14, x18, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x17, x19, (x11)
feq.s x16, f17, f18
csrrs x19, fflags, x0
li x8, 2415919038
ld x15, 2(x8)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 9(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x20, x20, x18
add.uw x14, x13, x15
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 10(x10)
csrrs x18, fflags, x0
fmsub.s f18, f13, f18, f18, dyn
csrrs x13, fflags, x0
fdiv.s f18, f14, f18, rtz
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sra x14, x16, x14
fmaxm.d f19, f16, f14
csrrs x18, fflags, x0
fcvt.wu.s x20, f17, rup
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
srli x13, x18, 45
divuw x17, x20, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.lu f17, x16, dyn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x13, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x18, 29
li x18, 0 # SDModel boundary_value: integer boundary operand
slti x15, x18, 837
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x12, 2415919059
amoor.d.rl x13, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f16, x14, rup
csrrs x15, fflags, x0
fmsub.s f14, f19, f13, f15, rne
csrrs x15, fflags, x0
divu x14, x18, x20
fltq.d x16, f14, f17
csrrs x13, fflags, x0
li x12, 2415919072
ld x14, 16(x12)
c.sub x13, x13
sub x15, x19, x14
add.uw x19, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919060
flw f13, 11(x8)
csrrs x13, fflags, x0
fsqrt.d f13, f19, rup
csrrs x19, fflags, x0
c.addi x19, 9
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x20, x18
fcvt.lu.d x19, f14, dyn
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 8(x9)
csrrs x15, fflags, x0
fsgnjx.d f16, f17, f20
csrrs x18, fflags, x0
c.andi x15, 21
c.sub x15, x14
fence.i
fcvt.d.lu f13, x20, dyn
csrrs x19, fflags, x0
fltq.s x18, f14, f14
csrrs x18, fflags, x0
li x12, 2415919042
c.sd x13, 0(x12)
li x9, 2415919038
amomaxu.d.rl x13, x13, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919051
amomax.d x17, x20, (x10)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 2(x12)
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rtz
csrrs x14, fflags, x0
li x8, 2415919041
amoor.w.aqrl x17, x16, (x8)
mulhsu x16, x13, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x14, x18, x14
fcvt.lu.s x19, f16, rtz
csrrs x17, fflags, x0
li x10, 2415919035
amomaxu.d.aqrl x20, x18, (x10)
li x12, 2415919050
c.sw x14, 12(x12)
sllw x13, x16, x17
fence.i
sext.b x17, x19
mulhu x14, x15, x18
fence.i
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 14(x10)
fcvt.d.lu f19, x20, rtz
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x18, x20, x19
fsgnjx.s f13, f19, f20
csrrs x20, fflags, x0
c.ebreak
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x18, x15, x15
fcvt.s.l f16, x13, dyn
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
or x19, x20, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 11(x11)
lui x19, 679936
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.ebreak
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 9(x8)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
fnmadd.s f17, f18, f20, f13, dyn
csrrs x13, fflags, x0
binv x14, x18, x17
li x8, 2415919055
lh x14, 2(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f16, f16, rtz
csrrs x20, fflags, x0
fmaxm.d f14, f20, f13
csrrs x15, fflags, x0
li x8, 2415919046
amoswap.w.aqrl x18, x14, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.d x13, f17, rtz
csrrs x15, fflags, x0
li x11, 2415919039
fsw f16, 1(x11)
csrrs x20, fflags, x0
sh2add x20, x15, x17
bseti x18, x15, 39
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 14(x10)
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x18, x19, (x9)
divuw x18, x18, x14
fence.i
fdiv.d f20, f19, f17, rup
csrrs x17, fflags, x0
li x8, 2415919072
amoor.d.aqrl x17, x19, (x8)
li x12, 2415919071
c.ld x13, 0(x12)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 3(x10)
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x17
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 7(x10)
fmul.s f13, f14, f18, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
addw x17, x14, x17
fnmsub.s f17, f17, f20, f16, rup
csrrs x13, fflags, x0
li x2, 2415919049
c.ldsp x16, 16(sp)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x13, x16
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 8846008125715508029
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch0, x15
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 9(x10)
fcvt.lu.s x18, f15, rup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, dyn
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x15, x16, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x16, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x18, x18, (x9)
sltiu x13, x15, -2044
or x20, x19, x18
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x14, x17, x18
li x10, 2415919037
amomax.w.rl x13, x20, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x13, x16
fclass.s x18, f19
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 9(x8)
fleq.s x13, f19, f15
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
binv x15, x17, x15
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 1(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sll x19, x15, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919041
fsw f14, 9(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
srliw x18, x20, 25
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 14(x11)
flt.s x15, f16, f19
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x15, x14, x18
fadd.s f20, f14, f17, rtz
csrrs x17, fflags, x0
fence.i
c.mv x16, x16
fence.i
li x11, 2415919061
amoswap.w x19, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
addw x16, x15, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x17, (x10)
subw x13, x17, x17
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fle.s x17, f13, f13
csrrs x16, fflags, x0
clz x13, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, 1131
fli.d f15, 0.4375
csrrs x16, fflags, x0
flt.s x17, f14, f14
csrrs x14, fflags, x0
c.mv x14, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 55
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x18, x16, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x16
fcvt.s.w f15, x16, dyn
csrrs x15, fflags, x0
fcvt.lu.s x18, f14, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.lu.s x18, f17, rdn
csrrs x19, fflags, x0
li x11, 2415919056
li x14, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x17, (x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x17, (x9)
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x20, -384
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x13, x14, (x10)
fcvt.d.wu f19, x16
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x20, -676
li x9, 2415919033
amomaxu.w.aqrl x17, x20, (x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x14, x17, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add x15, x20, x16
li x2, 2415919035
c.swsp x13, 12(sp)
fcvt.s.l f19, x16, rne
csrrs x19, fflags, x0
c.xor x15, x15
fcvtmod.w.d x19, f17, rtz
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -25
clzw x20, x19
fmadd.s f20, f16, f16, f17, rtz
csrrs x17, fflags, x0
fminm.d f20, f14, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
srai x20, x19, 18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x14, x13, 0
li x9, 2415919041
li x15, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x17, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clz x17, x17
c.and x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.wu.s x18, f14, dyn
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x14, x14, 1
fdiv.d f17, f15, f16, dyn
csrrs x20, fflags, x0
li x2, 2415919033
c.sdsp x13, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f14, f19, f15
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f19, f13, f13, f16, dyn
csrrs x17, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 10(x10)
c.nop
sh3add.uw x17, x18, x15
c.li x20, -9
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, rtz
csrrs x19, fflags, x0
feq.d x17, f17, f16
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, 660
binvi x18, x16, 21
fsgnjx.d f19, f16, f16
csrrs x20, fflags, x0
sraw x20, x17, x13
fmv.w.x f17, x19
csrrs x17, fflags, x0
binvi x20, x17, 55
li x8, 2415919053
amomin.d.rl x18, x18, (x8)
fcvt.wu.d x16, f20, rdn
csrrs x19, fflags, x0
li x18, 4740135796351611509
csrrs x18, time, x18
subw x16, x16, x16
li x11, 2415919051
amoor.w.aqrl x14, x19, (x11)
srai x15, x19, 49
srai x13, x17, 20
froundnx.d f18, f19, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3021065824374427878 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2625883441477400936 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrwi x14, mcause, 27
c.mv x20, x19
fsgnjn.s f13, f14, f20
csrrs x13, fflags, x0
or x16, x18, x20
li x8, 2415919055
c.sd x13, 16(x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -993762224567428521 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8468123918122796250 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919057
lw x14, 16(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x13
fmsub.s f15, f19, f15, f20, rne
csrrs x18, fflags, x0
c.andi x14, 22
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, dyn
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x15
fmin.s f13, f18, f14
csrrs x14, fflags, x0
andi x16, x17, 1374
orc.b x14, x14
li x12, 2415919032
sh x14, 0(x12)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x15, x15
flt.s x16, f13, f20
csrrs x20, fflags, x0
fadd.s f19, f18, f18, rne
csrrs x15, fflags, x0
fence.i
flt.s x19, f16, f19
csrrs x13, fflags, x0
li x9, 2415919068
c.sw x14, 8(x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x17
bext x15, x14, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x18, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x17, -1993
sext.h x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x16, (x9)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 11(x10)
fcvt.d.wu f14, x20
csrrs x16, fflags, x0
fcvt.d.s f16, f18
csrrs x19, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsqrt.d f14, f18, dyn
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 29
fsgnjn.d f14, f14, f20
csrrs x17, fflags, x0
add.uw x18, x16, x19
srlw x13, x17, x15
li x12, 2415919052
amomin.w.rl x16, x13, (x12)
mulhu x15, x17, x18
mulhu x17, x17, x17
li x11, 2415919055
sh x19, 3(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -1822
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
orc.b x14, x14
li x8, 2415919064
amoxor.d x15, x20, (x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x20, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clz x17, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x20, x15, (x8)
slli.uw x17, x13, 53
fmv.d.x f19, x19
csrrs x20, fflags, x0
minu x13, x13, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
andi x14, x20, -690
mul x13, x14, x16
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x18, x17
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, rne
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x20, (x8)
fsgnjx.s f18, f16, f15
csrrs x20, fflags, x0
sh2add.uw x13, x15, x17
addi x20, x19, 1311
li x10, 2415919040
amoswap.d x17, x16, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
ori x19, x13, 1335
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f17, f19, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x15, x16, x15
fcvt.lu.s x19, f18, dyn
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x15, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x18, x14, (x8)
c.mv x18, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
or x16, x20, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
bclri x19, x16, 56
fli.s f13, 0x1.0p-4
csrrs x15, fflags, x0
c.mv x18, x18
fminm.s f18, f13, f18
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f14, f17, f20
csrrs x20, fflags, x0
li x10, 2415919032
lw x14, 0(x10)
fmin.d f17, f17, f17
csrrs x17, fflags, x0
fence.i
subw x14, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x13, x20, x15
li x9, 2415919034
amominu.d.aqrl x20, x16, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x14, x14, -1755
li x12, 2415919047
sd x16, 3(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x15, x14, -19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x17, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 24
mulhsu x17, x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x20, x20, x15
sh1add.uw x15, x18, x15
li x11, 2415919055
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x18, (x11)
li x8, 2415919065
lbu x18, 8(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
cpop x13, x15
li x10, 2415919064
amomax.d.aq x16, x18, (x10)
orc.b x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f15, 0x1.0p-8
csrrs x18, fflags, x0
slti x20, x20, -654
fence.tso
slli.uw x14, x14, 14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x14
fltq.d x16, f16, f17
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rne
csrrs x19, fflags, x0
froundnx.d f19, f15, rdn
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x16, x16, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
add x19, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x14, x13, x13
fnmadd.s f18, f18, f15, f13, rne
csrrs x16, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 12(x9)
mulhu x19, x14, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x17, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x16
sraw x13, x14, x15
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 3(x11)
fmin.d f16, f16, f14
csrrs x15, fflags, x0
li x10, 2415919047
amomin.d x20, x14, (x10)
fmaxm.s f14, f16, f14
csrrs x15, fflags, x0
fcvt.l.d x13, f16, rup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x19
fcvt.s.w f14, x17, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
bclr x18, x16, x17
fsqrt.s f17, f14, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, rdn
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x15, 19
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
cpop x18, x20
li x10, 2415919041
c.sw x14, 12(x10)
froundnx.d f16, f16, rup
csrrs x13, fflags, x0
fcvt.d.w f19, x19
csrrs x16, fflags, x0
binv x17, x15, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f19, f18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh1add.uw x14, x16, x20
fsqrt.s f19, f18, dyn
csrrs x14, fflags, x0
li x11, 2415919036
sh x20, 1(x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x14, x19
fence i, ior
li x12, 2415919056
sh x17, 3(x12)
fcvt.d.l f14, x14, rdn
csrrs x19, fflags, x0
fclass.d x15, f13
csrrs x14, fflags, x0
c.or x13, x15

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