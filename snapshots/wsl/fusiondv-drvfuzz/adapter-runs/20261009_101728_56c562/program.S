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
li x13, 0x953a3525e901f612
li x14, 0xddc3ab358a69d898
li x15, 0xa933a6355696aba4
li x16, 0x2a02cb483767bbfe
li x17, 0x5773cee651d77816
li x18, 0xafe4bf4840cc15cc
li x19, 0xf688b76c03260709
li x20, 0xf727075dcc62e981
li x8, 0x97e3f92936fc7c80
fmv.d.x f13, x8
li x8, 0x4631f71d91a4689
fmv.d.x f14, x8
li x8, 0x40f177a5f55aeba6
fmv.d.x f15, x8
li x8, 0xbd5d38bb70e9bd50
fmv.d.x f16, x8
li x8, 0x86c93d5b9bd83370
fmv.d.x f17, x8
li x8, 0xe81ed817d9daeed8
fmv.d.x f18, x8
li x8, 0xf9fa621d86557b40
fmv.d.x f19, x8
li x8, 0x8364da1a07bae896
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x983d00aacbdf71df
sd x10, 0(x9)
li x10, 0xfede9cf55fef9a55
sd x10, 8(x9)
li x10, 0x214b40114c882fb8
sd x10, 16(x9)
li x10, 0x2182a1cc285a8dee
sd x10, 24(x9)
li x10, 0x9afc9b1c6c4e5014
sd x10, 32(x9)
li x10, 0xd67674c1c3fa6a1
sd x10, 40(x9)
li x10, 0x8c53132bf0ddbc54
sd x10, 48(x9)
li x10, 0x35f2950d4f3f4bed
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x2, 2415919042
c.ldsp x19, 0(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x14, -203
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919044
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x19, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x17
maxu x13, x16, x16
mul x15, x14, x17
li x11, 2415919066
amomaxu.d.rl x17, x20, (x11)
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 11(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sext.b x17, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
csrrsi x19, dscratch1, 13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x20, (x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x14, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x18, x14
fdiv.s f13, f17, f18, rup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x18, x16
fleq.s x15, f15, f15
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x17, x18, (x10)
fround.s f14, f18, rne
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fltq.d x19, f20, f19
csrrs x17, fflags, x0
fence.i
fmsub.d f18, f15, f13, f20, rdn
csrrs x14, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x19, x20
flt.d x17, f15, f15
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x18, x13
fleq.s x14, f13, f20
csrrs x17, fflags, x0
srlw x19, x15, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
xor x15, x14, x13
fli.d f19, 1.75
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x16, x19, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x20, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x20, fflags, x0
sub x15, x18, x14
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 598
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x18, 56
c.lui x20, 0xfffe1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 3(x11)
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f16, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 17
sll x14, x18, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x16, x17, x15
li x18, 4014238027077082699
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval2, x18
fmv.d.x f13, x18
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x15, f13, f17
csrrs x19, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 7(x10)
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
or x19, x20, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x15, x13, -1148
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x16, 14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2838178064 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 601020634 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f19, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x17, (x9)
fmadd.d f16, f18, f17, f13, dyn
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 40
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
bext x18, x20, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x19, f16, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 8(x11)
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x16, x18
li x12, 2415919072
lb x18, 3(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mul x20, x13, x16
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
fclass.s x17, f19
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x19, x17, x14
fli.s f13, 0.375
csrrs x15, fflags, x0
min x15, x20, x15
fnmsub.s f15, f20, f18, f20, rdn
csrrs x13, fflags, x0
fli.s f18, 1.0
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x15, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x20, x15, -1931
li x13, 0 # SDModel boundary_value: integer boundary operand
max x14, x13, x15
li x2, 2415919071
c.swsp x16, 12(sp)
clzw x16, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x20, x15, (x12)
li x12, 2415919061
c.sw x14, 8(x12)
cpop x17, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x16
li x2, 2415919035
c.swsp x19, 12(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
orc.b x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sext.b x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, -6
c.nop
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x17, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, 1492
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x15, (x8)
c.li x13, -15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x20, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
minu x15, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x19, x17, 4
fleq.s x20, f14, f14
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
zext.h x15, x20
bclri x15, x20, 1
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x14, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.d x14, f19, dyn
csrrs x20, fflags, x0
li x9, 2415919063
amomax.d.aq x18, x16, (x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 0(x8)
fence.tso
li x8, 2415919053
c.sw x13, 16(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -15
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rne
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rdn
csrrs x20, fflags, x0
fleq.s x19, f20, f15
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x18, x13, x16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
binv x16, x13, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f14, f16, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
fminm.d f15, f17, f13
csrrs x16, fflags, x0
fsgnj.d f19, f13, f15
csrrs x13, fflags, x0
fence.i
fltq.s x17, f18, f14
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
min x18, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x14, x14, 31
remuw x20, x14, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x15, x18, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x13, -1183
c.srli x14, 2
slt x20, x17, x14
andi x13, x13, 933
fcvt.d.w f17, x17
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
binv x15, x20, x20
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 10(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x18, f14, dyn
csrrs x18, fflags, x0
fltq.d x17, f18, f20
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x18, x16, 39
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x19, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.b x18, x13
binvi x16, x18, 52
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x18, fflags, x0
li x9, 2415919038
amomin.d.rl x17, x13, (x9)
fltq.s x18, f14, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x19, (x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 57
li x14, 1 # SDModel boundary_value: integer boundary operand
srli x18, x14, 30
fmin.d f19, f18, f16
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x19, x20, x16
fsqrt.s f17, f16, rtz
csrrs x16, fflags, x0
ori x18, x16, 275
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x19, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f19, f14, f16
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x17, x15, 290
fli.d f20, -1.0
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x20, x20, 49
fence.tso
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 15(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f13, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
srlw x13, x13, x13
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x18, x17
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x13, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x19, x14, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
ctz x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x19, x19, (x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x16, x19, 6
fence ow, or
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x14, x14, x16
fli.s f13, -1.0
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919057
amoxor.w.rl x16, x18, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x15, x19
fmv.x.w x19, f17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x19, x14, 31
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 13(x10)
fadd.s f18, f16, f20, rne
csrrs x20, fflags, x0
fcvt.l.d x16, f16, rtz
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x17, x20, (x8)
fence.i
fltq.s x18, f20, f18
csrrs x18, fflags, x0
fence w, rw
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x18, x15, -728
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x17, f19, f20
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919064
li x16, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x19, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x18, x17
li x9, 2415919048
amomax.d.rl x13, x15, (x9)
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 2(x11)
fcvt.lu.d x19, f15, dyn
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x15, x14, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x11, 2415919041
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f20, f14, f14, rup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x18, x20, (x11)
fsub.d f19, f14, f17, rtz
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x17, f16, f14
csrrs x18, fflags, x0
fmadd.d f14, f15, f15, f17, rup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x15, x15, x15
li x8, 2415919069
lw x19, 13(x8)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 4(x10)
mul x15, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
zext.h x14, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x19, x15
li x17, 8844321853018867714
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x16, cycle, x17
fmul.s f14, f15, f17, rup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 6(x10)
c.lui x16, 0x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x20, fflags, x0
lui x15, 245760
fmsub.s f13, f15, f13, f16, rne
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 7(x12)
csrrs x19, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 11(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x20, x17, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x20, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x17, x16, -1599
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rtz
csrrs x14, fflags, x0
flt.d x18, f20, f17
csrrs x19, fflags, x0
c.add x13, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x19, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x16, x17, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x17, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, dyn
csrrs x15, fflags, x0
fmv.x.d x20, f14
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 34
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3206095121715914525 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -3865247352125349391 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x17, f17, f17
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x16, 498
c.add x20, x18
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x12)
fli.s f14, 1.75
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.w x17, f16
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
and x19, x15, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x17, x14
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 9(x8)
c.ebreak
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.b x20, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x20, x15, 16
fclass.s x20, f19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x17, x18, (x12)
sltiu x14, x15, 1544
li x11, 2415919050
amoor.d.aqrl x18, x13, (x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x15, x13, -1299
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
ori x16, x15, -1788
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x14, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x20, -1746
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x15, x13, (x8)
li x11, 2415919034
amominu.d.aq x14, x14, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x17, x18, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, rmm
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 15(x8)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 11(x11)
fcvt.s.lu f18, x14, rdn
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x16, x17
flt.s x17, f18, f20
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x9, 2415919046
amoadd.d.rl x20, x19, (x9)
fltq.d x15, f15, f19
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
min x17, x15, x14
fsgnj.d f17, f16, f20
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 0(x12)
fcvt.s.l f16, x19, rmm
csrrs x16, fflags, x0
fdiv.d f19, f20, f15, rtz
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
lui x17, 815104
li x10, 2415919054
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x17, x19
fcvt.lu.d x15, f19, rup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x15, x15
li x9, 2415919070
fsd f18, 1(x9)
csrrs x19, fflags, x0
fmax.s f18, f19, f16
csrrs x18, fflags, x0
remw x17, x19, x13
li x12, 2415919035
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x17, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x16, x14, 19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x19, x13, 1954
c.addi16sp sp, 16
li x11, 2415919032
amomax.d.rl x15, x17, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x14
li x12, 2415919064
amoxor.w.aq x16, x18, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919040
amomaxu.w x13, x16, (x11)
sraw x18, x15, x18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 15(x8)
csrrs x19, fflags, x0
li x9, 2415919068
amoand.d.aqrl x15, x20, (x9)
li x8, 2415919040
amoadd.d x17, x18, (x8)
li x10, 2415919053
sd x14, 3(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x13, (x12)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 11(x9)
fli.s f17, 0x1.0p-7
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 31
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x20, x19
sh2add.uw x13, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x14, -991
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x20
c.add x19, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x15, x15, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x15, x19, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x19, x16, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, -30
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.d x15, f17, f17
csrrs x13, fflags, x0
sext.b x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x16, x19, 29
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.s f20, f14, f16, dyn
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addi x13, -8
li x12, 2415919070
li x14, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x14, (x12)
fmaxm.d f14, f15, f16
csrrs x15, fflags, x0
fsgnjx.s f20, f15, f15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919035
c.sw x13, 8(x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x15, x18, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x20, x15
fleq.s x20, f20, f20
csrrs x20, fflags, x0
binv x20, x13, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x15, x17, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x20
li x11, 2415919049
sh x18, 4(x11)
fleq.s x15, f15, f20
csrrs x15, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x13
fcvt.w.s x16, f15, rup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919034
amoxor.d.aqrl x18, x18, (x11)
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x20, x15, (x12)
mul x18, x15, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
binv x19, x19, x18
fsub.s f16, f20, f20, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 12(x12)
and x13, x18, x16
fmaxm.s f17, f14, f15
csrrs x14, fflags, x0
bclr x14, x15, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x16, 26
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x13, (x11)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x13, x17
sltu x16, x15, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f18, f18, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x18, x17, x17
fle.d x17, f15, f15
csrrs x15, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 10(x8)
fmaxm.d f19, f20, f20
csrrs x16, fflags, x0
fence iorw, i
li x10, 2415919064
amoxor.d.aqrl x13, x17, (x10)
fli.s f17, 0.3125
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x15, x19, x16
fdiv.d f14, f20, f17, rmm
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x14, 15
sh2add x18, x13, x20
fmin.s f15, f14, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919062
amoand.d.aq x20, x17, (x8)
sraiw x14, x17, 19
li x11, 2415919058
c.lw x14, 8(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
and x13, x20, x14
c.srli x15, 25
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x15, x18
mulh x16, x19, x17
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x13, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x13, f14, f13
csrrs x20, fflags, x0
li x8, 2415919065
ld x19, 13(x8)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x15
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 7(x10)
addw x15, x17, x20
c.nop
divw x19, x14, x19
fmadd.s f20, f13, f13, f17, dyn
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x16, x15, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x16, x19, 54
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x18, x15, 1711
addw x20, x19, x13
lui x15, 483328
clz x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f13, f20, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f20, f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919068
amominu.d.aq x19, x17, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
bset x16, x13, x14
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 2(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 11
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
bseti x19, x13, 51
fli.d f17, 3.0
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x16, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, -1918
li x13, 0 # SDModel boundary_value: integer boundary operand
minu x18, x13, x13
sltiu x13, x17, 487
sext.b x14, x16
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 6(x9)
c.sub x15, x15
flt.s x14, f17, f16
csrrs x19, fflags, x0
li x12, 2415919059
amomax.w.rl x14, x16, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x16, x17, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, rtz
csrrs x18, fflags, x0
addiw x17, x18, -1716
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x20
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 5(x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x18, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x15
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x14, x18, -106
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919051
amoswap.d.rl x19, x13, (x8)
add x20, x14, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x18, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 36
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x16
remu x19, x17, x17
fence.tso
fcvt.d.s f19, f19
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 30
c.ebreak
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x19, x18
fence ir, io
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x18, x16, x16
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 10(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x15, x14, (x8)
fence.tso
csrrwi x13, mtval2, 28
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 44
orc.b x17, x18
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 4(x8)
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x14, x15, (x11)
li x9, 2415919055
lhu x15, 1(x9)
li x19, 0 # SDModel boundary_value: integer boundary operand
bseti x20, x19, 61
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x17, -430
fminm.s f14, f20, f14
csrrs x18, fflags, x0
sh3add x17, x20, x15
li x10, 2415919042
lb x17, 5(x10)
sh3add.uw x16, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 9(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x15, x18, (x11)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 16(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f16, f16, f18, rup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x20, x14, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x17, x17, (x10)
fli.d f16, 2.0
csrrs x17, fflags, x0
remu x19, x19, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x18, x18, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x14
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x13, x20, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, -354
fltq.d x20, f13, f19
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x15, x16, x14
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 10(x8)
li x8, 2415919039
li x13, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x18, (x8)
fleq.s x16, f20, f15
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x18, x13, x20
c.lui x15, 0x1d
fmul.s f16, f17, f18, rne
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srli x16, x16, 1
fnmsub.d f13, f20, f16, f16, rtz
csrrs x20, fflags, x0
feq.d x19, f16, f15
csrrs x18, fflags, x0
fltq.d x14, f15, f17
csrrs x15, fflags, x0
c.sub x15, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x16, 39
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 2(x8)
fclass.s x20, f20
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3091117123 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4287533784 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x19, x17
sltu x20, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, rtz
csrrs x16, fflags, x0
c.ebreak
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x16, x15, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x19, f14, f16
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -26
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
clz x13, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, -6
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f15, f20, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, rmm
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x15, (x9)
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x19, x18, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4130358226875049331 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -6784824568816273471 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x16, 61
fminm.s f16, f16, f18
csrrs x19, fflags, x0
li x11, 2415919070
lb x13, 11(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 9(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x20, x20, x16
sh2add x19, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x14, x14
fence.i
c.lui x15, 0xfffe6
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f20, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 11(x10)
li x12, 2415919064
lbu x15, 6(x12)
c.lui x15, 0x15
slti x20, x16, 859
fli.d f15, 256.0
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f19, f18, f18
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x18, 0x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, dyn
csrrs x15, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.subw x14, x14
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x19, x14
li x11, 2415919056
amoswap.w x17, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence ow, i
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x20, x16
li x8, 2415919058
amoadd.w.rl x17, x18, (x8)
c.ebreak
fsgnjn.d f19, f15, f17
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x17, x19, (x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x17, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f16, f20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x15, x17
li x11, 2415919064
amoand.d.aq x13, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x14, f18, f18
csrrs x19, fflags, x0
c.nop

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