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
li x13, 0x136e88b9a002d4ca
li x14, 0x8919135fcc2f9ffd
li x15, 0xb663052cef549c3d
li x16, 0xea159f6d2d7c1b1b
li x17, 0x100741204bb6d8eb
li x18, 0xb211d2edbaccb503
li x19, 0x8c4fe9d40fa3d526
li x20, 0xf356c19ce58b5e39
li x8, 0xa87575ed3a017fda
fmv.d.x f13, x8
li x8, 0xe21c79fb2407d408
fmv.d.x f14, x8
li x8, 0x4344b316eac58857
fmv.d.x f15, x8
li x8, 0xac102af12cfade0b
fmv.d.x f16, x8
li x8, 0x1c0902cf57a971
fmv.d.x f17, x8
li x8, 0x340759d688ad1741
fmv.d.x f18, x8
li x8, 0x4d5cb4895ac97d44
fmv.d.x f19, x8
li x8, 0xd0f004c0c4f66097
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdbf137845e126342
sd x10, 0(x9)
li x10, 0xaeec6f25cbdc3909
sd x10, 8(x9)
li x10, 0x5e5740c6356237ed
sd x10, 16(x9)
li x10, 0x101f78190b6e9048
sd x10, 24(x9)
li x10, 0xf21cc0b96c3f137
sd x10, 32(x9)
li x10, 0x7ebb9a602523dda
sd x10, 40(x9)
li x10, 0x725c78b19c1f6ac8
sd x10, 48(x9)
li x10, 0x572b166ab666b855
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.tso
li x12, 2415919065
amoand.d x20, x16, (x12)
addi x13, x20, 519
sh1add x20, x13, x18
mulw x14, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919072
sd x19, 13(x10)
li x9, 2415919033
c.sw x14, 0(x9)
fence.i
fround.s f13, f16, rup
csrrs x19, fflags, x0
fminm.d f16, f17, f19
csrrs x16, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 12(x9)
fltq.s x20, f20, f13
csrrs x13, fflags, x0
c.lui x18, 0xfffea
mulh x15, x17, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x14, x16, x14
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 13(x8)
clzw x17, x18
fltq.d x14, f20, f17
csrrs x18, fflags, x0
li x12, 2415919048
amoor.w.aqrl x17, x16, (x12)
fence.i
sraw x19, x16, x15
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x15
fltq.d x15, f14, f18
csrrs x20, fflags, x0
fmsub.s f16, f19, f16, f13, rmm
csrrs x13, fflags, x0
fadd.d f16, f14, f13, dyn
csrrs x20, fflags, x0
bseti x20, x18, 60
li x11, 2415919039
sd x15, 2(x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, dyn
csrrs x18, fflags, x0
fmsub.d f16, f14, f17, f16, dyn
csrrs x18, fflags, x0
and x13, x20, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x19, rne
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x20, x18
ctzw x18, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x16, x16
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 10(x11)
li x12, 2415919058
sd x16, 4(x12)
li x14, 1091152460
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, dcsr, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.s f14, f15, f19, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f20, f14, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f13, f20, f14
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x17, x17, x15
c.sub x14, x15
bset x17, x15, x20
ctz x19, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x15, 1056
c.lui x16, 0xffff4
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x17, x14
c.and x13, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8267509399889996323 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 7842825209301517915 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
srliw x20, x13, 23
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x19, x15, x19
sltu x19, x14, x17
clz x16, x19
mul x20, x17, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 28
c.add x15, x16
li x8, 2415919064
ld x16, 14(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
subw x18, x15, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x13, x16, (x9)
fcvt.wu.s x20, f17, rmm
csrrs x13, fflags, x0
slli.uw x16, x15, 0
li x11, 2415919067
amomax.d.aq x18, x16, (x11)
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x14, x20
fsub.s f15, f19, f14, rmm
csrrs x17, fflags, x0
c.xor x13, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvtmod.w.d x14, f14, rtz
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f15, f15, rne
csrrs x16, fflags, x0
div x16, x16, x20
clzw x16, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x14, x20, (x8)
fmsub.s f19, f13, f13, f17, dyn
csrrs x14, fflags, x0
fsgnjn.d f17, f18, f19
csrrs x17, fflags, x0
fmsub.d f16, f13, f16, f15, dyn
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x17, x20, x18
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x16, x15, x13
add x18, x15, x17
srliw x14, x13, 17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x16, 44
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x15
ctz x20, x19
fsqrt.s f18, f19, rtz
csrrs x15, fflags, x0
fmax.d f16, f14, f19
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 5(x10)
sltiu x19, x13, 139
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f19, f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x15, x15, 26
remu x18, x18, x17
sllw x20, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slli.uw x18, x18, 24
lui x20, 319488
feq.s x19, f16, f16
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x16, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x16, fflags, x0
li x11, 2415919052
amomaxu.w.aq x16, x19, (x11)
li x13, 4346426094473993629
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrw x19, mtval, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -26
srlw x19, x14, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
sra x13, x18, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f19, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, rdn
csrrs x19, fflags, x0
bseti x14, x18, 39
fsgnjx.s f17, f17, f19
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bext x15, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f20, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sraw x17, x18, x19
rem x16, x15, x17
fle.s x14, f14, f14
csrrs x16, fflags, x0
fli.d f19, 0x1.0p-7
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x18, x19
fmsub.s f13, f18, f20, f15, rup
csrrs x18, fflags, x0
fle.s x16, f14, f15
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x17, x17
fmadd.d f20, f19, f15, f20, rtz
csrrs x20, fflags, x0
addiw x16, x19, -2016
li x9, 2415919045
c.ld x15, 0(x9)
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x15, x17
addw x20, x14, x18
fcvt.wu.s x15, f13, rtz
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x15, x13, 30
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 34
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919036
amomax.d.aqrl x14, x17, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 7(x12)
csrrs x13, fflags, x0
fcvt.s.d f19, f17, rne
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x14, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x17, x15, (x9)
fli.d f17, 2.5
csrrs x19, fflags, x0
flt.s x18, f17, f20
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x17, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x17
sra x19, x14, x20
add.uw x13, x20, x14
bexti x18, x14, 41
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x15, (x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x16, x19, x20
fcvt.d.wu f19, x17
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x19, x15, x13
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 11(x12)
fcvt.l.d x14, f13, rdn
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x17
mul x15, x14, x17
fcvt.s.lu f16, x18, rne
csrrs x19, fflags, x0
cpopw x18, x18
li x9, 2415919072
amoadd.d.aqrl x20, x19, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x15, x19, 22
fence.i
c.addiw x17, -27
slliw x19, x18, 15
clzw x20, x20
fence.tso
li x12, 2415919037
amomaxu.w.aq x15, x17, (x12)
srli x13, x17, 13
fmul.s f15, f17, f17, rmm
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
divu x20, x17, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x15, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x18, x14, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 46
c.srli x15, 34
li x20, 0 # SDModel boundary_value: integer boundary operand
sub x16, x20, x14
orc.b x20, x13
feq.d x18, f14, f19
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
c.nop
remu x13, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x16
mul x17, x18, x15
li x16, 12
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x20, fflags, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fclass.d x13, f16
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 5(x9)
csrrs x16, fflags, x0
fence.i
c.and x14, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 4(x10)
csrrs x18, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 5(x9)
csrrs x13, fflags, x0
c.srai x15, 39
li x19, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 13
fdiv.s f14, f20, f20, rne
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x18, x20, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x17, x18, 42
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x16, x19, x19
sltiu x13, x16, -1209
li x10, 2415919070
lbu x18, 15(x10)
fadd.s f17, f17, f14, rup
csrrs x13, fflags, x0
addi x19, x18, -1569
c.and x13, x14
fltq.s x15, f18, f19
csrrs x18, fflags, x0
sh1add.uw x13, x20, x14
li x11, 2415919046
amoadd.d x17, x15, (x11)
fence.i
fmul.s f16, f16, f19, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f17, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x14
csrrs x18, fflags, x0
li x2, 2415919070
c.ldsp x16, 16(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x13, x17, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x15, 63
fmin.d f17, f18, f18
csrrs x19, fflags, x0
fmaxm.d f16, f15, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f18, f15, f15, dyn
csrrs x15, fflags, x0
fmadd.s f19, f17, f17, f15, rtz
csrrs x14, fflags, x0
li x8, 2415919059
amoor.w x19, x13, (x8)
minu x17, x16, x20
srliw x20, x13, 8
li x8, 2415919062
amoxor.d.rl x14, x19, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x19
c.nop
fmv.x.w x20, f14
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x14, x13
li x11, 2415919037
c.ld x13, 0(x11)
fsgnj.d f14, f16, f13
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 3
sllw x16, x18, x14
fmul.d f13, f14, f17, dyn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sll x17, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x19
fmin.d f18, f14, f17
csrrs x14, fflags, x0
ctz x16, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x17, x13, -702
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.s f15, f18, f17, rup
csrrs x14, fflags, x0
li x12, 2415919032
lbu x16, 13(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
cpop x17, x13
li x9, 2415919044
amomaxu.w.rl x19, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x18, x20
li x16, 11
csrrc x17, fflags, x16
fclass.d x15, f20
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 0
c.srli x15, 41
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x15, x17, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 2
max x18, x20, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 5
fsgnj.s f16, f16, f17
csrrs x17, fflags, x0
fltq.d x15, f15, f20
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919042
lw x18, 4(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x19, (x12)
li x11, 2415919035
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x15, (x11)
sh2add x14, x17, x14
srliw x13, x14, 11
li x8, 2415919060
amoor.w.aq x20, x16, (x8)
slt x19, x17, x19
xori x15, x20, 196
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
and x16, x20, x17
fsub.d f19, f15, f16, rup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
add.uw x17, x16, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x16, x19, x18
fminm.d f14, f15, f14
csrrs x16, fflags, x0
fsqrt.d f15, f20, dyn
csrrs x17, fflags, x0
sltu x17, x16, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x18, x13
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 8(x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x15, x19
c.mv x14, x13
fence.i
fcvt.d.s f18, f16
csrrs x13, fflags, x0
fmax.d f18, f14, f14
csrrs x13, fflags, x0
li x2, 2415919062
c.ldsp x13, 0(sp)
sllw x18, x13, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x14, x20
sext.h x15, x14
fltq.d x17, f20, f15
csrrs x19, fflags, x0
min x19, x14, x14
c.slli x20, 23
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x18, x14
sh3add.uw x19, x17, x13
fsqrt.d f17, f20, rtz
csrrs x17, fflags, x0
c.and x15, x14
fsgnjn.s f20, f15, f16
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x14, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x16, x14, x13
li x8, 2415919054
li x19, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x20, (x8)
c.or x13, x13
sext.b x20, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x17
fdiv.s f19, f13, f17, rtz
csrrs x15, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x12)
xor x14, x13, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, 1423
csrrci x13, mtval2, 12
li x12, 2415919039
li x15, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x18, (x12)
c.lui x18, 0xffff8
fmaxm.d f17, f16, f18
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x16, x13, 1469
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f16, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 9(x12)
fcvt.l.d x16, f20, dyn
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, rdn
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 62
li x17, 1 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, -266
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x13, (x10)
fmadd.s f15, f16, f16, f19, rne
csrrs x14, fflags, x0
c.srai x13, 2
li x12, 2415919037
amominu.w.rl x19, x13, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x16, -1244
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 5(x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x14
li x12, 2415919065
amominu.d.aq x20, x16, (x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x13, x16
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 7(x8)
sh2add x13, x19, x19
c.nop
sh3add x16, x15, x14
li x11, 2415919059
amominu.d.aq x18, x16, (x11)
fltq.s x20, f15, f16
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f18, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x19, f17, f19
csrrs x18, fflags, x0
ori x16, x20, 21
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x14, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
min x18, x16, x16
fcvt.w.s x15, f15, rne
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x19, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x18, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.andi x14, 19
slt x18, x13, x20
fnmsub.d f14, f14, f15, f17, rup
csrrs x20, fflags, x0
csrrwi x17, dscratch0, 29
addw x15, x16, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x13, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x13, x19, x14
fmsub.s f17, f17, f15, f15, rmm
csrrs x20, fflags, x0
bclri x19, x13, 20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x20, (x11)
remuw x13, x15, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 4(x11)
csrrs x18, fflags, x0
fadd.d f19, f13, f16, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x14, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 62
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli.uw x17, x15, 1
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
or x18, x18, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x20, x15, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x13
li x9, 2415919056
fsw f18, 0(x9)
csrrs x15, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 11(x11)
fsub.s f17, f17, f17, rtz
csrrs x20, fflags, x0
fcvt.s.w f20, x15, rup
csrrs x17, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 14(x10)
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x17, x15, x14
mulhu x20, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x17, x19, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x16, x14, (x12)
fdiv.s f14, f20, f19, rne
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919041
c.sdsp x13, 16(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x18, fflags, x0
remu x20, x14, x18
binvi x17, x19, 28
froundnx.s f16, f19, rmm
csrrs x13, fflags, x0
cpop x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x16, fflags, x0
mulw x19, x15, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 19
cpop x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
min x13, x19, x15
fnmadd.s f18, f17, f17, f19, dyn
csrrs x19, fflags, x0
maxu x16, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x19, f19
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x13, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
add x18, x17, x18
or x20, x19, x15
fnmadd.d f15, f15, f14, f17, rup
csrrs x20, fflags, x0
fcvt.w.s x15, f17, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f18, 256.0
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x14, x16, x13
fli.s f14, nan
csrrs x18, fflags, x0
li x8, 2415919044
c.lw x14, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 42
li x16, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x16, -1506
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x14
fleq.d x15, f17, f17
csrrs x16, fflags, x0
fmv.x.w x13, f17
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x16, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1001481498 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3895548291 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x15, x18, -164
fle.s x18, f13, f16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
cpop x20, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
addiw x18, x13, 1162
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 14(x10)
csrrs x18, fflags, x0
fleq.d x18, f17, f19
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x20, x16
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x11, 2415919072
amomin.d.aq x14, x19, (x11)
fence.i
fnmsub.d f17, f20, f17, f19, rne
csrrs x16, fflags, x0
slt x18, x15, x16
fsqrt.d f19, f20, dyn
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, dyn
csrrs x19, fflags, x0
fmaxm.s f16, f20, f17
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.s f19, f18, f18
csrrs x13, fflags, x0
li x2, 2415919057
c.swsp x19, 12(sp)
fclass.s x13, f14
csrrs x14, fflags, x0
c.add x16, x16
fcvt.l.s x14, f17, rtz
csrrs x16, fflags, x0
lui x16, 405504
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 8(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 36
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x14, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x14, x20, 29
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x9, 2415919037
amomax.w.aq x20, x19, (x9)
c.addw x15, x13
bseti x20, x20, 50
fence.i
li x9, 2415919057
amomin.d.rl x20, x17, (x9)
li x2, 2415919057
c.swsp x20, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f15, f14, f15
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x14, x16, 22
li x8, 2415919046
amoand.d.aqrl x20, x14, (x8)
fence.i
sh2add x15, x13, x17
flt.s x18, f14, f14
csrrs x20, fflags, x0
c.addw x14, x15
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x15, 2
slli.uw x15, x18, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919067
lw x14, 0(x10)
fmaxm.d f20, f19, f20
csrrs x19, fflags, x0
sext.b x17, x16
srliw x15, x18, 28
li x11, 2415919049
c.sd x15, 16(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x16, 25
li x14, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, -826
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x13, x19, (x9)
li x12, 2415919072
li x14, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x20, (x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x16
fli.d f18, 0x1.0p-16
csrrs x18, fflags, x0
fli.s f16, 1.25
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f13, 0.875
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 59
mulw x19, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033
amominu.w.aq x20, x14, (x11)
fsgnjn.s f20, f14, f14
csrrs x19, fflags, x0
fcvt.d.s f14, f20
csrrs x20, fflags, x0
orc.b x16, x15
fcvt.w.d x20, f14, rdn
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x15
andi x15, x19, -1555
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x16, x18, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
bseti x16, x18, 54
c.and x14, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, dyn
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x18
li x11, 2415919072
c.sw x14, 16(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x13, x20
li x11, 2415919062
fld f18, 14(x11)
csrrs x17, fflags, x0
li x12, 2415919065
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x16, (x12)
li x10, 2415919041
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x18, x14, (x10)
feq.s x20, f19, f13
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x15, x14, -1114
li x14, 1 # SDModel boundary_value: integer boundary operand
bseti x15, x14, 57
fnmsub.s f17, f18, f16, f14, dyn
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f13, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 12(x10)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f16, 3.0
csrrs x14, fflags, x0
fcvt.l.d x18, f14, rdn
csrrs x18, fflags, x0
clz x20, x16
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 12(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x16, -1034
li x10, 2415919057
lbu x16, 16(x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x16, x17, 3
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x15, x18, x20
li x12, 2415919063
amomaxu.w.aq x17, x20, (x12)
fminm.d f20, f13, f13
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x17, x20, x15
fcvt.wu.d x18, f13, rtz
csrrs x15, fflags, x0
fmaxm.s f19, f20, f20
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 11(x8)
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x13, x18
fcvt.w.d x15, f18, rmm
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x19, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 8(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x14, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x14, x15
fcvt.wu.s x16, f17, dyn
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.s x13, f13
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x19, x18, x20
fsqrt.s f20, f16, dyn
csrrs x17, fflags, x0
li x10, 2415919064
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x19, (x10)
fsgnj.d f19, f13, f17
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addw x14, x14, x16
li x12, 2415919063
c.ld x15, 16(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x17, x20, (x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x14, x18, x17
froundnx.d f15, f20, rup
csrrs x17, fflags, x0
li x8, 2415919072
c.ld x13, 8(x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x15
bext x14, x19, x19
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 4(x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x17, x19
li x10, 2415919039
sd x20, 14(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x20, 59
fcvt.d.l f14, x20, rdn
csrrs x20, fflags, x0
li x11, 2415919038
fsd f16, 8(x11)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x14, x16, (x9)
fence.i
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
slli x19, x20, 27
fmax.s f18, f18, f16
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x19, x19, 21
fcvt.s.lu f13, x14, rdn
csrrs x17, fflags, x0
csrrsi x14, dcsr, 26
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 2(x10)
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
fsgnjn.d f19, f19, f17
csrrs x15, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x11)
fclass.d x18, f19
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
andi x17, x15, 856
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 11(x11)
csrrs x13, fflags, x0
zext.h x18, x18
c.or x13, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x15, x14, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x17, x18
fmv.x.d x19, f20
csrrs x17, fflags, x0
fmsub.d f16, f16, f14, f19, rdn
csrrs x18, fflags, x0
fmul.s f16, f19, f17, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.s f19, f19, dyn
csrrs x19, fflags, x0
li x11, 2415919069
amominu.w x20, x13, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x15, x18, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x18, x20
li x11, 2415919049
amoor.w x18, x18, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x17, x20
li x11, 2415919032
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x16, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 2(x11)
fmin.s f14, f18, f20
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x14, x15, 52
fnmsub.s f13, f13, f18, f16, rmm
csrrs x19, fflags, x0
li x8, 2415919071
c.sd x15, 16(x8)
c.srai x15, 46
c.sub x13, x13
fcvt.s.d f20, f14, dyn
csrrs x15, fflags, x0
fsub.d f19, f17, f13, rdn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x16, x18
fcvt.l.s x20, f18, rmm
csrrs x17, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x13, x16, (x11)
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x20, x15
clzw x15, x15
fence.i
c.ebreak
fcvt.d.w f16, x13
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2026059309 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3074918612 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x14, x13
c.xor x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2535159707523392199 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2828305911797813183 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fclass.s x13, f17
csrrs x17, fflags, x0
li x10, 2415919040
c.ld x13, 16(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, 18
fclass.s x18, f18
csrrs x14, fflags, x0
fcvt.l.d x18, f14, rup
csrrs x18, fflags, x0
srliw x13, x14, 21
fmv.x.w x15, f14
csrrs x13, fflags, x0
fsgnjx.d f13, f19, f13
csrrs x19, fflags, x0
fnmadd.d f18, f19, f16, f14, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f14, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x14, x18, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x20, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x13
froundnx.d f13, f17, rmm
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x13, fflags, x0
fence.i
li x11, 2415919038
amominu.d.aqrl x14, x15, (x11)
fence.tso
srl x13, x18, x15
li x8, 2415919037
c.lw x15, 0(x8)
c.lui x17, 0x1e
li x10, 2415919051
c.sw x13, 12(x10)
fsgnjn.d f16, f17, f17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0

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