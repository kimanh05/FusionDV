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
li x13, 0x8b770548d6a35bb2
li x14, 0xab8bfba2b8285a7c
li x15, 0xb361a1b52b189e50
li x16, 0x939a21061892eed9
li x17, 0xfd6a476a5f2606bf
li x18, 0x8086de56bfa0c66c
li x19, 0xb41b1af3960e86a3
li x20, 0x30bb2e43ebf01588
li x8, 0x1c6cc74aeb5b7af0
fmv.d.x f13, x8
li x8, 0x4f6653387fa40997
fmv.d.x f14, x8
li x8, 0xaac455793e8c1aa
fmv.d.x f15, x8
li x8, 0x5f125de88471f695
fmv.d.x f16, x8
li x8, 0x9682bfc1510c4da0
fmv.d.x f17, x8
li x8, 0xc0607a60a8583537
fmv.d.x f18, x8
li x8, 0x63db1c5dc2a3e46d
fmv.d.x f19, x8
li x8, 0xcb1a0538990e6e24
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6a07ae7d0c24b954
sd x10, 0(x9)
li x10, 0xfd452f4e6b64e6e
sd x10, 8(x9)
li x10, 0x86f806b5f4b589a1
sd x10, 16(x9)
li x10, 0xdf28e31092392f98
sd x10, 24(x9)
li x10, 0xea80b79d535dda6a
sd x10, 32(x9)
li x10, 0x7f88a0fed53b35c2
sd x10, 40(x9)
li x10, 0x2f640ef862ac2048
sd x10, 48(x9)
li x10, 0x4e4707d7b0033725
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919048
amoswap.w.aqrl x20, x13, (x8)
fsgnj.s f13, f14, f15
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bclri x13, x16, 52
mulw x20, x13, x16
addi x19, x15, -158
fmaxm.d f15, f15, f19
csrrs x16, fflags, x0
fence.i
sh3add.uw x15, x15, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x20, x20, 37
li x10, 2415919058
amominu.d x18, x19, (x10)
c.slli x15, 30
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f14, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x13, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x17, x17, (x10)
sh2add.uw x14, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
max x15, x18, x15
fsgnjn.d f13, f13, f13
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x15
ctzw x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -3294224576125204398 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x16, 9
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x16, x14, x15
li x11, 2415919053
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x15, (x11)
rem x17, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.d f16, f18, f20
csrrs x15, fflags, x0
fnmadd.s f18, f19, f15, f15, rtz
csrrs x18, fflags, x0
flt.s x15, f19, f16
csrrs x13, fflags, x0
fsgnj.s f18, f20, f19
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
binvi x19, x14, 44
fcvt.d.l f18, x19, dyn
csrrs x19, fflags, x0
fsgnjn.s f18, f20, f13
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x15, x19
li x12, 2415919032
amoadd.d x16, x17, (x12)
fround.s f14, f17, dyn
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x19, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 1(x10)
min x13, x20, x20
c.addi x17, -32
srli x20, x14, 40
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.wu f15, x15, dyn
csrrs x13, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 9(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x15, x15
fcvt.d.wu f16, x18
csrrs x19, fflags, x0
fmaxm.s f17, f17, f16
csrrs x19, fflags, x0
add x20, x20, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x14, f14, f15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x14, mtval, 29
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
fcvt.s.d f13, f14, rdn
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x12)
fcvt.s.wu f15, x16, rmm
csrrs x18, fflags, x0
fmaxm.d f16, f18, f16
csrrs x15, fflags, x0
c.addi x16, -15
c.li x17, 0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, rup
csrrs x18, fflags, x0
c.add x14, x19
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 14(x9)
csrrs x16, fflags, x0
c.ebreak
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x18, x17
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x17, x18, 937
fmax.s f19, f19, f14
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.d f19, f18, rne
csrrs x19, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 11(x10)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f17, f18, f13, f14, rne
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x13, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x14, x20, x13
fsgnjn.d f17, f20, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.d f19, f14, f14, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 13(x12)
fence iow, iow
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x15
fdiv.d f15, f13, f16, rup
csrrs x20, fflags, x0
ctzw x17, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
max x14, x16, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x16
c.nop
li x9, 2415919063
lwu x20, 7(x9)
li x8, 2415919068
amoswap.d.aq x19, x16, (x8)
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 6(x8)
slli.uw x14, x14, 60
c.andi x15, -10
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x19, x16, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
minu x18, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f18, f20, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f17, f19, f15, f13, dyn
csrrs x15, fflags, x0
divu x13, x14, x18
sllw x16, x18, x18
li x12, 2415919068
amoor.d.aqrl x16, x16, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x17
fcvt.s.lu f18, x20, rup
csrrs x15, fflags, x0
fminm.s f14, f16, f17
csrrs x19, fflags, x0
fmaxm.s f13, f14, f16
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x18
li x11, 2415919063
amoxor.d.aqrl x14, x15, (x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x16, -23
li x14, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x19, 1651
fle.d x13, f17, f13
csrrs x14, fflags, x0
c.lui x20, 0xf
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x13
li x12, 2415919060
lhu x20, 6(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x12, 2415919056
sb x17, 5(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
remu x14, x18, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x14, x13, x17
fmv.x.w x16, f16
csrrs x15, fflags, x0
sub x20, x15, x18
li x2, 2415919033
c.swsp x15, 16(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x13, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f13, f15, f13
csrrs x20, fflags, x0
fsgnj.d f19, f18, f18
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x16
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x13, -1246
bclri x15, x14, 33
li x8, 2415919048
lw x19, 8(x8)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x14, x18, x15
li x9, 2415919069
amomin.w.rl x17, x20, (x9)
fcvt.s.w f20, x20, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f17, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, 282
c.addw x14, x14
li x9, 2415919054
amoadd.w.rl x17, x15, (x9)
ctzw x15, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
binvi x15, x20, 58
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x18, x17
srli x14, x16, 3
flt.s x15, f18, f19
csrrs x17, fflags, x0
fence.i
fle.s x15, f17, f17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -5492046954931435500
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrs x20, cycle, x20
fmul.s f14, f17, f14, rne
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919055
lhu x15, 16(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 61
fdiv.d f15, f13, f18, rmm
csrrs x18, fflags, x0
mulh x18, x15, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f18, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x19, x13, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addi x15, 31
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x16, f15, f19
csrrs x14, fflags, x0
slliw x17, x13, 17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x19, x13, -571
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 45
binvi x16, x13, 63
feq.d x16, f19, f17
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, rup
csrrs x14, fflags, x0
fence.i
sext.h x18, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x15
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x19
c.addiw x20, -14
fdiv.d f16, f16, f19, dyn
csrrs x14, fflags, x0
fsgnj.d f18, f18, f15
csrrs x13, fflags, x0
mulhsu x16, x15, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
min x13, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f13, f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919034
amoand.w.rl x19, x18, (x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x14, x17, (x10)
li x12, 2415919061
fsw f18, 12(x12)
csrrs x14, fflags, x0
slt x13, x17, x13
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
c.srai x13, 10
cpopw x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033
flw f20, 7(x12)
csrrs x16, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 15(x9)
ori x18, x18, 1957
fli.d f17, 0x1.0p-15
csrrs x17, fflags, x0
fmin.s f16, f16, f19
csrrs x13, fflags, x0
c.ebreak
li x8, 2415919064
amomax.w.aq x18, x20, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x20, x15, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x14, x15
li x8, 2415919072
ld x15, 15(x8)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x16, x16
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 14(x9)
fcvt.l.s x15, f18, dyn
csrrs x16, fflags, x0
fclass.d x16, f17
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x13, x17
fmaxm.s f19, f18, f14
csrrs x15, fflags, x0
srai x19, x16, 38
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x19, x15, 23
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 15(x8)
li x11, 2415919060
amoswap.d.rl x16, x16, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x14
li x11, 2415919051
lbu x17, 5(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x19, x15
fmaxm.s f18, f13, f14
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x19, 11
fence.tso
addi x20, x13, 1438
fmul.d f14, f16, f16, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x19
fminm.s f19, f15, f16
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x17, x20
fltq.d x19, f15, f13
csrrs x17, fflags, x0
fence.i
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 10(x11)
sraw x20, x15, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x18
li x8, 2415919071
sb x20, 7(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x19, f15, f13
csrrs x17, fflags, x0
li x9, 2415919054
lwu x20, 12(x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x20, x17, (x10)
c.addi x16, 3
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x15, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fsgnjx.d f13, f15, f16
csrrs x20, fflags, x0
fnmsub.s f14, f15, f16, f19, rup
csrrs x16, fflags, x0
c.andi x15, -22
binvi x20, x14, 41
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x13, x19, (x10)
slt x19, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x11)
minu x15, x19, x13
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 10(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x20, (x12)
fmsub.d f17, f16, f16, f20, dyn
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh1add.uw x16, x14, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
add x13, x20, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x20, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 15(x11)
csrrs x15, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x20, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
slti x19, x17, 560
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 10(x10)
c.sub x14, x15
sh1add x16, x16, x16
li x10, 2415919032
c.lw x13, 16(x10)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 6(x12)
li x11, 2415919054
lb x13, 9(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrwi x18, mcause, 1
li x13, -1 # SDModel boundary_value: integer boundary operand
max x16, x13, x17
sh3add x20, x20, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x13, x20, (x11)
li x9, 2415919032
amomax.w.rl x20, x14, (x9)
bset x16, x16, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 29
li x8, 2415919061
sh x14, 8(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x20, fflags, x0
fleq.d x20, f16, f18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x20, f19, f17
csrrs x17, fflags, x0
fence.i
c.lui x17, 0xfffe9
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x13, (x12)
bext x17, x15, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x16, (x11)
li x9, 2415919064
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x17, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x19, x15, x16
fmadd.d f20, f19, f19, f18, rup
csrrs x15, fflags, x0
fence.i
c.slli x13, 54
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
max x15, x15, x20
sh3add.uw x19, x13, x15
li x8, 2415919064
c.sd x13, 16(x8)
fence.i
fence.i
fclass.d x14, f16
csrrs x15, fflags, x0
srlw x17, x19, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x14, rup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, dyn
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x20, x19
maxu x19, x14, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x18, x17
li x8, 2415919060
amoswap.w.aqrl x18, x14, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f19, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919069
c.lw x14, 12(x8)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x17, x17
li x2, 2415919041
c.swsp x19, 4(sp)
fcvt.lu.d x19, f18, rtz
csrrs x19, fflags, x0
li x10, 2415919052
fsw f18, 6(x10)
csrrs x15, fflags, x0
sext.h x16, x15
li x11, 2415919051
sh x14, 14(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x17, -2
add x19, x13, x17
flt.d x14, f14, f18
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sra x18, x13, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x14
csrrs x16, fflags, x0
fmsub.d f19, f15, f14, f13, dyn
csrrs x18, fflags, x0
bset x20, x14, x16
csrrwi x19, mcause, 11
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x16
and x18, x16, x20
froundnx.s f18, f15, dyn
csrrs x14, fflags, x0
divuw x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addiw x20, 20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x18, 49
c.lui x17, 0xfffe5
fminm.s f19, f19, f18
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 8(x12)
srai x20, x17, 4
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f19, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f17, f19, f14, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x17, 22
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x18, (x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, dyn
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
andi x14, x19, 502
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x20, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x14, x17, (x9)
fmul.d f19, f13, f16, rne
csrrs x18, fflags, x0
fcvt.lu.s x18, f13, dyn
csrrs x19, fflags, x0
froundnx.d f17, f18, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x18, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x16, x18, x14
froundnx.d f14, f13, dyn
csrrs x14, fflags, x0
fcvt.d.w f18, x14
csrrs x15, fflags, x0
rem x20, x16, x20
li x11, 2415919049
amoand.w.aqrl x14, x14, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x19, fflags, x0
fleq.d x17, f15, f19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x15, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x13, 452
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 0(x9)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
addi x14, x13, 1163
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, 488
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f20, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmaxm.d f20, f20, f13
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x15, x14, x17
addw x15, x20, x20
c.addiw x13, -14
fdiv.s f19, f16, f19, dyn
csrrs x18, fflags, x0
li x10, 2415919050
lwu x15, 10(x10)
fltq.d x18, f16, f15
csrrs x20, fflags, x0
xori x16, x20, -1059
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x18, x15, (x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x19, 17
fltq.d x16, f16, f15
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.s f16, f13, f13
csrrs x20, fflags, x0
slli x17, x14, 59
c.li x19, 19
li x12, 2415919046
amoxor.d.aqrl x18, x15, (x12)
li x10, 2415919071
lhu x16, 16(x10)
fmul.d f20, f20, f17, rtz
csrrs x20, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 16(x8)
li x10, 2415919033
fsw f16, 2(x10)
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x14
remw x19, x14, x16
add x19, x17, x15
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
bext x20, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srli x14, 37
li x9, 2415919049
amoxor.w.rl x16, x20, (x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x14, x16
c.or x15, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x20, -1380
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, dyn
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x17, x14, 60
bexti x16, x17, 15
addw x17, x16, x14
slli x17, x20, 45
sh1add x18, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
bexti x19, x13, 10
bext x14, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x16, x16
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x20, x14
ctz x17, x14
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 3(x11)
csrrs x14, fflags, x0
ori x16, x14, -598
slti x19, x19, -1400
fadd.s f17, f20, f20, rdn
csrrs x16, fflags, x0
li x10, 2415919071
amoadd.d.aqrl x18, x16, (x10)
fltq.d x14, f14, f16
csrrs x15, fflags, x0
fcvt.l.d x15, f17, rtz
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x20, 1216
c.srli x14, 3
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srai x14, x16, 24
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 5(x10)
csrrs x15, fflags, x0
mulhsu x17, x19, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x17, (x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rup
csrrs x18, fflags, x0
add.uw x16, x13, x18
fcvt.w.d x18, f18, rup
csrrs x16, fflags, x0
fcvt.lu.s x15, f19, rne
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
subw x17, x17, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
subw x13, x13, x20
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 7(x11)
fcvt.d.wu f18, x20
csrrs x17, fflags, x0
froundnx.s f13, f16, dyn
csrrs x15, fflags, x0
fcvt.wu.d x18, f18, rmm
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x20, x18, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 24
fleq.s x13, f13, f18
csrrs x17, fflags, x0
li x2, 2415919065
c.lwsp x14, 16(sp)
fsgnjn.d f14, f15, f17
csrrs x15, fflags, x0
remu x17, x16, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x14, x19, x18
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x18, 324
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 19
fclass.d x14, f15
csrrs x16, fflags, x0
li x9, 2415919070
lb x17, 9(x9)
fcvt.wu.d x15, f13, rne
csrrs x18, fflags, x0
fence.i
li x2, 2415919047
c.ldsp x17, 16(sp)
li x10, 2415919040
amoor.d.rl x17, x19, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x13
li x11, 2415919060
amomax.w.aq x19, x18, (x11)
lui x16, 876544
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x15, x20, -1032
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1415257991 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x16, x15, x14
slti x16, x18, -2
sh2add.uw x18, x15, x20
sh3add.uw x20, x19, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x18, x18, (x9)
fence.i
fsgnjn.d f17, f16, f16
csrrs x20, fflags, x0
li x9, 2415919042
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x18, (x9)
c.lui x15, 0xfffe7
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x15, x20, x19
fsub.d f17, f16, f14, rne
csrrs x19, fflags, x0
sext.h x20, x20
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 11(x10)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 1(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x20, fflags, x0
fsgnjn.s f20, f20, f13
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x16, x16
fcvt.s.wu f19, x14, rne
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x13, x16, x18
sh3add.uw x15, x16, x13
li x8, 2415919067
lb x15, 9(x8)
fmul.d f19, f14, f19, rne
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x19, x15
orc.b x19, x15
li x2, 2415919067
c.lwsp x18, 8(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, dyn
csrrs x15, fflags, x0
c.andi x14, -23
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x18, x15, (x11)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 2(x12)
fcvt.s.lu f13, x19, rdn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f16, f20, f20
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x17, x16, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x18, x13, (x12)
or x14, x19, x13
or x13, x15, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f15, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x14, x14, x20
fsgnjn.s f20, f19, f16
csrrs x20, fflags, x0
fsgnj.s f16, f13, f20
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x19, 1
srl x14, x13, x17
fnmsub.s f19, f17, f13, f16, rtz
csrrs x13, fflags, x0
c.add x15, x20
li x10, 2415919041
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x15, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x13, x18, (x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x17, x14, 620
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -9
add x13, x19, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 27
maxu x13, x18, x18
addi x14, x17, -1088
sh1add x16, x18, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x20, x15, x19
ctz x13, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x18
li x2, 2415919044
c.sdsp x14, 8(sp)
srai x16, x17, 20
clz x17, x19
remw x18, x20, x14
fence.i
fsqrt.d f19, f16, rdn
csrrs x20, fflags, x0
fadd.d f20, f19, f19, dyn
csrrs x13, fflags, x0
c.lui x14, 0x3
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 5(x8)
fadd.d f17, f16, f17, rne
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x17, x15
c.slli x15, 17
fcvt.s.d f19, f18, rdn
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x19, x18
add.uw x13, x18, x13
addi x20, x20, 1026
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x20, mcause, 9
c.nop
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x16, x13
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x19, dyn
csrrs x13, fflags, x0
li x14, 5068088393450328810
csrrw x17, mtval2, x14
csrrsi x17, dpc, 0
srl x17, x17, x14
sext.h x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f19, f15, f16
csrrs x20, fflags, x0
fle.d x19, f17, f13
csrrs x13, fflags, x0
fnmadd.d f16, f13, f20, f14, rmm
csrrs x15, fflags, x0
c.and x13, x13
c.lui x18, 0x2
lui x14, 147456
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 15(x10)
li x8, 2415919032
c.sw x14, 12(x8)
c.or x13, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x20, x15, 60
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x18, fflags, x0
fcvt.d.s f18, f17
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x13, x14, 60
li x13, -1 # SDModel boundary_value: integer boundary operand
max x14, x13, x14
bexti x13, x17, 62
sltu x13, x17, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x13, x14
fcvt.d.s f18, f17
csrrs x19, fflags, x0
fmadd.d f14, f15, f15, f19, dyn
csrrs x14, fflags, x0
fmsub.d f18, f15, f18, f13, rne
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, -2
li x10, 2415919069
amomax.w.aq x15, x15, (x10)
lui x14, 331776
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x19, (x9)
c.addiw x16, -2
li x9, 2415919038
amominu.d.aqrl x17, x17, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2302502199 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1087785764 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rmm
csrrs x15, fflags, x0
feq.d x19, f19, f16
csrrs x20, fflags, x0
fleq.d x17, f20, f16
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x16
slli.uw x17, x14, 42
sh2add x19, x17, x13
addw x20, x13, x18
fcvt.d.wu f19, x14
csrrs x14, fflags, x0
fmaxm.d f19, f17, f16
csrrs x15, fflags, x0
fcvt.s.wu f16, x18, rtz
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x20, x19
c.lui x14, 0xffff1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x15, x15
srliw x16, x13, 20
fsqrt.s f15, f13, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
bext x15, x16, x18
bclri x19, x15, 30
ctz x17, x19
li x11, 2415919070
amoadd.d x18, x16, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x16
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 15(x8)
remuw x13, x17, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, dyn
csrrs x20, fflags, x0
fmin.d f15, f19, f20
csrrs x19, fflags, x0
li x12, 2415919039
fld f16, 12(x12)
csrrs x19, fflags, x0
flt.s x17, f17, f16
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x19, (x12)
li x8, 2415919043
sw x16, 1(x8)
li x8, 2415919055
amomax.d.aq x19, x18, (x8)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x16, x16, (x12)
div x20, x13, x15
feq.s x20, f16, f17
csrrs x18, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 1(x11)
c.srli x14, 35
li x12, 2415919063
amoadd.d.aq x16, x19, (x12)
fround.d f20, f17, dyn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x20, x13, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x20, x13, 1104
li x2, 2415919045
c.ldsp x16, 8(sp)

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