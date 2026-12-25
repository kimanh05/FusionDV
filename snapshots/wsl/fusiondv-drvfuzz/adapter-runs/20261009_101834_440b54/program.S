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
li x13, 0xa33eea7bb61b995
li x14, 0x4f3bf8be6c2c4e59
li x15, 0x273f9534a693e90f
li x16, 0x836f32937f0a4573
li x17, 0x31f446e03ab265a
li x18, 0x7bbe86daf6de424
li x19, 0xdba3e40c275ed43f
li x20, 0x836493c3160ca27c
li x8, 0x962f9d5cdaf3b11d
fmv.d.x f13, x8
li x8, 0x91ac5724dabd993
fmv.d.x f14, x8
li x8, 0x407e882d9ccacee0
fmv.d.x f15, x8
li x8, 0xf99e4473f3c5bd24
fmv.d.x f16, x8
li x8, 0x8ec850501491c20e
fmv.d.x f17, x8
li x8, 0xe3bc8cf9fce13487
fmv.d.x f18, x8
li x8, 0x27e5446f0b95d547
fmv.d.x f19, x8
li x8, 0xd46e7bc6a98a5926
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfbb0d5b59f615625
sd x10, 0(x9)
li x10, 0xdf83b33c7e577f89
sd x10, 8(x9)
li x10, 0x70d300f2084d1e3a
sd x10, 16(x9)
li x10, 0x6d2c2bd4775d612
sd x10, 24(x9)
li x10, 0x1c43f094581c0d9b
sd x10, 32(x9)
li x10, 0x924228dabeff6325
sd x10, 40(x9)
li x10, 0xed59cb853c3b273e
sd x10, 48(x9)
li x10, 0x5dd95a8db4e66f5e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x13, 0x1a
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sll x13, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4136359283206295063 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2922931959500632853 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rtz
csrrs x19, fflags, x0
fence.i
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x20, x20, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x17, (x11)
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 13(x9)
csrrs x16, fflags, x0
c.nop
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 1
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 8(x11)
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
max x16, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x13, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
andi x13, x14, 1362
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3509489190 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x19, x19, (x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x19, 257
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 0(x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x19, x17
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x12)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 12(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x20, x16, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x20, x16, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x14
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x17, x20, x19
fli.d f15, 1.25
csrrs x19, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 6(x8)
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x19, x17
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 14(x11)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x19, f13, f19
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
cpop x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919067
li x19, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x18, (x11)
fleq.d x19, f14, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x17, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, 25
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 1(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 32
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x18, x17, 99
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x15, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x20
li x12, 2415919034
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x17, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x14, x13
fmadd.d f15, f19, f16, f16, rup
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 8(x11)
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x20, x19, x13
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 6(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 58
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x20, x16, x14
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x18, x19, (x10)
fleq.d x13, f20, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919050
li x16, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x13, (x9)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 14(x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x14, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x14, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 16(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 0(x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
subw x13, x20, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
orc.b x13, x15
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x16, x18, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x18, 167936
fmaxm.d f15, f17, f15
csrrs x15, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x14, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919051
li x16, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x20, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x18
li x18, 13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x20, mcause, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x15, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x16, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x20, x20, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x16, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x19, x20, 47
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x20, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x16, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x14, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x18, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x18, 1731
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x18
c.lui x14, 0xb
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x13, dyn
csrrs x18, fflags, x0
li x14, -660792879251071478
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x15, time, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
subw x19, x13, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x15, x13, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x17, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 28
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 38
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x19
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, rup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x15, x15
fltq.s x20, f18, f20
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x15, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x14, x15
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 1(x9)
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x17, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
and x20, x20, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 50
fltq.d x15, f19, f13
csrrs x17, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 2(x9)
fminm.d f13, f13, f16
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x18, 0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 44
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
or x15, x14, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x14, x18, (x12)
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x15, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
clzw x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x16, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x19, x15, 1693
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 16
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x13, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -12
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f15, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x13, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x15, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bext x13, x20, x15
fmaxm.s f19, f14, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x19, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x14, x20, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x15, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 26
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 10(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 53
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x16
fli.d f17, 8.0
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 41
fence.i
fence.i
flt.d x14, f17, f17
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.d f17, f18, f18
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 36
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x20, f20, f17
csrrs x19, fflags, x0
li x9, 2415919060
li x14, 0 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x14, (x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 2(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x20
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x8)
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x19, x16, 7
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add x18, x14, x15
fleq.s x20, f19, f15
csrrs x16, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x12)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f16, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -3
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x19
fleq.s x17, f19, f20
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, rup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x14, (x8)
fleq.s x17, f13, f18
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x20, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x19, x17, 600
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x15, (x11)
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x19, x16, (x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
slt x14, x18, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x15, x19
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 16(x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x15, x17, x14
fence or, ior
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x19, x18, (x10)
feq.d x20, f17, f17
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 24
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x15, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x14, x17, 1002
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.b x13, x17
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 4(x12)
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x20, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
max x17, x15, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
cpop x14, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, dyn
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x20, x16, 12
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x17, x18
fminm.s f17, f18, f16
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x16, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 11(x12)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 12(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x16, x16, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x17, x18, 0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x15, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x13, x13, 62
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x18, -1443
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x17, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, 2
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x20, (x9)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x16, x16, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 2(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f13, 3.0
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x13, x15, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f16, 1.25
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
max x14, x19, x16
li x8, 2415919069
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x16, (x8)
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x16, x14, x13
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 11(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x16, x17, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x19, 847
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x15, x17, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 0(x8)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, -1111
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, rtz
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x13, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x19, x13
fminm.s f15, f13, f15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rtz
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 34
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 3(x12)
csrrs x14, fflags, x0
li x11, 2415919032
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x17, (x11)
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
sll x15, x13, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f19, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
zext.h x19, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x14, x19, -1870
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x13, (x11)
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 11(x11)
csrrs x18, fflags, x0
fmul.d f19, f13, f13, rup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f20, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f16, f14, f15
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 30
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x20, 82
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x19
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f19, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 1(x10)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x20, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919053
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x14, (x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence orw, ior
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binv x13, x14, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f20, f13, f16
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x15, x14, 118
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x17, x16, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x16, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f20, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 59
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x15, 8
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x18, (x12)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 6(x12)
fltq.d x19, f14, f14
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x13, x17, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
mul x20, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 3(x10)
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 10(x8)
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x16, (x8)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x15, x20, (x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x18, x15, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 20
fleq.d x16, f15, f17
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x17, x20, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x14, 28
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xor x15, x15, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x16, 0x10
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x19, 60
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 7(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f17, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f20, f15, f15
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2506023058 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 147679697 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919050
li x19, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x15, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 52
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 54
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 8(sp)
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 3(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x13, 681
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f16, f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 7
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1302094272681532383 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2057175237926010741 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x16, -833
li x14, 0 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x15, x13, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 3(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f17, f17, f13, f13, rmm
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x17, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x18, x16, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x13, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x19, x17
fltq.s x15, f18, f16
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x16, x18, -254
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 0(x9)
csrrs x20, fflags, x0
fence iow, orw
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -29
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x17, x14, x17
c.nop
li x20, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x20, x16
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 4(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f16, f19, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x18, x20, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x13, x16, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x17, 1605
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 10(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -6460328100617086666 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x15, f18, f14
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 11
c.lui x20, 0xffff7
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x14, x18, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
srl x15, x20, x14
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 14(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add x19, x16, x19
csrrwi x13, dcsr, 22
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 5(x9)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f16, f13, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x15, x17, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 5(x9)
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x18
fence.i
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 4(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x14, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x17, (x12)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 10(x9)
fsgnjx.s f20, f16, f16
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x14, x16
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 4(x11)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 14(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x14
fleq.d x15, f18, f16
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x16, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x14, x15, -1841
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
min x19, x16, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, rdn
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x15, (x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 3
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x15
csrrs x19, fflags, x0
fltq.s x13, f15, f15
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919044
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x16, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
min x19, x19, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f16, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.s f16, f18, f18, f16, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f14, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f16, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f18, 1.5
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x17
flt.s x17, f20, f20
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bclri x20, x15, 13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x15, -363
li x15, -1 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x18
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 1(x9)
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
max x18, x15, x14
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 6(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add x17, x15, x13
csrrwi x20, dcsr, 27
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 7(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rne
csrrs x14, fflags, x0
csrrsi x20, mcause, 11
li x15, 1 # SDModel boundary_value: integer boundary operand
slli x16, x15, 11
li x19, 0 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x16, x19, 4
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
clz x20, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x19, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fence ior, irw
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x14, x14, x15
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slt x13, x13, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x20
fleq.s x16, f15, f16
csrrs x17, fflags, x0
fmaxm.s f18, f20, f14
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sub x13, x16, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x13, x15, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
add.uw x19, x18, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x15, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x18, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f18, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x15, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f17, f15, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x16, x20, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x14, x16, -1918
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x20, x19, 56
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f16, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x13, 0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x20, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
xor x14, x16, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x18, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x20, x14, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x19, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x13, 57
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
min x13, x18, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x18, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x14, x13, 30
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x14, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 1
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x16, x18, (x9)
li x16, 14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x18, fflags, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x20
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 11(x10)
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, dyn
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x20, (x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x15, x16, (x8)
fmin.s f14, f14, f14
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x16, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, 19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x20, x15, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x20, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, -2
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x19, x19, (x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
bset x16, x13, x15
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, rne
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 55
c.li x18, 5
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x17, 56
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 1(x11)
csrrs x19, fflags, x0
feq.s x17, f19, f19
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x20, x15, 54
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x16, x20, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bset x15, x14, x18
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 8(x10)
li x9, 2415919040
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x19, (x9)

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