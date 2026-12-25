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
li x13, 0x5a257a14ff28a4ea
li x14, 0xfdb96769fadc9a50
li x15, 0xb3a2883933030621
li x16, 0x31e981a13216360f
li x17, 0x75c3f6e76093b4d1
li x18, 0x331f24bc039e50c9
li x19, 0xecdb08f0e669bd42
li x20, 0xa5abb7ab948296f4
li x8, 0xa1e7fa121fb158a0
fmv.d.x f13, x8
li x8, 0x24540e80529d8679
fmv.d.x f14, x8
li x8, 0xad62094e56649305
fmv.d.x f15, x8
li x8, 0xb6bc5155b6a06888
fmv.d.x f16, x8
li x8, 0xc9a25ac08dfcb84a
fmv.d.x f17, x8
li x8, 0xf4a011af6aebe1da
fmv.d.x f18, x8
li x8, 0xfc1e292fe2f93143
fmv.d.x f19, x8
li x8, 0x50c7645466a448f1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x91dcbc04768b1900
sd x10, 0(x9)
li x10, 0x4b37f62c199e97ab
sd x10, 8(x9)
li x10, 0x99b94888224bc275
sd x10, 16(x9)
li x10, 0xf6f1bf674f7b9992
sd x10, 24(x9)
li x10, 0xf486d49c0049cda3
sd x10, 32(x9)
li x10, 0x260be1ad65cabc5b
sd x10, 40(x9)
li x10, 0xa9b81df6661b08a6
sd x10, 48(x9)
li x10, 0xae300555433d0925
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 5(x10)
csrrs x18, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 10(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 11(x9)
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
max x20, x13, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x20
fnmadd.d f20, f13, f13, f19, rtz
csrrs x17, fflags, x0
fnmadd.s f20, f20, f20, f15, dyn
csrrs x20, fflags, x0
fltq.s x14, f15, f18
csrrs x13, fflags, x0
fltq.d x17, f13, f14
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 1(x11)
csrrs x20, fflags, x0
c.li x13, -28
li x9, 2415919041
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x17, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x15, f20, f13
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x18
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, -668
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919052
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x18, (x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x18, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fsgnjn.d f13, f17, f17
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x13, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
and x13, x15, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x14, x16, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x14, x13, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x13, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fdiv.d f14, f16, f16, rmm
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x14
fleq.s x18, f14, f15
csrrs x18, fflags, x0
li x18, -7664269449118079289
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval2, x18
fltq.d x14, f20, f15
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 9(x8)
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2404132891865382269 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8097258568883588155 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 11(x11)
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x17, -1903
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 6(x11)
li x15, 5455205811619890533
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x17, dscratch1, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f16, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x18
fleq.d x15, f17, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919070
li x18, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x17, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, rne
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 31
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f18, f13, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x16, x18, 48
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919043
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x20, x20, (x9)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 13(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f13, f19, f19, f17, rup
csrrs x19, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x11)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 1(x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x16
fence.i
fmaxm.s f13, f17, f19
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x16, x14, 909
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -7
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x16, -74
li x14, 1 # SDModel boundary_value: integer boundary operand
bset x16, x14, x14
li x12, 2415919044
li x15, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x17, (x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x19, (x10)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 1(x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x18, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x20, x16, x14
fmadd.s f14, f19, f19, f19, dyn
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x14, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x17, x19, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 59
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x18, 781
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x20, 40
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x14, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x18, x16, 835
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
or x14, x13, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f13, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 6(x10)
fmadd.s f18, f19, f15, f15, rtz
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
and x18, x14, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, rmm
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x15
li x9, 2415919063
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x19, (x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, -11
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x17, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
clz x15, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f19, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x13, x15, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x15, 1570
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, rup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
addw x20, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3124996673 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1490656721 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f13, f18, f16
csrrs x15, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 9(x9)
csrrs x14, fflags, x0
fmaxm.s f16, f15, f18
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
xor x17, x14, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x16, x14
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x18, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x20, f16, f19
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x20, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x17, x18, 35
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x20, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x14, 50
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x16, x15, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 14(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x20, 37
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x15, (x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 4(x9)
fle.d x14, f15, f15
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x20, x19, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x20, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f17, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x14, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
addi x18, x13, -1959
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x18, 55
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, 4
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x14, x13, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 25
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x13, x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2003480381 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1742771963 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rmm
csrrs x13, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
fmaxm.d f20, f18, f20
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x17, f16, f14
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x16, x14, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x19, x17, x19
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 2(x10)
csrrs x14, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x17, 1102
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
li x20, 1
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, frm, x20
fmadd.s f15, f14, f20, f20, dyn
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x19, x19
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fmaxm.s f20, f19, f15
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x13, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x19, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
bseti x16, x17, 52
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, -7
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x14, x14, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 9(x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x17, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, dyn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x19, -300
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x14, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x17
fltq.d x18, f13, f16
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x17, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x17, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x16, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x19, x15
fli.s f15, 2.0
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 14(x11)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x16, x14, (x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x19, x16, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x15, f16, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x13, x13, x13
fleq.d x20, f15, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 3
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x14, x19, -1442
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x14, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x18, x17, 39
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x17, x14
fence io, iorw
li x16, 1 # SDModel boundary_value: integer boundary operand
or x18, x16, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x18, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x14, 1745
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x16, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x17, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.d x19, f14, f14
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 0(x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x14, x19, x16
fltq.s x19, f20, f20
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slli x19, x16, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f17, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x14, -1128
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x17, x19, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x14, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9003706363952395950 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x16, x19, (x9)
fli.s f15, 0x1.0p-8
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x17, x20, 41
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x20
fence.tso
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 31
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 9
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x16, x18, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x13, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 4(x8)
fltq.s x14, f15, f14
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x13, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x13, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x13
fmaxm.d f15, f20, f16
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x19, rdn
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x14, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 15(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f15, f18, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bseti x17, x14, 27
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x13, x16, 755
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x19
li x9, 2415919035
li x19, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x16, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x16
csrrsi x19, frm, 17
fence iorw, iw
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x19, x17, (x12)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x17, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x16, 59
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
li x11, 2415919060
li x14, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x18, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
max x13, x18, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x18, x13, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 21
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x13, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x13, x14, 41
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x18, x13, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x19, (x8)
li x11, 2415919052
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x20, (x11)
fence.i
fmaxm.s f19, f18, f19
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
zext.h x14, x15
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 4(x8)
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f17, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x17
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 8(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
or x13, x15, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x14, x19, (x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x15, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
csrrsi x14, fflags, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, -14
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 12(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, 1
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x16, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919040
li x19, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x19, (x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f18, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x20, x14, x20
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 6(x8)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x20, x20, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x16, x18, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x14, 44
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x16, x14, (x10)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 13(x11)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 14
li x13, 1 # SDModel boundary_value: integer boundary operand
ctz x18, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x18
fmsub.s f19, f15, f15, f18, dyn
csrrs x19, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 11(x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rmm
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x16, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f14, f18, f15
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 35
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f17, f13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x16, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x16, (x8)
li x9, 2415919038
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x17, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x18, x14, (x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x20, fflags, x0
c.lui x18, 0xfffe7
c.ebreak
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x18
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
ctzw x15, x13
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 7(x9)
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bseti x17, x20, 9
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x16, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
or x13, x16, x17
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 14(x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x20, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x16, x15, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x20, x16, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x17, (x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
bseti x19, x16, 51
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x15, x15, (x9)
fleq.d x14, f16, f13
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f19, f18, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x19, x14, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x18, x15, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x15, x18
fmsub.d f14, f18, f18, f15, rne
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x18, (x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
ctz x14, x17
fleq.d x18, f14, f13
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x20, f20, f13
csrrs x15, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 15(x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x18, x16, 16
c.lui x19, 0xfffff
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
c.ebreak
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bext x19, x14, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x19, x15, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x20
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 63
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 6(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add x13, x14, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x13, x15, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x17, x20, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x20, x13
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 10(x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 31
li x9, 2415919059
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x18, (x9)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 12(x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, -1264
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x20, 21
li x17, -1 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x14, x13, 33
lui x14, 53248
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x17, x16, 55
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rtz
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f15, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x9)
csrrci x20, mtval, 27
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 10(x12)
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, rdn
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
li x12, 2415919070
li x17, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x20, (x12)
fence.tso
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 14(x9)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 13(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
addi x17, x19, 1976
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x13, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 4(x8)
fmaxm.d f14, f16, f18
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f20, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 0(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x14, x18, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 23
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x20, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 9
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 4(x10)
csrrs x15, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f18, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x14, x20, 24
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f14, f14, f16, f16, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x20, x19, -1456
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x19, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rne
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x19
fsgnjx.s f20, f14, f14
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x17, x18
fnmadd.s f20, f18, f18, f18, dyn
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x13, x13, -432
csrrci x19, dscratch0, 2
li x9, 2415919037
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x16, (x9)
fmaxm.d f15, f18, f13
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f16, 256.0
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x15, x13, 5
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x18, x17
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x13, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
srli x17, x16, 57
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 3(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x14
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 2(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8053912463474867950 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8062608132483925878 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 16(x11)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f14, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 3(x8)
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
fminm.s f17, f14, f14
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x16, x13, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srl x19, x14, x13
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 13(x9)
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x13, (x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 0(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x20, x13, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 6
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
minu x13, x18, x16
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 5(x9)
li x11, 2415919034
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x14, (x11)
fsgnjx.s f16, f18, f18
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 3
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 14(x9)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x13, x15, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 15
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 9(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x16, 7
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 39
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x13, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f19, f13, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x17, x15
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 10(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x18, x13, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x14, x18, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x20, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x17, rtz
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x17, x17, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x18, x18, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x13, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 47
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 16(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x13, x20
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x18, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bext x13, x13, x18
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x19, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x17, x19, -706
li x12, 2415919070
li x15, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x14, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x16, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
max x15, x15, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x20, mscratch, 14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f13, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x15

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