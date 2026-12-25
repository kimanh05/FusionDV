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
li x13, 0xd280b7eabb03c948
li x14, 0x6646a74dd366d043
li x15, 0xd1c856dc286ac969
li x16, 0x62cd4a984dff990c
li x17, 0x58c7373c9b198848
li x18, 0xf5f000bc01881d5f
li x19, 0x6f922e6075a5188
li x20, 0xff92707759665aae
li x8, 0xba996924865b6bee
fmv.d.x f13, x8
li x8, 0xd8f0eb00f87695fa
fmv.d.x f14, x8
li x8, 0x4b94715f64dc9447
fmv.d.x f15, x8
li x8, 0x5825f14bcf1f73de
fmv.d.x f16, x8
li x8, 0x31bbe2baf09609aa
fmv.d.x f17, x8
li x8, 0xac61590b6b2198b6
fmv.d.x f18, x8
li x8, 0xace785d545d0d9f9
fmv.d.x f19, x8
li x8, 0xd3c41f037fcc541b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe1c42d225a1e6691
sd x10, 0(x9)
li x10, 0x92d204507312a8b6
sd x10, 8(x9)
li x10, 0xb9a004d4f0e6386d
sd x10, 16(x9)
li x10, 0x66e1917dc74001c
sd x10, 24(x9)
li x10, 0xb03885e421fa87a1
sd x10, 32(x9)
li x10, 0xb40f17fd1dddd1b6
sd x10, 40(x9)
li x10, 0x7e9d232460db71c7
sd x10, 48(x9)
li x10, 0x1e4af1b243a30746
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x14
fsgnj.d f17, f14, f14
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 9
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x16, (x8)
fminm.d f19, f16, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.h x13, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x16, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x16
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f13, 1.5
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
add.uw x15, x13, x15
fmaxm.d f20, f20, f14
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1855407010 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 13(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
clzw x14, x18
li x20, 2354859159636389930
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x14, cycle, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ctzw x15, x17
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 1
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
bexti x16, x13, 60
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x17, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x15, x16, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x15, x20, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, rdn
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x20, x17
li x9, 2415919069
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x17, (x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x17, -1983
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x15, -408
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x20, f14, f18
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x18, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f19, 0x1.0p-15
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x17, x18, (x8)
fmin.d f19, f16, f16
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x18, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x18, x16, 11
li x16, 31
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x14, mcause, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x16, (x11)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x16, x18, (x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x16, x18
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
subw x14, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 10
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f18, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f20, f20, f13
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x14, dyn
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
add x15, x16, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x15, x18, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
and x18, x16, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
add.uw x17, x14, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3946138196 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1732280030 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x17, 1371
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x15, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, rup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addi x20, 24
fence.i
fle.s x16, f16, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slli x14, x20, 41
fli.s f18, 0.5
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 36
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 7106361279096752821 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -6724128118608405443 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 15(x9)
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x17
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 13(x8)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x15, f19, f17
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 8(x10)
csrrs x14, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 12(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 9(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x13, 0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 1
fmaxm.d f13, f15, f17
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x20, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x19, (x9)
c.lui x19, 0x5
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x19, x13, 3
li x9, 2415919033
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x19, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x18, (x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x20, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 11
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f15, f14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 6(x9)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x14, (x9)
li x10, 2415919056
li x18, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x15, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 12(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bext x18, x16, x14
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 2(x9)
csrrsi x18, frm, 20
c.lui x15, 0xfffed
fleq.s x18, f19, f20
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x16, x15
li x10, 2415919039
li x17, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x16, (x10)
li x20, -4369729692969213293
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x13, time, x20
fminm.d f15, f18, f13
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
or x16, x20, x18
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x11)
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x16, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x16, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1788217456722730683 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 44
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 5
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x17, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x18, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x13, -1211
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, rdn
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add x13, x13, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x18, x19
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x18, x13
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x18
fmsub.s f20, f14, f14, f19, rne
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x14, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
max x13, x14, x13
flt.d x16, f15, f15
csrrs x19, fflags, x0
lui x13, 618496
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x18, x20
li x10, 2415919044
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x14, (x10)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 14(x8)
fnmsub.d f18, f16, f16, f19, dyn
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x17, x17, -1561
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x15, x15, x19
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 7(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rmm
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srl x20, x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x13, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f18, f16, f19
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bseti x14, x19, 58
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x19, 327680
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.h x14, x15
fli.s f20, 0x1.0p-16
csrrs x16, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, rmm
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 16(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 6
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
subw x13, x15, x15
fence ior, r
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 2(x12)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 8(x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x14
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 6(x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
li x14, 2332560059013694513
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrw x20, mscratch, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 16(x10)
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 47
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x20, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, rdn
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
or x20, x19, x20
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x19, x17
fmaxm.s f16, f16, f13
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x18, x16
fminm.d f18, f16, f17
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x20, (x11)
c.lui x19, 0x16
fltq.d x20, f19, f18
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x14, x20, 41
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 7(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x13, x20, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x17, 35
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 15(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f15, f16, f16
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, dyn
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x15, -1109
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x17, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x17, x17, (x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x19, 1224
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x18, x18, 1105
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919038
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x13, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x19, x14, x17
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
binvi x19, x13, 20
li x15, 0 # SDModel boundary_value: integer boundary operand
srai x15, x15, 44
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x15, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x15, (x11)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 6(x11)
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
binv x18, x16, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 8
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x18, x14, x16
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 1(x9)
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f16, f14, f13
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
min x17, x13, x19
fsgnjx.s f13, f13, f13
csrrs x14, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x15, x19, (x12)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
slt x14, x16, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x13, f20, f15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence ir, r
li x14, 0 # SDModel boundary_value: integer boundary operand
add.uw x20, x14, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 10(x8)
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 4(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
binv x14, x14, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x20, (x10)
fli.d f18, 0x1.0p-15
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, rtz
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
fminm.s f14, f18, f13
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x16, x20, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x15, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 4(x12)
csrrs x18, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 10(x8)
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x19, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x20, x16, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x16, x18
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x17, x17, (x12)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x15, (x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x13, x15, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -28
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -16
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 7(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bext x18, x19, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x17, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f13, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x14, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add x19, x16, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x18, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1881169764264963303 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x16, (x12)
fence.i
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 12(x12)
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x20, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x16, x15
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
bset x13, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, -1406
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x18, x15, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x14, f19, f20
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x20, x16, x17
fltq.s x18, f14, f14
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x14, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 10(x9)
csrrs x16, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 14(x8)
fence.tso
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 6(x11)
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x16, 18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919068
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x18, (x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x15, x19, x13
li x8, 2415919032
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x14, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x14
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x13, 5
c.li x17, -24
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 10(x9)
csrrs x15, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 6667460020810106125 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1932708043248775277 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 41
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 3(x12)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 6(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x16, 50
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x15, rtz
csrrs x19, fflags, x0
li x12, 2415919072
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x15, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x16, -1175
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919044
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x18, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x16, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x20, x17, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x13, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x19, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
maxu x13, x18, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x19, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x19, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 7(x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
slt x20, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x19, 45
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x18, x16, -680
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x13, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x13, f13, f18
csrrs x14, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 10(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rtz
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x18, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x16, x19, -1909
csrrsi x17, dscratch1, 9
c.ebreak
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x18, x14
c.ebreak
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 8(x10)
c.ebreak
li x15, -1 # SDModel boundary_value: integer boundary operand
addiw x20, x15, -1205
li x8, 2415919068
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x20, (x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x13, x16, (x8)
fmsub.d f19, f16, f15, f15, dyn
csrrs x14, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 11(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x16, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x20
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 0(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x20, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
cpop x19, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
subw x16, x15, x13
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 11(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
min x20, x13, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x16, x16, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
fmax.d f17, f13, f13
csrrs x16, fflags, x0
fltq.d x16, f19, f13
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x16, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x17, x14, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x14, rtz
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x16, x20, (x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x16
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x14, x15, 23
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x15, (x9)
fli.s f19, 8.0
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x15, fflags, x0
fminm.s f20, f16, f15
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x18, x15, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f16, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x19, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x20, -1302
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x13, x19
csrrsi x13, fcsr, 6
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
flt.d x18, f18, f18
csrrs x16, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 10(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x14, x20, -484
lui x18, 86016
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x17, 2
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x16, 2
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 11(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x18, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
clz x20, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 54
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x18, x17, 1601
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 13
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 13(x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x15, x20, (x8)
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 2(x11)
csrrs x16, fflags, x0
fli.d f19, 0.375
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x20, x18, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x18, (x12)
c.li x17, -14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x16, x13, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x17, x14, -1111
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x19, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x19, x14, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f13, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
binvi x13, x15, 51
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x15, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x11, 2415919043
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x17, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x10, 2415919053
li x14, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x17, (x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x20
csrrs x17, fflags, x0
fence.tso
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x19, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x17, x20
fence.i
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x18, x15, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x13
fmadd.s f18, f18, f16, f16, rdn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f20, f20, f20, f13, rup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x15, x20, x16
fminm.s f20, f17, f20
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x16, x16
fmaxm.d f14, f19, f18
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x15, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x14, x14, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 23
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x20, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x14, x15, x15
fsgnjn.s f14, f19, f19
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x17, x20, (x12)
lui x16, 516096
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x20, x16, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x13
fli.d f15, 0x1.0p-7
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x14, x16, -403
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, rdn
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x17, x13, -1643
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 16(x8)
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x15, x15, (x10)
c.lui x20, 0x1
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 1(x8)
csrrs x18, fflags, x0
fminm.d f18, f19, f20
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x16, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 3(x11)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x14, x15, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x16, x15, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x17, x19, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x20, x18
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x15, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rne
csrrs x19, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 11(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fence.i
fmaxm.d f14, f16, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x17, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 1(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x13, x13
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
feq.d x14, f17, f17
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x16, x19, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2109335052 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1935016166 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.s f15, f17, f17, dyn
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x14
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x14, x14, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x20, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x14, x14, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x18, x18, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bset x17, x18, x13
fmaxm.d f16, f14, f15
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 5(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x17, f13, f13
csrrs x20, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 4(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f20, f15, f15, rdn
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x16, x16, (x10)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x13, x14, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x17, 27
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 16(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 57
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x19, x19, 36
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x18, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x20
fmaxm.s f17, f13, f14
csrrs x14, fflags, x0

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