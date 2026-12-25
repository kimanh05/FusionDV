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
li x13, 0x4fc29421608666c2
li x14, 0xed88e7068306d3b9
li x15, 0x72cb539a27f0b6ef
li x16, 0x474898cbcdfb0a20
li x17, 0x8a8c86edd51f3c0b
li x18, 0x85d199bb8673f4a8
li x19, 0xa595970e4d0b56d
li x20, 0xd508837ab35baed9
li x8, 0x88e16e271694dbf7
fmv.d.x f13, x8
li x8, 0x22977de229c3088d
fmv.d.x f14, x8
li x8, 0xb2dc1c333c9824b7
fmv.d.x f15, x8
li x8, 0x9555b7e1253fea1d
fmv.d.x f16, x8
li x8, 0x357a50b537b381bd
fmv.d.x f17, x8
li x8, 0xd5bb435822c753b0
fmv.d.x f18, x8
li x8, 0xe9f2604ca10d090b
fmv.d.x f19, x8
li x8, 0x881e4dde1b558a4c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc66eed120acf0a98
sd x10, 0(x9)
li x10, 0xfff657c7e12657f5
sd x10, 8(x9)
li x10, 0xf4cb9a42f89013a4
sd x10, 16(x9)
li x10, 0x289ebac2b6b0f6c0
sd x10, 24(x9)
li x10, 0x5bc189ae25666524
sd x10, 32(x9)
li x10, 0xe11f7a7b3334c916
sd x10, 40(x9)
li x10, 0xfdf1155023fbbaa9
sd x10, 48(x9)
li x10, 0xe72f74a468dba195
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.addiw x20, 4
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 50
fminm.s f20, f16, f18
csrrs x15, fflags, x0
fnmadd.d f16, f16, f14, f14, dyn
csrrs x17, fflags, x0
fround.s f14, f17, rtz
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x16, fflags, x0
fcvt.w.d x19, f18, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
xori x20, x20, 21
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binv x15, x13, x15
sltiu x15, x20, -335
fclass.s x14, f20
csrrs x19, fflags, x0
fcvt.wu.s x15, f18, dyn
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x18
clzw x20, x18
li x9, 2415919066
c.sd x14, 8(x9)
li x9, 2415919066
amoor.w.rl x16, x16, (x9)
sext.b x20, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x16
fminm.d f19, f15, f15
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919060
amoand.d.aqrl x20, x13, (x12)
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
fcvt.s.wu f20, x19, rtz
csrrs x17, fflags, x0
fence.i
li x8, 2415919061
c.sw x14, 16(x8)
c.add x15, x13
maxu x17, x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x18, x14, x17
csrrwi x18, dscratch0, 5
li x8, 2415919066
lb x18, 5(x8)
sltiu x19, x15, -1161
fcvt.s.l f16, x13, rtz
csrrs x13, fflags, x0
c.add x14, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x19, 19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x13, x20
c.or x14, x14
fsqrt.s f13, f14, dyn
csrrs x15, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
fle.d x14, f18, f15
csrrs x16, fflags, x0
fence.i
slliw x17, x15, 24
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 29
li x2, 2415919060
c.swsp x14, 4(sp)
c.subw x13, x13
fdiv.d f13, f17, f17, dyn
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 4(x8)
fmul.d f15, f18, f16, rmm
csrrs x17, fflags, x0
remuw x19, x19, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x14, x19, (x12)
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x14, 0x18
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 2(x9)
csrrs x17, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 10(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x15, (x11)
li x8, 2415919072
lwu x17, 0(x8)
li x2, 2415919068
c.ldsp x15, 16(sp)
li x10, 2415919065
c.sd x14, 0(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x14
fcvt.lu.d x14, f20, rtz
csrrs x17, fflags, x0
li x9, 2415919036
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x16, (x9)
mulh x20, x19, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x18, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
xor x16, x14, x17
li x12, 2415919049
sd x13, 13(x12)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 9(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x20, x17, (x10)
fence.i
mul x17, x14, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x20, x17
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 12(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f18, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6501438056027032000
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x17, time, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rtz
csrrs x17, fflags, x0
fmv.w.x f13, x20
csrrs x15, fflags, x0
ctzw x14, x15
li x9, 2415919044
amominu.w.aqrl x14, x14, (x9)
fli.d f14, 0.25
csrrs x20, fflags, x0
xor x19, x17, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x19, x15, (x9)
bexti x13, x18, 37
sh2add x20, x19, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x15
fcvt.s.l f19, x19, dyn
csrrs x13, fflags, x0
sub x20, x13, x16
fcvt.l.s x17, f17, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x16, x19, x19
sllw x18, x19, x19
li x11, 2415919032
sd x15, 4(x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 2(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 28
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x17
fli.d f15, 0.75
csrrs x14, fflags, x0
c.addw x15, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
zext.h x17, x19
fsub.d f18, f19, f17, rup
csrrs x17, fflags, x0
li x11, 2415919055
amoand.w x14, x16, (x11)
bseti x20, x19, 1
c.add x20, x18
andi x14, x16, -1267
fcvt.w.d x16, f19, rdn
csrrs x14, fflags, x0
li x11, 2415919044
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x17, (x11)
divw x20, x16, x16
remw x20, x13, x15
mulh x16, x18, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
fnmadd.d f16, f17, f20, f20, rup
csrrs x19, fflags, x0
fnmsub.d f14, f14, f16, f19, rup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f20, f17, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x14, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x16, x16, -1664
binv x17, x20, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x16, x13, (x12)
li x2, 2415919061
c.sdsp x20, 16(sp)
flt.s x15, f18, f20
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3086456394 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1067023405 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x18, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x20, x14, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x19, x20, (x11)
li x10, 2415919055
lh x13, 16(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bext x16, x13, x20
li x2, 2415919065
c.ldsp x18, 8(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 5
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x10)
fcvt.d.l f14, x19, dyn
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x19, x20, 20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x19, 35
fmsub.d f13, f13, f19, f19, rup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x15
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 6(x12)
csrrs x15, fflags, x0
subw x16, x14, x18
li x10, 2415919061
c.sw x13, 0(x10)
froundnx.s f14, f17, dyn
csrrs x17, fflags, x0
lui x13, 610304
li x9, 2415919061
amomax.w.aqrl x14, x17, (x9)
li x10, 2415919052
fld f19, 3(x10)
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x19
li x12, 2415919059
fld f19, 6(x12)
csrrs x20, fflags, x0
fnmadd.d f13, f14, f18, f18, rne
csrrs x15, fflags, x0
remu x16, x14, x16
c.add x18, x17
max x17, x15, x15
or x13, x19, x14
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x16, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, rmm
csrrs x16, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 6(x8)
csrrs x17, fflags, x0
fnmsub.s f17, f19, f19, f20, rdn
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x9)
fmaxm.s f15, f14, f15
csrrs x14, fflags, x0
fmv.x.w x16, f15
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x19, x13, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x14, (x12)
srliw x17, x13, 28
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 41
fcvt.lu.s x16, f16, dyn
csrrs x18, fflags, x0
flt.d x19, f20, f17
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x18
fcvt.l.s x16, f16, rtz
csrrs x16, fflags, x0
li x10, 2415919044
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x17, (x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x14, x16, x20
clz x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f16, f17, f13, f15, rmm
csrrs x18, fflags, x0
add x15, x14, x14
fround.s f15, f20, dyn
csrrs x18, fflags, x0
sraiw x20, x15, 19
li x14, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x14, x17
maxu x15, x18, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x19
or x18, x18, x15
mul x20, x19, x19
fnmadd.d f13, f15, f17, f19, dyn
csrrs x13, fflags, x0
srl x17, x16, x20
sh1add x18, x19, x20
fsgnjx.d f15, f20, f14
csrrs x17, fflags, x0
mulhu x16, x15, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f14, f16, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.d f17, f14, rup
csrrs x17, fflags, x0
fli.d f15, 0x1.0p-4
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -32
feq.s x17, f17, f16
csrrs x15, fflags, x0
fence.i
fleq.d x13, f17, f13
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x18, x20
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 12(x10)
csrrs x15, fflags, x0
sub x19, x18, x19
fence.i
c.addi16sp sp, 16
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x17, x15
slt x16, x20, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x19, (x8)
fltq.d x13, f17, f17
csrrs x14, fflags, x0
li x8, 2415919071
sw x13, 9(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x14, fflags, x0
li x10, 2415919064
amoor.d.aq x13, x17, (x10)
fmaxm.s f18, f13, f14
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 4
mulhsu x16, x18, x15
fclass.s x18, f13
csrrs x15, fflags, x0
subw x15, x15, x19
fltq.s x15, f13, f18
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x19, x13, x15
maxu x20, x18, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x14, (x12)
li x9, 2415919036
lh x18, 1(x9)
fadd.d f18, f16, f16, dyn
csrrs x14, fflags, x0
fmsub.s f13, f15, f19, f20, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x18, x19, x17
or x20, x18, x15
fsgnjx.d f13, f14, f13
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, rup
csrrs x14, fflags, x0
mul x19, x17, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x8)
li x10, 2415919049
fsd f17, 1(x10)
csrrs x13, fflags, x0
li x11, 2415919064
fsw f15, 10(x11)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence io, ior
fminm.s f17, f16, f13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
addiw x17, x20, -1852
fcvt.s.wu f16, x14, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f14, f15, f17
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sllw x17, x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f16, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f19, x17
csrrs x14, fflags, x0
fence.i
li x12, 2415919034
amomin.w.rl x17, x13, (x12)
flt.d x17, f20, f17
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.s f16, f15, f17, f17, rtz
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
li x8, 2415919043
fsw f18, 3(x8)
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x13
fence.i
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 2(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x19, x17
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 10(x9)
fcvt.d.lu f13, x17, dyn
csrrs x19, fflags, x0
mulh x14, x20, x20
sh3add.uw x17, x19, x13
fnmsub.d f13, f14, f17, f20, dyn
csrrs x13, fflags, x0
sext.b x16, x13
mulhu x17, x15, x19
li x8, 2415919063
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x18, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmv.x.w x14, f19
csrrs x20, fflags, x0
fcvt.s.l f20, x19, rtz
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x13
c.slli x20, 12
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x15
li x12, 2415919040
fsw f15, 3(x12)
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 21
li x10, 2415919045
ld x16, 16(x10)
fsgnj.d f18, f18, f16
csrrs x13, fflags, x0
ori x19, x18, 1642
fminm.s f19, f18, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919061
amoswap.d.aqrl x14, x16, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x16
remw x15, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x16, (x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x19, x16
fclass.s x15, f19
csrrs x20, fflags, x0
li x8, 2415919053
fsd f15, 9(x8)
csrrs x20, fflags, x0
max x13, x18, x20
fmax.d f19, f20, f15
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.ebreak
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1258048049 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1720730522 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x20, x13, (x10)
fcvt.l.d x17, f18, rne
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 13
and x17, x18, x15
bset x15, x14, x13
li x10, 2415919054
c.sw x15, 8(x10)
rem x15, x17, x13
sraw x19, x19, x16
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addi x16, -18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x17, x19, x14
li x8, 2415919070
amoxor.w.aqrl x15, x19, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, rdn
csrrs x13, fflags, x0
add x17, x16, x20
sraiw x15, x14, 4
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, dyn
csrrs x17, fflags, x0
li x10, 2415919041
amoand.d x18, x17, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x13, fflags, x0
c.mv x15, x17
srliw x14, x14, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
addi x16, x17, 1842
c.mv x16, x14
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 3(x11)
xor x15, x15, x18
fleq.s x17, f14, f19
csrrs x16, fflags, x0
cpop x20, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x20, x13, (x9)
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 15(x8)
max x14, x19, x16
li x11, 2415919048
amoadd.d x15, x19, (x11)
li x8, 2415919063
amoand.w x18, x13, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
bext x16, x13, x18
li x12, 2415919040
lwu x14, 0(x12)
froundnx.d f19, f16, rmm
csrrs x16, fflags, x0
sh3add.uw x13, x19, x14
fsgnjx.s f13, f19, f18
csrrs x20, fflags, x0
fadd.d f13, f13, f17, dyn
csrrs x19, fflags, x0
fle.d x20, f15, f13
csrrs x18, fflags, x0
minu x14, x16, x18
clzw x14, x13
sh1add.uw x17, x17, x16
fsgnjx.d f15, f14, f14
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f15, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f17, f20, f20
csrrs x20, fflags, x0
fltq.s x13, f13, f16
csrrs x17, fflags, x0
c.nop
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 0(x8)
li x8, 2415919045
li x13, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x14, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x18, x15, x15
fcvt.d.lu f20, x13, rmm
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x17, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x15, x14, 1861
c.subw x13, x15
li x8, 2415919062
amomax.d.aqrl x19, x17, (x8)
csrrsi x16, dscratch1, 26
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x20, x19, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x20
fcvt.lu.d x20, f15, rne
csrrs x18, fflags, x0
mulh x18, x19, x18
li x2, 2415919054
c.ldsp x19, 0(sp)
andi x15, x15, 1082
binvi x13, x17, 28
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x17, x15, 35
fsub.s f20, f13, f14, rmm
csrrs x17, fflags, x0
sltu x14, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919065
lbu x17, 9(x9)
c.lui x18, 0x9
c.and x15, x13
fence.i
li x10, 2415919036
fsd f14, 1(x10)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919060
amoor.w.aqrl x14, x19, (x8)
c.andi x15, -8
addi x17, x13, 1356
fdiv.s f20, f16, f18, rtz
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x18, x19, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 27
c.mv x14, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x17, x13
addw x15, x20, x19
froundnx.s f20, f14, rtz
csrrs x15, fflags, x0
fcvt.wu.s x20, f17, dyn
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x12, 2415919036
amoswap.d.rl x16, x13, (x12)
binv x16, x18, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x16
fence.i
fmv.d.x f16, x15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
bext x17, x20, x20
fence.i
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 5(x12)
or x19, x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 25
fle.s x18, f16, f16
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 12(x12)
li x10, 2415919037
lb x17, 4(x10)
fli.s f16, 32768.0
csrrs x18, fflags, x0
fltq.s x15, f14, f18
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
add x16, x16, x18
fmv.d.x f15, x20
csrrs x19, fflags, x0
flt.d x17, f18, f19
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 15(x11)
csrrsi x19, mcause, 22
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f14, f18, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.d x16, f14, dyn
csrrs x19, fflags, x0
c.srai x14, 5
li x8, 2415919060
amoand.d x20, x20, (x8)
li x8, 2415919057
fsd f13, 15(x8)
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -1937820353537249785 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6291150841159618792 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x11)
fnmadd.s f16, f18, f16, f18, rdn
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x13, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x14, -1521
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
slli x14, x19, 54
fminm.d f15, f14, f17
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
li x2, 2415919055
c.swsp x13, 8(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x18
csrrs x13, fflags, x0
fmsub.d f20, f13, f13, f15, dyn
csrrs x16, fflags, x0
c.addiw x18, -6
c.slli x17, 47
sh3add.uw x15, x19, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x14, x14, -1986
li x12, 2415919043
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x13, (x12)
fence irw, irw
cpop x19, x20
bset x18, x17, x16
sext.b x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
bclr x15, x17, x13
addw x17, x17, x20
fcvt.s.lu f16, x20, rup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
fsgnjx.d f19, f16, f19
csrrs x16, fflags, x0
fclass.d x13, f17
csrrs x16, fflags, x0
fadd.d f17, f19, f17, rup
csrrs x17, fflags, x0
fcvt.lu.s x20, f17, rup
csrrs x15, fflags, x0
fmax.s f13, f15, f19
csrrs x20, fflags, x0
add x13, x19, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x14, x17, (x9)
c.mv x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fsgnjx.s f16, f14, f15
csrrs x13, fflags, x0
fsgnjn.d f13, f19, f16
csrrs x18, fflags, x0
sll x15, x19, x18
fcvt.d.wu f13, x13
csrrs x20, fflags, x0
c.li x19, -24
sllw x14, x19, x18
fmaxm.d f20, f13, f13
csrrs x20, fflags, x0
li x11, 2415919034
li x17, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x14, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x18, x17, 57
feq.d x19, f18, f20
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 4(x10)
fence.i
li x9, 2415919049
amoswap.w x13, x17, (x9)
lui x19, 1036288
c.andi x15, 24
lui x20, 94208
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
rem x17, x17, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
sraiw x18, x17, 25
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 14(x10)
csrrs x14, fflags, x0
li x9, 2415919045
ld x17, 2(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
ctzw x15, x16
fle.s x15, f15, f15
csrrs x17, fflags, x0
li x2, 2415919039
c.swsp x17, 12(sp)
fcvt.wu.s x20, f20, rne
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x19, x17, (x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x20, x14, 1632
binv x17, x19, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f20, f14, f13
csrrs x17, fflags, x0
orc.b x13, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x14, x18, x19
c.sub x13, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x19, x17, x13
fmul.s f18, f17, f14, rup
csrrs x15, fflags, x0
feq.s x14, f15, f20
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
minu x13, x17, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
xor x17, x17, x17
slliw x15, x18, 15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x17, x19
c.and x13, x13
li x10, 2415919038
amominu.d.aq x19, x17, (x10)
fmin.s f15, f13, f18
csrrs x18, fflags, x0
li x9, 2415919036
amoswap.d.aq x14, x18, (x9)
fround.s f18, f19, rne
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 0(x12)
sub x20, x15, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919066
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x19, (x8)
li x11, 2415919057
lh x15, 16(x11)
mulhsu x13, x19, x17
fence.i
flt.d x18, f18, f16
csrrs x18, fflags, x0
fsgnjn.s f15, f19, f19
csrrs x15, fflags, x0
c.lui x16, 0xfffec
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x16, x16, x19
c.li x16, -18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919045
lb x16, 7(x11)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f17, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x19, f18, f17
csrrs x17, fflags, x0
sh1add.uw x13, x18, x18
fcvt.s.w f20, x15, rdn
csrrs x18, fflags, x0
sraw x20, x20, x18
fence.i
fli.d f20, inf
csrrs x16, fflags, x0
fence.i
li x10, 2415919033
flw f13, 4(x10)
csrrs x18, fflags, x0
andi x19, x18, 988
li x10, 2415919069
lhu x16, 15(x10)
srl x13, x19, x16
min x20, x20, x16
fence.i
fcvt.s.l f14, x15, dyn
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 35
flt.d x15, f20, f14
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x14, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.b x18, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 47
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, rne
csrrs x15, fflags, x0
li x9, 2415919053
fsd f20, 2(x9)
csrrs x15, fflags, x0
fsgnj.d f18, f13, f13
csrrs x17, fflags, x0
li x8, 2415919066
amoadd.d.aqrl x15, x13, (x8)
fcvt.s.w f15, x19, rup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x19, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.d f13, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919065
lhu x15, 4(x10)
li x11, 2415919034
fsw f13, 14(x11)
csrrs x20, fflags, x0
c.ebreak
fsgnjx.d f20, f16, f14
csrrs x18, fflags, x0
srl x13, x13, x19
zext.h x15, x15
fdiv.d f15, f14, f17, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x13, x15, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x13, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x13, x14, x17
fcvt.w.s x18, f15, rtz
csrrs x19, fflags, x0
divw x15, x19, x18
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 12(x12)
li x2, 2415919058
c.sdsp x13, 8(sp)
andi x13, x16, -723
fli.s f20, 4.0
csrrs x14, fflags, x0
fcvt.lu.d x18, f15, rup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slli.uw x19, x20, 4
li x20, 0 # SDModel boundary_value: integer boundary operand
add x20, x20, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
max x14, x16, x20
fli.s f20, 0.25
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x17, x16, (x11)
fmsub.s f20, f16, f19, f16, dyn
csrrs x19, fflags, x0
sh3add x19, x18, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x19, x14
srl x16, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addw x14, x15
fmul.d f15, f19, f15, dyn
csrrs x16, fflags, x0
sh2add x14, x19, x17
c.andi x15, -10
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 5(x11)
fcvt.lu.s x18, f20, rne
csrrs x14, fflags, x0
fmsub.d f16, f17, f19, f13, rup
csrrs x20, fflags, x0
fli.s f15, 2.5
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x19
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 3(x9)
csrrs x14, fflags, x0
fmaxm.d f18, f17, f13
csrrs x16, fflags, x0
fsqrt.d f17, f20, rup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x16, x19, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x20, x15, x14
c.xor x15, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 19
csrrci x16, mscratch, 4
fmsub.d f18, f19, f20, f20, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f20, f13, f18, dyn
csrrs x19, fflags, x0
sub x17, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x16, x15, x14
fsgnj.s f19, f16, f13
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x19, x15, (x8)
c.xor x14, x15
orc.b x18, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
min x20, x17, x18
fsqrt.s f18, f14, rmm
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x15, (x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 37
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clz x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919056
amomax.d x14, x16, (x10)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 12(x11)
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x17, x20, x19
binv x16, x14, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x18, x19, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x13, -1
fcvt.w.d x20, f19, dyn
csrrs x14, fflags, x0
andi x20, x18, -704
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919036
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x19, (x12)
c.ebreak
fle.s x15, f20, f16
csrrs x14, fflags, x0
andi x19, x18, -833
lui x16, 28672
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remw x15, x14, x13
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 12(x9)
csrrs x16, fflags, x0
li x10, 2415919047
amoor.w x18, x20, (x10)
li x9, 2415919072
li x15, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x14, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh1add x19, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
ctzw x18, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x19, x15, x15
rem x14, x14, x13
fminm.d f16, f16, f13
csrrs x18, fflags, x0
li x12, 2415919041
sd x14, 8(x12)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 12(x12)
li x12, 2415919063
sh x13, 9(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x16, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0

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