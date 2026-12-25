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
li x13, 0x1b06790889288a7
li x14, 0x3809202e6b188187
li x15, 0x9ffc89784de05a6c
li x16, 0x68d92ccc8a0160
li x17, 0x123f25b91ea09866
li x18, 0x50218653269c65a6
li x19, 0x1fb857672b61c88e
li x20, 0x95b3643e301aa7d6
li x8, 0x9ddaa1c8fb671efd
fmv.d.x f13, x8
li x8, 0xe212537a5f7f1591
fmv.d.x f14, x8
li x8, 0x34d1f6db7bb1a4bd
fmv.d.x f15, x8
li x8, 0xae89f69a79f534b6
fmv.d.x f16, x8
li x8, 0x708d29fafea7d03d
fmv.d.x f17, x8
li x8, 0xa3ab71ed4b593d22
fmv.d.x f18, x8
li x8, 0xd8fb9cbc0c945276
fmv.d.x f19, x8
li x8, 0x46ca8f56a89fa534
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3f28787c6ec92eb7
sd x10, 0(x9)
li x10, 0xa0547385d9c354b6
sd x10, 8(x9)
li x10, 0xb1c389aed872a886
sd x10, 16(x9)
li x10, 0xe89e504d0355ec0
sd x10, 24(x9)
li x10, 0x76778212afdd82e3
sd x10, 32(x9)
li x10, 0x7856020fd42abd2e
sd x10, 40(x9)
li x10, 0xa6ee281d18e6cc5e
sd x10, 48(x9)
li x10, 0x6f195bef79ab3abd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x19, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x17, 32
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x18, x16, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -6508803402755720131 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -2588023152526684042 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fcvt.d.s f15, f18
csrrs x14, fflags, x0
li x2, 2415919072
c.ldsp x13, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
srai x13, x18, 6
srai x15, x17, 6
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x15, x20, (x10)
bset x16, x15, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x17, x13
sh1add x20, x20, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x20, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, rup
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
andi x13, x14, 1731
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x17, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x15, f19, f16
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 13(x11)
bclr x19, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x19, x15
li x11, 2415919065
amominu.d x18, x15, (x11)
srlw x20, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x17, -28
li x2, 2415919053
c.swsp x16, 12(sp)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
fclass.s x14, f20
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, dyn
csrrs x14, fflags, x0
fround.s f17, f13, rne
csrrs x16, fflags, x0
li x11, 2415919041
amoswap.d x15, x15, (x11)
clzw x18, x18
mulhu x17, x15, x14
fence.i
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x17, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srai x19, x16, 29
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x18, -1511
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, dyn
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 5(x12)
fadd.d f17, f17, f16, dyn
csrrs x15, fflags, x0
li x9, 2415919068
amomaxu.w.rl x13, x17, (x9)
li x9, 2415919064
c.lw x13, 16(x9)
li x12, 2415919058
amomax.d.aq x15, x13, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x15, x16, (x8)
fcvt.s.l f16, x15, dyn
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x14, x19, x14
mulw x18, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x16, f13, f15
csrrs x13, fflags, x0
c.or x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
srliw x16, x16, 24
fdiv.s f20, f19, f14, dyn
csrrs x13, fflags, x0
fence.i
fleq.d x15, f18, f16
csrrs x16, fflags, x0
sh3add x14, x18, x18
fence.i
li x11, 2415919067
amoand.d.aq x15, x20, (x11)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 10(x9)
csrrs x16, fflags, x0
fence.i
li x8, 2415919037
sb x14, 6(x8)
fnmsub.d f19, f19, f17, f20, rtz
csrrs x19, fflags, x0
csrrci x14, fcsr, 11
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x20, x20, (x8)
fsqrt.s f13, f18, rmm
csrrs x17, fflags, x0
fmaxm.d f20, f19, f15
csrrs x15, fflags, x0
li x10, 2415919046
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x18, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srliw x18, x19, 4
li x8, 2415919057
lw x14, 2(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addiw x17, 13
fsgnjn.s f14, f17, f19
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.d x18, f14
csrrs x17, fflags, x0
fmsub.d f16, f13, f17, f17, rdn
csrrs x17, fflags, x0
fmin.d f17, f13, f14
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x15, x13, (x11)
subw x13, x15, x13
maxu x13, x18, x17
li x11, 2415919049
amomaxu.w.aqrl x19, x20, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x13, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rdn
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x14, x16
li x12, 2415919051
lb x16, 10(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x17, x16, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x17, x15, x18
li x12, 2415919049
c.sw x13, 12(x12)
sltu x18, x18, x16
li x10, 2415919069
amomaxu.d.rl x15, x14, (x10)
bclr x19, x18, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x17, x17, x18
fmaxm.d f14, f17, f13
csrrs x13, fflags, x0
sh2add x20, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x16, x16
li x11, 2415919042
lbu x13, 12(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x15, (x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x16, x18, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x19, (x10)
fltq.d x14, f19, f20
csrrs x16, fflags, x0
fsgnjn.d f15, f20, f13
csrrs x20, fflags, x0
bclr x16, x15, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x15, x13
rem x16, x15, x19
subw x16, x17, x20
sltu x16, x13, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x13, x15, (x9)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 7(x8)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x9)
and x16, x19, x19
mulw x19, x18, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x18, (x8)
fence.i
li x9, 2415919032
li x19, -1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x13, (x9)
mulh x18, x13, x13
xori x18, x20, 1534
li x10, 2415919038
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x15, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919052
c.lwsp x19, 8(sp)
fcvt.d.lu f15, x14, dyn
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
minu x19, x20, x16
fli.d f13, 8.0
csrrs x13, fflags, x0
csrrsi x16, mtval2, 16
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 1(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x16, x13, 1155
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x15, 658
subw x19, x19, x20
c.srli x14, 5
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x16, x20, (x12)
fsub.d f18, f13, f14, rne
csrrs x15, fflags, x0
fmin.s f13, f19, f15
csrrs x18, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 1(x11)
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 0(x11)
li x9, 2415919062
amomaxu.w.aq x17, x14, (x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x19, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x20, x19
fsgnj.s f17, f20, f19
csrrs x20, fflags, x0
fence.tso
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x17, fflags, x0
li x12, 2415919041
lh x18, 11(x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x17, x17, (x9)
sltu x19, x17, x18
fadd.s f14, f20, f19, dyn
csrrs x20, fflags, x0
mulh x19, x17, x20
li x11, 2415919038
c.sw x14, 4(x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x17
li x11, 2415919059
lh x13, 8(x11)
feq.d x20, f15, f20
csrrs x15, fflags, x0
li x10, 2415919049
ld x13, 8(x10)
c.lui x16, 0x1f
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x14, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919034
amoxor.d x20, x17, (x11)
c.srli x15, 3
fence.i
sext.h x20, x20
fround.d f15, f13, rne
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fcvt.l.d x14, f17, rmm
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x17, 22
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x17
fmul.d f14, f18, f13, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 31
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f14, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
max x13, x19, x18
fcvt.wu.s x18, f17, dyn
csrrs x15, fflags, x0
c.mv x18, x15
fcvt.l.s x17, f17, rmm
csrrs x16, fflags, x0
cpop x20, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x16, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x15, x14, (x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x14, x13
li x12, 2415919068
amomaxu.d x18, x13, (x12)
slt x13, x16, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x14, x18, -1365
ori x18, x17, 911
fmaxm.d f20, f19, f14
csrrs x15, fflags, x0
sh1add x20, x13, x20
li x12, 2415919047
amoxor.d.aqrl x15, x19, (x12)
orc.b x17, x14
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 6(x9)
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
add.uw x16, x16, x17
c.addi x19, -12
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 16(x12)
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x15, x14, (x8)
clzw x18, x15
c.mv x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, dyn
csrrs x16, fflags, x0
fcvt.lu.s x13, f19, rup
csrrs x16, fflags, x0
fcvt.l.s x15, f13, rdn
csrrs x13, fflags, x0
feq.s x17, f20, f20
csrrs x18, fflags, x0
sraiw x16, x20, 27
fcvtmod.w.d x17, f15, rtz
csrrs x19, fflags, x0
mulh x14, x13, x15
c.and x13, x13
c.lui x15, 0xffff9
fmv.w.x f13, x18
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
or x18, x17, x20
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 13(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x15, f17
csrrs x20, fflags, x0
fcvt.wu.d x15, f19, dyn
csrrs x16, fflags, x0
fmaxm.d f15, f19, f20
csrrs x20, fflags, x0
fence.i
fmax.s f16, f17, f20
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x14, x15, (x10)
sh2add.uw x17, x14, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919066
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x18, (x11)
fence.i
fsgnjx.d f15, f16, f17
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x10)
c.or x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f17, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x13, instret, 6
ctzw x14, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, rtz
csrrs x15, fflags, x0
fmax.d f19, f13, f13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x13, x19, -1091
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x14, x16, x14
fsub.d f15, f14, f14, rdn
csrrs x17, fflags, x0
sll x20, x15, x14
li x12, 2415919070
amominu.w.aq x18, x16, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x18
fdiv.d f17, f20, f20, rmm
csrrs x15, fflags, x0
fnmsub.s f18, f15, f20, f19, rup
csrrs x15, fflags, x0
divuw x13, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmin.s f18, f17, f17
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 38
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x13, x20, 39
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x20, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x18, x20
slli.uw x17, x17, 5
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x15
fmin.s f20, f19, f20
csrrs x14, fflags, x0
c.li x15, 2
fltq.s x19, f19, f16
csrrs x13, fflags, x0
fsub.d f18, f13, f18, rmm
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x17, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 0(x9)
csrrs x17, fflags, x0
bext x14, x20, x15
flt.d x20, f13, f15
csrrs x14, fflags, x0
fcvt.wu.s x13, f15, rtz
csrrs x13, fflags, x0
mulhsu x17, x19, x17
bclri x14, x19, 28
divu x14, x16, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x20, x16
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 7(x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
binv x15, x18, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x10)
slt x17, x17, x13
fence.tso
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x13
sext.b x15, x13
subw x15, x16, x18
max x17, x18, x13
fsgnjx.d f20, f20, f17
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slti x14, x17, -1602
remu x17, x20, x18
fence.tso
srai x15, x15, 56
add.uw x14, x20, x20
fltq.s x20, f17, f14
csrrs x13, fflags, x0
bset x18, x18, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x15, x15, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 7
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 8(x11)
li x10, 2415919039
amoswap.w x16, x20, (x10)
li x12, 2415919063
amoand.w.rl x18, x16, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fsub.d f17, f17, f14, rmm
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x18, x14
addw x14, x19, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x17, x18
fmadd.s f16, f16, f17, f18, dyn
csrrs x16, fflags, x0
li x11, 2415919034
sh x16, 0(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x9, 2415919058
ld x19, 2(x9)
fmaxm.d f15, f13, f14
csrrs x20, fflags, x0
divu x13, x20, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
subw x13, x18, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x20, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x20, x16, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x18, x19
li x12, 2415919062
c.lw x15, 4(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 61
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x15, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x18, -380
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x12, 2415919046
amomin.d.aq x15, x15, (x12)
li x11, 2415919068
c.sw x14, 16(x11)
sh2add.uw x15, x15, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x20
csrrs x18, fflags, x0
fsgnjx.s f17, f18, f18
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x19
fence.tso
max x15, x16, x15
fence.i
fadd.s f20, f13, f20, rup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x15, (x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x20, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
andi x18, x19, 1440
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f16, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x13, x13
fround.s f13, f16, rup
csrrs x17, fflags, x0
li x12, 2415919054
amoor.d.aqrl x18, x16, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x16, (x11)
fcvt.d.lu f16, x14, dyn
csrrs x19, fflags, x0
fcvt.d.s f15, f13
csrrs x20, fflags, x0
fmaxm.s f20, f13, f16
csrrs x19, fflags, x0
c.mv x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.s x19, f13, f16
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x16, x17
fli.s f14, 0.5
csrrs x20, fflags, x0
remu x16, x18, x16
li x9, 2415919036
amomax.d.aqrl x17, x16, (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 30
xori x18, x16, -955
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, dyn
csrrs x19, fflags, x0
li x2, 2415919064
c.sdsp x13, 0(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x13, x15, x18
li x10, 2415919048
c.ld x15, 8(x10)
fmax.s f13, f13, f13
csrrs x19, fflags, x0
fcvt.d.s f16, f13
csrrs x20, fflags, x0
bclr x17, x17, x16
lui x13, 569344
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
fcvt.l.s x19, f16, rne
csrrs x18, fflags, x0
c.li x16, 6
sext.b x15, x19
srl x17, x19, x19
sh1add x18, x19, x20
cpopw x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.d f16, f17, rup
csrrs x14, fflags, x0
c.mv x16, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, dyn
csrrs x19, fflags, x0
li x2, 2415919063
c.sdsp x13, 8(sp)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 4(x9)
li x2, 2415919040
c.swsp x13, 12(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x17, x14
fleq.d x15, f13, f14
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x13, 17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f16, f19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
fli.d f16, 65536.0
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x20, dpc, 25
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 2(x12)
fnmadd.d f16, f20, f20, f20, dyn
csrrs x13, fflags, x0
c.nop
fmaxm.s f19, f14, f17
csrrs x20, fflags, x0
li x10, 2415919066
amoswap.d x19, x20, (x10)
fmv.x.d x19, f20
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rmm
csrrs x16, fflags, x0
fcvt.w.d x13, f15, rtz
csrrs x17, fflags, x0
andi x19, x18, 1744
fsub.s f15, f13, f13, dyn
csrrs x13, fflags, x0
li x2, 2415919061
c.swsp x14, 4(sp)
c.nop
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 16(x11)
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, -30
li x2, 2415919044
c.ldsp x16, 8(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x14, dyn
csrrs x13, fflags, x0
fadd.s f13, f16, f15, dyn
csrrs x18, fflags, x0
fsgnjn.d f18, f14, f14
csrrs x19, fflags, x0
li x10, 2415919069
amomin.w.aqrl x19, x18, (x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x13, x17, 55
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 1
bext x16, x19, x17
sllw x19, x14, x19
li x10, 2415919065
amoswap.w.rl x20, x20, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x19, x19, 1
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x18, x19, 59
li x15, 1 # SDModel boundary_value: integer boundary operand
max x15, x15, x15
fcvt.d.wu f19, x19
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x18, x19
fcvt.s.l f18, x18, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x15, x15, x19
binvi x19, x18, 47
fleq.s x15, f18, f17
csrrs x20, fflags, x0
fsgnj.d f13, f16, f19
csrrs x19, fflags, x0
fsgnjn.s f16, f14, f17
csrrs x20, fflags, x0
li x10, 2415919042
sh x20, 12(x10)
sh3add.uw x14, x15, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x18
csrrs x16, fflags, x0
fcvtmod.w.d x18, f18, rtz
csrrs x20, fflags, x0
csrrsi x16, mtval, 19
li x2, 2415919054
c.sdsp x17, 8(sp)
sltu x16, x20, x19
bexti x20, x20, 9
fcvt.lu.s x15, f16, rmm
csrrs x20, fflags, x0
fltq.s x18, f15, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.s x16, f15, rne
csrrs x19, fflags, x0
maxu x14, x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
min x19, x14, x17
sraw x15, x13, x19
fcvt.w.d x18, f15, rdn
csrrs x19, fflags, x0
fmax.s f16, f16, f16
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x16, f19, f19
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
fsgnjx.d f16, f19, f13
csrrs x16, fflags, x0
li x10, 2415919045
amoadd.d.aq x15, x17, (x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x18, x13
fcvt.s.w f15, x14, dyn
csrrs x20, fflags, x0
mulh x13, x16, x15
fminm.s f20, f19, f20
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bclr x20, x19, x17
fence.i
fsgnj.s f14, f16, f16
csrrs x18, fflags, x0
fli.d f14, 16.0
csrrs x18, fflags, x0
andi x20, x19, 1374
li x9, 2415919070
fld f15, 15(x9)
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x16, x19, -1419
li x2, 2415919056
c.sdsp x19, 0(sp)
fli.s f14, 65536.0
csrrs x19, fflags, x0
li x12, 2415919047
amoadd.d.aqrl x14, x18, (x12)
addw x16, x16, x19
fcvt.wu.d x17, f14, rup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
addiw x16, x17, -351
li x8, 2415919033
amomaxu.w.aq x17, x18, (x8)
sh2add.uw x16, x16, x13
fence ior, iorw
li x11, 2415919033
c.lw x15, 8(x11)
fcvt.w.d x20, f18, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f16, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x11)
sllw x20, x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919068
c.sw x14, 12(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.d x17, f18, rtz
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x17, x16
mulw x17, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f14, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x15, x13, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f20, f13, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh3add.uw x13, x18, x17
add.uw x18, x17, x16
subw x14, x20, x13
bext x20, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.l f16, x16, dyn
csrrs x17, fflags, x0
fsgnjx.s f13, f20, f13
csrrs x16, fflags, x0
li x2, 2415919051
c.swsp x19, 8(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x20, x17, -157
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sra x13, x19, x17
li x10, 2415919070
c.ld x15, 8(x10)
fltq.d x14, f13, f20
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bext x17, x15, x17
ctz x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh3add.uw x13, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f14, f16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.s f19, f14
csrrs x17, fflags, x0
fcvtmod.w.d x20, f17, rtz
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f14, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sext.h x14, x20
li x11, 2415919042
amomax.w x17, x19, (x11)
c.add x17, x14
li x10, 2415919056
c.sd x14, 8(x10)
remuw x17, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f18, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f15, f18, f15
csrrs x13, fflags, x0
c.li x16, 5
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, 11
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x8)
li x11, 2415919044
amomaxu.d.aqrl x13, x13, (x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x16, x20, x14
andi x15, x14, -1603
li x10, 2415919060
lhu x13, 4(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x19
remuw x20, x13, x16
fround.s f18, f20, rtz
csrrs x20, fflags, x0
li x9, 2415919063
lwu x15, 0(x9)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x13
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919072
amoand.w.aq x17, x20, (x10)
fli.s f20, 1.0
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x16
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x17, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x15, x20
sraiw x14, x18, 15
addw x19, x20, x18
fsub.s f19, f16, f15, rup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x18, x18, 321
fltq.s x14, f16, f14
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
andi x19, x15, -609
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f15, f18, f13
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x14, x13
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
srl x13, x13, x16
fence.i
li x8, 2415919046
lb x17, 12(x8)
fmin.s f18, f18, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh2add.uw x18, x14, x13
li x11, 2415919070
lhu x17, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f16, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f18, f18, f16
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -935994888013168292 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2047060238895398008 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x19, x14, x20
addw x19, x16, x18
fcvt.d.wu f14, x20
csrrs x17, fflags, x0
fmsub.s f14, f20, f13, f18, rmm
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x13, x17
fminm.d f17, f18, f13
csrrs x19, fflags, x0
flt.s x18, f16, f18
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x11, 2415919042
c.lw x15, 16(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x16, x19, (x9)
clzw x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x13, x14
fclass.d x13, f20
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x18, x14
fcvtmod.w.d x14, f19, rtz
csrrs x16, fflags, x0
flt.d x17, f16, f18
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x13, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f20, f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x13, x17, x19
sltu x20, x19, x16
fdiv.d f20, f20, f18, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2725740225 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1634770682 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x8, 2415919059
lbu x15, 7(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x17, x16
fsub.s f17, f16, f19, rne
csrrs x15, fflags, x0
fcvt.lu.d x17, f14, dyn
csrrs x14, fflags, x0
sll x17, x20, x13
li x2, 2415919033
c.ldsp x13, 0(sp)
fle.d x14, f19, f20
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
mulw x17, x17, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x15, 14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x18, x17, x15
sll x17, x13, x13
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 4(x11)
fli.d f14, 4.0
csrrs x19, fflags, x0
csrrwi x14, dpc, 6
li x17, 1 # SDModel boundary_value: integer boundary operand
srai x17, x17, 24
li x10, 2415919042
sw x15, 10(x10)
c.srai x14, 47
li x9, 2415919053
amoswap.w.aq x19, x16, (x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x17
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x14
li x8, 2415919066
amomin.w.rl x17, x16, (x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x18, x16, 30
slli x19, x18, 43
fsgnj.d f16, f16, f19
csrrs x14, fflags, x0
fli.s f17, 0.75
csrrs x13, fflags, x0
fmin.s f19, f14, f18
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 8(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 1173
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 7(x12)
or x20, x16, x20
csrrwi x16, dscratch0, 5
fli.s f20, 0.4375
csrrs x14, fflags, x0
li x12, 2415919059
amoadd.w x15, x15, (x12)
fmaxm.d f13, f17, f18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x15, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x16, x20, (x12)
fmsub.s f16, f19, f15, f17, rne
csrrs x16, fflags, x0
clz x13, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, rup
csrrs x17, fflags, x0
fdiv.d f19, f18, f17, rmm
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x17, x16
li x9, 2415919062
amoand.d.aqrl x19, x20, (x9)
sra x18, x15, x13
fmaxm.d f18, f19, f13
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x18, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x19, x14, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x13, x18, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 6
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x14, (x10)
fli.d f20, 256.0
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x16, x15, (x11)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x12)
fmin.d f17, f14, f14
csrrs x16, fflags, x0
c.li x17, 17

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