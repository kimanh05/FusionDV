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
li x13, 0xf1ea85e2ef287e88
li x14, 0xc150629e77938837
li x15, 0x811015e3566a1c82
li x16, 0x824e53e8706ba654
li x17, 0xd066e4b96fcd7c2e
li x18, 0x7099932cca7d8bae
li x19, 0x3be1b28d11aaca4a
li x20, 0xdc1c18e0ec6c2913
li x8, 0xf362e95d0b521dfe
fmv.d.x f13, x8
li x8, 0x21083b29e5b78579
fmv.d.x f14, x8
li x8, 0x4a36afc1b1a887ea
fmv.d.x f15, x8
li x8, 0xb591e8fc39453d
fmv.d.x f16, x8
li x8, 0x3d29af27ad3b0f42
fmv.d.x f17, x8
li x8, 0x5f2b9db97b0fb4f6
fmv.d.x f18, x8
li x8, 0x73d614607e1fc30d
fmv.d.x f19, x8
li x8, 0x96e69ba62a6e4ca1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe5448d6a5d49d21
sd x10, 0(x9)
li x10, 0xe1f98cecd0ce5c21
sd x10, 8(x9)
li x10, 0xcc4d015d0653ce23
sd x10, 16(x9)
li x10, 0xaeafa3cdb7e0cd84
sd x10, 24(x9)
li x10, 0xdafbcf49d5a5cb02
sd x10, 32(x9)
li x10, 0x3635ee3be9947e60
sd x10, 40(x9)
li x10, 0xa0da0b9cae8a622c
sd x10, 48(x9)
li x10, 0xcb70e27fafa8b6e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
srai x18, x20, 47
fsgnj.d f17, f14, f20
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x13, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x17, 7
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x19, x19, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f16, f17, f19
csrrs x20, fflags, x0
li x11, 2415919041
lbu x17, 1(x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x15, x16, (x10)
fcvt.d.l f19, x18, dyn
csrrs x19, fflags, x0
fltq.d x17, f19, f16
csrrs x18, fflags, x0
fmsub.d f15, f20, f20, f18, rmm
csrrs x20, fflags, x0
li x11, 2415919033
amomin.d.rl x19, x20, (x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x18
fsgnjn.s f19, f14, f19
csrrs x13, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x13, (x12)
li x12, 2415919047
amoand.w.rl x14, x13, (x12)
li x9, 2415919068
fsd f20, 10(x9)
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fmv.w.x f18, x18
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x16, x17
andi x18, x20, -241
fmadd.s f19, f16, f17, f20, rmm
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x20, 197
addw x15, x13, x20
fence.tso
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, dyn
csrrs x13, fflags, x0
li x12, 2415919062
amominu.d.aq x17, x18, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x14
bclri x20, x16, 11
fminm.d f17, f19, f15
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x18
fsgnj.s f20, f20, f18
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x14, x15
li x10, 2415919065
lhu x13, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919060
sh x16, 11(x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f13, f18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
bext x13, x17, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x16
sext.h x19, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x13, x16, x20
fle.d x13, f20, f20
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x19, x13, x17
fmv.x.w x15, f18
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919070
c.ldsp x17, 0(sp)
slt x18, x19, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x15, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x14, rup
csrrs x14, fflags, x0
sltiu x15, x19, -283
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add x20, x18, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sh2add x17, x19, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f16, f13, f17, f13, rdn
csrrs x18, fflags, x0
fcvt.d.wu f18, x15
csrrs x15, fflags, x0
fli.s f15, 256.0
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 10(x10)
binv x14, x15, x13
c.sub x14, x14
li x12, 2415919038
amomax.d.rl x16, x16, (x12)
fsub.d f15, f15, f14, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rtz
csrrs x13, fflags, x0
fli.d f16, 0.5
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x2, 2415919060
c.ldsp x19, 16(sp)
fround.d f13, f13, dyn
csrrs x17, fflags, x0
li x10, 2415919033
amomaxu.d x20, x17, (x10)
li x8, 2415919038
c.sd x14, 8(x8)
li x18, 8130684521887734520
csrrw x15, dscratch1, x18
fcvt.w.d x17, f13, dyn
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -15
li x11, 2415919058
amoor.d.aq x20, x14, (x11)
remw x15, x17, x20
fltq.s x18, f16, f14
csrrs x16, fflags, x0
c.lui x16, 0xffffe
mulhu x17, x13, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x20, x13, (x11)
fnmsub.d f14, f13, f19, f15, rdn
csrrs x19, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 2(x12)
csrrs x16, fflags, x0
binv x20, x17, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x17, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 0(sp)
fmv.x.w x13, f16
csrrs x16, fflags, x0
fclass.s x16, f18
csrrs x19, fflags, x0
fence.i
fli.d f15, 0x1.0p-7
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x16, f17, f19
csrrs x17, fflags, x0
fmax.d f15, f18, f16
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3197038696 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4051129772 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x16, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x18, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x19, x14, (x9)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 11(x8)
csrrs x15, fflags, x0
fmin.s f20, f14, f15
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x13, -881
fminm.s f18, f14, f17
csrrs x18, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x8)
c.add x14, x19
fsgnjx.s f13, f13, f16
csrrs x14, fflags, x0
li x10, 2415919049
amoxor.d x15, x16, (x10)
li x9, 2415919052
li x13, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x13, (x9)
li x10, 2415919060
sh x17, 11(x10)
c.addiw x13, 25
li x11, 2415919048
amoswap.w.aqrl x13, x14, (x11)
fcvt.s.l f13, x13, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 6(x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x18, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, -4
srliw x19, x15, 11
fcvt.w.d x15, f17, dyn
csrrs x14, fflags, x0
fleq.d x16, f19, f15
csrrs x15, fflags, x0
ctz x17, x13
fcvt.wu.s x18, f19, dyn
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 15(x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 8
andi x19, x17, 1593
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 2(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
ctzw x17, x18
cpop x13, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x18, x16
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x19, x16
fcvt.s.w f19, x20, rup
csrrs x18, fflags, x0
add.uw x16, x20, x18
slliw x19, x14, 10
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x16, x18, (x12)
li x11, 2415919065
amomax.w.aq x20, x19, (x11)
fnmsub.s f13, f14, f13, f15, rne
csrrs x13, fflags, x0
flt.s x17, f14, f16
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 14(x12)
csrrs x14, fflags, x0
addi x18, x16, 638
fli.d f16, 0x1.0p-16
csrrs x20, fflags, x0
li x8, 2415919056
amominu.d.rl x16, x20, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x14, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
max x14, x13, x13
c.andi x13, -25
sh1add x14, x14, x13
srlw x15, x15, x16
fsgnj.s f14, f18, f20
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.d x13, f20, dyn
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slt x14, x17, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x20
li x11, 2415919060
amominu.d.rl x19, x15, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x19
fsgnjx.s f19, f15, f14
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x15, 44
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x16, x20
c.add x19, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x18, x19, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x15, x19, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
cpop x15, x19
ori x20, x13, -421
li x8, 2415919060
c.sd x13, 8(x8)
c.li x16, 6
fnmadd.d f16, f15, f15, f14, rdn
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x16, x20
fcvt.l.s x18, f16, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 29
li x9, 2415919044
amomax.w.rl x19, x17, (x9)
c.subw x13, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x18, x16, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
addi x14, x16, -361
fcvt.wu.d x16, f18, dyn
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x20, x20
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x18
c.lui x13, 0xffffe
divuw x18, x15, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x14, x17, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
orc.b x20, x20
fmul.s f20, f18, f19, dyn
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 0(x9)
csrrci x13, dscratch0, 14
sext.h x13, x18
mul x18, x14, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slti x14, x20, -1819
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.d f14, f20, f14, dyn
csrrs x16, fflags, x0
fminm.d f15, f14, f15
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 4(x8)
c.li x13, -15
fcvt.wu.d x16, f13, rup
csrrs x20, fflags, x0
fence.i
li x8, 2415919067
c.sw x14, 12(x8)
slli x18, x20, 6
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x16, x13, x18
sltiu x17, x19, -1165
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x18
mulh x15, x16, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x16, x13
li x8, 2415919047
amoand.w.aqrl x15, x19, (x8)
fmaxm.s f15, f19, f17
csrrs x16, fflags, x0
srl x15, x20, x19
li x8, 2415919049
amomin.d.aq x17, x16, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
mul x15, x13, x18
fence.i
fence w, r
andi x16, x15, 1366
fltq.s x19, f18, f20
csrrs x15, fflags, x0
fence.tso
c.ebreak
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 15(x10)
li x8, 2415919049
sh x13, 1(x8)
feq.s x14, f19, f19
csrrs x15, fflags, x0
ctzw x15, x16
fcvt.lu.s x20, f13, dyn
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
clzw x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f18, f17, f17, f14, dyn
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x16
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x11)
c.lui x15, 0x1b
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x17, (x9)
fence.i
fmaxm.d f19, f17, f14
csrrs x14, fflags, x0
fcvt.l.s x19, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919044
amomin.d.rl x16, x18, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x16, x18, 1132
fence iorw, iorw
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
max x16, x20, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x15, x20, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f18, f14, f16
csrrs x15, fflags, x0
slliw x16, x13, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
cpopw x20, x15
clzw x20, x19
srlw x20, x16, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x15, x20
li x11, 2415919051
lb x18, 11(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x17, 30
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
c.li x15, -31
subw x14, x15, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rtz
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x20, (x9)
sub x14, x20, x19
fmaxm.d f14, f13, f18
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x17, x20
fcvt.d.l f13, x17, rne
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x18, (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
maxu x17, x15, x18
flt.s x14, f15, f15
csrrs x18, fflags, x0
li x9, 2415919032
amoor.d.aq x15, x14, (x9)
xori x13, x13, -675
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x20, x15, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fli.d f16, nan
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x19, -1787
c.addi x16, 29
fsgnjx.d f16, f20, f18
csrrs x19, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
bset x16, x18, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
sraw x20, x18, x19
c.or x14, x15
fcvt.l.s x18, f20, dyn
csrrs x16, fflags, x0
divw x19, x16, x19
li x11, 2415919052
lw x19, 2(x11)
fcvt.l.d x15, f17, rne
csrrs x16, fflags, x0
fleq.d x20, f18, f17
csrrs x16, fflags, x0
c.subw x13, x15
c.addw x15, x15
fmin.d f18, f20, f18
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x18, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f13, f16, f13
csrrs x19, fflags, x0
fltq.d x14, f17, f16
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 21
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f16, f16, f16, rtz
csrrs x17, fflags, x0
fminm.d f15, f17, f18
csrrs x14, fflags, x0
mulhu x13, x20, x18
fmv.x.w x20, f15
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x18, (x11)
fsgnj.s f20, f13, f16
csrrs x15, fflags, x0
sh1add x19, x13, x13
cpop x17, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x14, x18, x15
li x8, 2415919053
amoand.d.aqrl x14, x15, (x8)
li x11, 2415919045
c.sw x13, 8(x11)
fsqrt.s f14, f13, rdn
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x17, -1274
slliw x13, x18, 12
andi x20, x16, 520
lui x14, 995328
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x15, x14, 23
li x12, 2415919058
sb x17, 2(x12)
fence.i
c.xor x14, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x19, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919037
sw x20, 5(x10)
fnmsub.s f20, f17, f18, f15, dyn
csrrs x14, fflags, x0
li x12, 2415919063
amoadd.d.aqrl x18, x18, (x12)
c.or x13, x15
li x15, -8779503255469437087
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x18, instret, x15
bclr x16, x13, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x19, x16
fcvt.wu.d x20, f14, rup
csrrs x17, fflags, x0
fdiv.s f17, f18, f13, dyn
csrrs x19, fflags, x0
bexti x14, x17, 30
c.addiw x19, -11
fleq.d x20, f17, f17
csrrs x15, fflags, x0
fence.i
bexti x15, x14, 38
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x18
c.or x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -5502171761856520233 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x16, x15
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x14, x19, -968
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x18, x19, x14
c.and x14, x14
cpop x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addi x19, x17, 129
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x18, x14, x18
fle.d x18, f19, f17
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x16, 34
c.li x15, -3
c.slli x14, 57
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919071
c.lw x13, 12(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f14, f20, f15
csrrs x20, fflags, x0
li x10, 2415919062
lw x18, 8(x10)
fnmadd.s f13, f17, f18, f18, rup
csrrs x20, fflags, x0
fli.s f14, 32768.0
csrrs x20, fflags, x0
mulw x15, x20, x17
csrrci x20, dscratch0, 31
srl x15, x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f19, f17, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
max x20, x19, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x20, x19, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
andi x14, x19, 1411
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f18, f19, f19
csrrs x14, fflags, x0
slliw x17, x17, 21
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x18
remuw x18, x19, x18
li x9, 2415919033
flw f14, 14(x9)
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x19, x20, x13
fsgnjx.s f15, f17, f16
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, rne
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x20, x13, 14
c.srli x14, 15
fdiv.s f14, f15, f15, rup
csrrs x14, fflags, x0
li x12, 2415919059
c.sw x13, 8(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 12(x11)
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919037
amominu.w.rl x20, x15, (x11)
addiw x15, x14, 448
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x16, x19, x16
fsgnjx.s f13, f19, f14
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.b x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 30
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 7(x10)
fsgnjn.d f18, f16, f19
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x18
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divu x13, x17, x15
c.and x14, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x19, (x11)
divuw x17, x13, x17
fence.i
fcvt.s.lu f17, x18, rup
csrrs x19, fflags, x0
add.uw x14, x14, x20
fminm.d f18, f15, f18
csrrs x15, fflags, x0
c.addw x15, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
bclr x16, x16, x14
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 6(x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x16, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f13, f15, f17, f13, dyn
csrrs x18, fflags, x0
fleq.s x13, f14, f13
csrrs x13, fflags, x0
fence.i
addiw x13, x14, 1837
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 278123394 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 99294842 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919059
amomin.d.aqrl x17, x19, (x8)
li x8, 2415919035
amoadd.w.aqrl x14, x19, (x8)
fli.s f15, 16.0
csrrs x16, fflags, x0
binvi x16, x20, 52
divu x18, x18, x16
fcvt.w.d x17, f14, rtz
csrrs x18, fflags, x0
mulh x16, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 2
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 53
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x17, x17, x18
srai x14, x18, 11
li x8, 2415919045
c.sd x13, 8(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 20
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x16, 1361
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x17, x14, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 6(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7502088007026770236 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8726231625057095977 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f14, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919061
amoadd.w.aq x16, x14, (x11)
bset x17, x18, x20
li x10, 2415919038
amoxor.d.rl x15, x20, (x10)
li x2, 2415919060
c.sdsp x15, 16(sp)
fleq.s x16, f20, f13
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x17, x16
fsgnjn.d f17, f20, f17
csrrs x19, fflags, x0
fence.i
sext.b x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rmm
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slt x15, x16, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x15, x20, x16
fadd.d f13, f14, f14, rup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x20, x14
fltq.d x16, f18, f13
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x19, x16
li x9, 2415919039
c.ld x14, 8(x9)
sh2add.uw x17, x13, x18
fmax.d f19, f13, f15
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 8(x10)
bset x15, x14, x20
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919068
amoand.d.rl x16, x16, (x9)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence io, ior
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, dyn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
and x20, x13, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x19, x18, 2003
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x19
c.lui x20, 0xffffe
fmax.s f18, f13, f13
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, dyn
csrrs x17, fflags, x0
li x20, -4147336956979745047
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrc x18, time, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 3
fcvt.l.d x14, f16, dyn
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
xor x14, x19, x18
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919048
lb x14, 8(x8)
fcvt.d.l f15, x15, dyn
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x13
xor x19, x14, x19
fcvt.wu.d x20, f20, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
bclr x20, x17, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x19, x15, (x8)
fnmadd.d f16, f14, f17, f17, rne
csrrs x20, fflags, x0
c.addw x14, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 27
slt x15, x17, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x20, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
sh3add x14, x13, x13
fence ior, w
fence io, ior
li x8, 2415919041
li x17, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x15, (x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x15, x16, x13
fmadd.s f16, f15, f16, f14, rtz
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x20, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f15, f19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919057
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x14, (x11)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x10)
fnmsub.d f17, f16, f20, f18, rup
csrrs x17, fflags, x0
fmax.s f18, f13, f17
csrrs x18, fflags, x0
slti x15, x20, -1806
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x18, x16, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x17, x15, (x9)
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x18
slli x14, x19, 49
fcvtmod.w.d x17, f15, rtz
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x19, (x9)
c.mv x16, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
sll x18, x16, x13
fence.i
fcvt.lu.d x15, f16, rne
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x16
lui x15, 245760
remw x17, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x16
orc.b x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x15, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
cpopw x16, x14
fleq.s x14, f14, f18
csrrs x15, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 10(x8)
csrrs x17, fflags, x0
fmadd.d f15, f13, f14, f14, rup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x17
fleq.s x18, f16, f15
csrrs x20, fflags, x0
li x9, 2415919062
lw x17, 5(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, dyn
csrrs x19, fflags, x0
ctzw x17, x13
c.addiw x15, -5
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x8)
fli.s f13, 1.75
csrrs x19, fflags, x0
sll x16, x14, x20
fmsub.s f18, f15, f13, f18, rtz
csrrs x16, fflags, x0
fsgnjx.d f19, f18, f13
csrrs x18, fflags, x0
fle.d x19, f15, f18
csrrs x20, fflags, x0
bclr x14, x14, x19
lui x20, 163840
li x17, 0 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 4
addi x20, x17, -202
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x19, x18, x17
bseti x13, x19, 21
c.lui x18, 0xfffe2
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
c.andi x13, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rmm
csrrs x19, fflags, x0
sext.h x18, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x19, x15, x18
fround.s f16, f16, rmm
csrrs x17, fflags, x0
li x8, 2415919033
amomax.d.aqrl x15, x17, (x8)
fli.d f20, 0.375
csrrs x14, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x16, x13
minu x20, x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x19, x17, 63
li x12, 2415919051
amoadd.w.rl x17, x16, (x12)
fminm.d f13, f13, f14
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x20, 820
fadd.d f19, f20, f20, rne
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sll x19, x16, x13
feq.s x19, f18, f13
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, rtz
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 1(x10)
csrrs x15, fflags, x0
li x11, 2415919055
sb x13, 0(x11)
fmax.s f16, f17, f16
csrrs x17, fflags, x0
fcvt.l.d x20, f13, rtz
csrrs x20, fflags, x0
fmaxm.s f20, f16, f20
csrrs x18, fflags, x0
maxu x15, x15, x17
feq.d x20, f16, f17
csrrs x20, fflags, x0
slliw x17, x15, 19
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 9(x11)
csrrs x18, fflags, x0
mulhsu x18, x19, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x16
slli x16, x18, 54
binv x16, x16, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
or x16, x20, x17
fnmsub.d f16, f14, f14, f16, dyn
csrrs x17, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f18, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x19, x20, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
min x14, x18, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.slli x15, 10
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f17, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x11, 2415919038
li x13, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x17, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x13, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x13, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rne
csrrs x17, fflags, x0
flt.s x18, f14, f15
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x17, x13, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x18, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919067
fsw f20, 10(x12)
csrrs x17, fflags, x0
li x12, 2415919069
amoswap.w.aq x20, x15, (x12)
minu x17, x18, x20
sltu x13, x16, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x15, (x11)
sh2add.uw x13, x19, x18
c.addw x13, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 63
sltu x13, x19, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x17, 1732
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x10)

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