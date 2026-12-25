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
li x13, 0xadb01288ae9a0249
li x14, 0x9f7250e26389750b
li x15, 0x9a18cb0e1501ce1e
li x16, 0xa64fce166b2384de
li x17, 0xe727fb7bcb637c01
li x18, 0xe5520e6c0d3124ba
li x19, 0xf4c3bc98f74a742b
li x20, 0xa3b9e714924de974
li x8, 0xb69ae203e707f31d
fmv.d.x f13, x8
li x8, 0x49bbfa92870e54f6
fmv.d.x f14, x8
li x8, 0xda27d34c5480982c
fmv.d.x f15, x8
li x8, 0xc607e386495884d
fmv.d.x f16, x8
li x8, 0xb946ce38180647d3
fmv.d.x f17, x8
li x8, 0x1caf1e8eeffb17b8
fmv.d.x f18, x8
li x8, 0xa92ebe1fc6b405ef
fmv.d.x f19, x8
li x8, 0x63166acb69b401e2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x256a041e2a0b957e
sd x10, 0(x9)
li x10, 0x89ee9d9847b6c773
sd x10, 8(x9)
li x10, 0xfb05d9af602ae884
sd x10, 16(x9)
li x10, 0x6cb1c5d46de2c50
sd x10, 24(x9)
li x10, 0xa45ea5c3b0549065
sd x10, 32(x9)
li x10, 0x73247090ec9a363e
sd x10, 40(x9)
li x10, 0xf7a446e8d731c9aa
sd x10, 48(x9)
li x10, 0xdfab23c6b5603f78
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
sltiu x16, x13, 418
li x10, 2415919042
amoand.w.aqrl x19, x20, (x10)
remu x16, x16, x18
mulw x20, x15, x20
fltq.s x13, f19, f15
csrrs x16, fflags, x0
fminm.d f16, f13, f16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x17, x13, x20
fsub.d f17, f14, f14, dyn
csrrs x19, fflags, x0
fmaxm.s f15, f13, f18
csrrs x16, fflags, x0
li x8, 2415919071
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x18, (x8)
li x10, 2415919062
amomaxu.w.aq x16, x20, (x10)
li x11, 2415919034
sw x19, 12(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x15
mulhu x13, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f16, f13, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x17, f16, dyn
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, dyn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
slli.uw x13, x18, 55
li x8, 2415919045
amominu.d x19, x16, (x8)
li x8, 2415919071
amoand.d.aq x17, x18, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh3add x18, x18, x19
c.srli x14, 46
c.li x14, -18
divw x14, x13, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x15, x18, x18
fsgnjn.s f19, f14, f16
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x15, f17, f14
csrrs x19, fflags, x0
c.and x13, x14
subw x18, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919065
fld f16, 5(x11)
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, -11
ctz x20, x14
fli.d f13, 1.25
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
fcvt.d.w f18, x14
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7932443523921580148 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4535960694894453467 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
max x15, x18, x19
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x16, x14
srli x19, x13, 59
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x20, (x9)
fcvt.d.w f17, x13
csrrs x18, fflags, x0
srlw x17, x13, x13
fcvt.wu.d x16, f16, dyn
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x17, 1346
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x15, (x12)
fcvt.w.d x13, f19, rne
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x20, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f17, f18, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 16(x12)
fmax.d f20, f20, f16
csrrs x18, fflags, x0
fminm.s f17, f20, f15
csrrs x19, fflags, x0
li x11, 2415919046
fsw f19, 11(x11)
csrrs x18, fflags, x0
li x9, 2415919067
amoxor.w.rl x18, x15, (x9)
sh1add x18, x13, x18
fcvt.w.d x19, f16, rup
csrrs x17, fflags, x0
sltiu x15, x19, -1353
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x15, x14, (x8)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 6(x9)
bext x16, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fnmadd.d f18, f15, f13, f16, rup
csrrs x15, fflags, x0
fminm.s f17, f20, f17
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 61
li x18, 0 # SDModel boundary_value: integer boundary operand
andi x16, x18, 1363
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.s f13, f17, rup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x18
fli.d f17, nan
csrrs x15, fflags, x0
fcvt.d.w f20, x15
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x19, x14
fclass.s x15, f15
csrrs x17, fflags, x0
li x10, 2415919051
flw f15, 3(x10)
csrrs x15, fflags, x0
fleq.s x18, f15, f14
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fence iw, ior
fnmsub.s f20, f17, f16, f18, rdn
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x19, x17, (x11)
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f17, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x18, 59
sh2add.uw x14, x14, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x16, x18
or x18, x13, x16
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 12(x9)
sll x13, x14, x19
fcvt.s.lu f18, x18, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x18, x19, x20
sltiu x16, x16, -1963
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x20, x14
li x10, 2415919063
lw x15, 7(x10)
fmsub.d f13, f13, f13, f20, dyn
csrrs x15, fflags, x0
fclass.d x16, f20
csrrs x14, fflags, x0
fmul.s f16, f18, f20, dyn
csrrs x15, fflags, x0
fdiv.d f14, f14, f20, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.s x19, f14
csrrs x14, fflags, x0
fcvt.d.wu f20, x14
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x20
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
clz x15, x17
fleq.s x15, f14, f18
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
sext.h x13, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x13, x13
c.ebreak
bext x20, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
xor x18, x14, x20
fmul.d f19, f14, f14, rmm
csrrs x14, fflags, x0
fcvt.w.s x16, f17, dyn
csrrs x14, fflags, x0
fence.i
fminm.s f13, f14, f13
csrrs x19, fflags, x0
fminm.s f20, f15, f15
csrrs x17, fflags, x0
li x19, 0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x16, frm, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
div x14, x20, x18
fence.i
fminm.s f14, f15, f15
csrrs x13, fflags, x0
li x12, 2415919042
amoand.d x15, x20, (x12)
fcvtmod.w.d x16, f18, rtz
csrrs x17, fflags, x0
fltq.d x19, f15, f19
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x16, x17
c.lui x16, 0xfffe1
c.addi16sp sp, 16
fminm.d f18, f18, f18
csrrs x14, fflags, x0
li x8, 2415919036
sd x16, 1(x8)
sraiw x16, x14, 7
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 6
li x12, 2415919040
amoswap.w.rl x16, x20, (x12)
li x9, 2415919050
amomin.d.aqrl x13, x17, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x19, (x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x17, f20, f19
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x13, x18, x14
fence.i
sltiu x16, x13, 2029
fence or, ir
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x16, x15
fsub.s f14, f16, f15, rup
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x18, x17
c.nop
li x2, 2415919055
c.ldsp x17, 8(sp)
li x12, 2415919049
li x13, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x13, x13, x18
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x19
slti x15, x16, 1502
c.or x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slliw x18, x13, 14
fli.s f20, 0x1.0p-3
csrrs x18, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
clzw x18, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x18, x14, x18
fminm.s f14, f17, f19
csrrs x14, fflags, x0
bclr x18, x13, x19
li x2, 2415919048
c.sdsp x18, 8(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bexti x19, x19, 16
fle.s x16, f15, f15
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 22
csrrw x20, mcause, x18
sh3add.uw x13, x19, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
bext x13, x20, x13
li x8, 2415919064
amoor.d.aqrl x14, x15, (x8)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 13(x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x20, x19, (x10)
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 5(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.d f19, f17, dyn
csrrs x18, fflags, x0
li x9, 2415919035
lw x13, 3(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x15, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x18, x15, 62
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
divu x15, x16, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x15, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x14, x19, x16
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 15(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x14, x14, 50
li x8, 2415919033
amominu.w.aq x19, x19, (x8)
li x12, 2415919039
c.sd x15, 16(x12)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x9)
minu x17, x15, x19
orc.b x16, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x13
max x17, x15, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 1
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x18, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x12, 2415919043
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x17, (x12)
fence io, ior
fsub.d f17, f19, f17, dyn
csrrs x16, fflags, x0
slt x15, x14, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x15, x19
sllw x15, x18, x20
fsgnjx.d f17, f16, f13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
bclr x16, x16, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
or x15, x20, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f13, f18, f14
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x19, x17
slliw x13, x16, 1
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x19, x20
fmsub.d f15, f16, f17, f13, rtz
csrrs x20, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 7(x11)
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -32
fleq.s x16, f18, f17
csrrs x13, fflags, x0
fdiv.s f20, f18, f20, dyn
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x17, x14, 284
fence.i
fsgnjn.s f14, f18, f20
csrrs x14, fflags, x0
li x2, 2415919064
c.ldsp x16, 8(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x18, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rdn
csrrs x13, fflags, x0
fcvt.d.l f16, x17, dyn
csrrs x17, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 6(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
mulh x13, x16, x19
fclass.d x14, f15
csrrs x13, fflags, x0
c.sub x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x15, x18, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x13, 46
xor x20, x20, x18
rem x16, x17, x18
slt x20, x18, x15
c.andi x14, 9
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f15, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919039
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x15, (x9)
mul x14, x18, x14
fmax.s f15, f13, f14
csrrs x19, fflags, x0
fleq.d x20, f17, f17
csrrs x15, fflags, x0
addi x15, x17, -931
li x11, 2415919064
amoand.w.aqrl x19, x19, (x11)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 4(x12)
fnmsub.d f13, f15, f20, f15, rne
csrrs x18, fflags, x0
fnmadd.s f14, f19, f17, f18, dyn
csrrs x18, fflags, x0
bclr x13, x20, x14
fence.i
li x12, 2415919039
amomin.d.aq x17, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919035
c.ldsp x15, 8(sp)
fminm.s f18, f13, f13
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x14
fclass.d x15, f18
csrrs x15, fflags, x0
fmul.d f20, f15, f13, rmm
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x19, 1671
c.lui x17, 0xffffc
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x13, x17
srliw x14, x14, 11
slt x17, x14, x14
fmul.s f15, f17, f18, rup
csrrs x20, fflags, x0
sh3add x18, x19, x15
fcvt.d.w f19, x13
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x16
remu x14, x17, x18
fence.i
li x12, 2415919064
lb x14, 1(x12)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rtz
csrrs x13, fflags, x0
li x8, 2415919070
amomaxu.d.aq x13, x17, (x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x18
csrrs x18, fflags, x0
li x11, 2415919041
amomaxu.w x19, x13, (x11)
c.addi16sp sp, 16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x18, x15
fcvt.s.wu f19, x16, rup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x20, 23
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x15, x18
xori x18, x13, 1874
ctzw x14, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, rmm
csrrs x14, fflags, x0
fcvt.l.s x17, f13, rne
csrrs x15, fflags, x0
li x9, 2415919045
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x19, (x9)
fcvt.s.w f19, x13, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f14, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.s f18, f20, rne
csrrs x13, fflags, x0
sext.b x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f16, f13, f19
csrrs x14, fflags, x0
fnmsub.d f18, f20, f15, f19, rmm
csrrs x19, fflags, x0
fmadd.d f17, f16, f19, f15, dyn
csrrs x18, fflags, x0
fadd.s f20, f14, f18, rdn
csrrs x15, fflags, x0
c.add x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x17, x18
sra x15, x16, x14
slliw x20, x14, 22
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, dyn
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x18, 46
fdiv.s f18, f15, f18, dyn
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
fli.d f13, 2.5
csrrs x14, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
bext x19, x14, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x16, x19, x20
max x14, x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, rdn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x15
li x9, 2415919043
flw f14, 16(x9)
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvtmod.w.d x13, f16, rtz
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x10, 2415919069
amoxor.d.aqrl x20, x17, (x10)
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 6(x10)
c.sub x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919048
amoswap.d.rl x15, x16, (x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x14, x15, x19
bseti x17, x14, 2
c.addi x16, -21
clzw x14, x20
remuw x18, x19, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x13, fflags, x0
fmv.w.x f17, x19
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x20, x16, (x10)
fcvt.s.w f15, x13, dyn
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x17, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
sext.b x16, x20
fcvt.d.w f18, x15
csrrs x16, fflags, x0
li x11, 2415919072
lwu x20, 15(x11)
sh3add.uw x13, x20, x13
srliw x14, x14, 20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x20, 60
cpop x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 6
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x16, x16, x20
fmsub.d f13, f19, f19, f13, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.s f18, f20, f19, dyn
csrrs x15, fflags, x0
fadd.d f14, f15, f16, rdn
csrrs x20, fflags, x0
and x20, x14, x19
fence io, ow
mul x16, x13, x14
fsgnjx.s f19, f13, f15
csrrs x17, fflags, x0
fmsub.s f16, f13, f14, f14, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f13, f15, f14, f15, rtz
csrrs x18, fflags, x0
li x11, 2415919057
amoor.w.rl x14, x15, (x11)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
minu x17, x13, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x20, x18
li x11, 2415919071
amoadd.w x20, x16, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 0(x12)
csrrs x18, fflags, x0
ori x20, x14, 1518
c.ebreak
li x12, 2415919046
amoand.w.aq x17, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919055
fsd f17, 15(x12)
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x18, x16
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x19
lui x15, 0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x19, 1652
bclr x14, x15, x19
fminm.d f17, f13, f20
csrrs x18, fflags, x0
li x8, 2415919038
amomaxu.d.aq x18, x15, (x8)
fle.s x17, f18, f13
csrrs x20, fflags, x0
mulw x13, x17, x13
fnmadd.s f19, f18, f20, f16, dyn
csrrs x20, fflags, x0
sltiu x16, x20, -1225
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x19, 0
fence.tso
c.add x18, x16
slt x13, x13, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
addi x17, x19, -598
fcvt.s.d f14, f13, dyn
csrrs x15, fflags, x0
fence.i
c.or x14, x15
subw x20, x15, x20
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x18, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x19
clzw x20, x17
li x10, 2415919059
amomin.d.rl x19, x15, (x10)
c.addi x19, -9
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
minu x18, x18, x17
fminm.d f20, f14, f16
csrrs x18, fflags, x0
c.lui x17, 0xfffff
add.uw x15, x15, x13
lui x20, 663552
c.li x15, 7
fleq.d x17, f19, f16
csrrs x13, fflags, x0
fsub.d f15, f17, f17, dyn
csrrs x17, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 8(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x15, x14
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 11(x9)
divw x20, x17, x13
li x8, 2415919065
sd x19, 5(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
subw x13, x15, x15
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 9(x11)
csrrs x18, fflags, x0
addi x16, x20, -29
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, 25
max x20, x17, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 3
li x12, 2415919053
amoor.w.aqrl x18, x16, (x12)
bexti x17, x18, 25
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 12(x8)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 15(x9)
clzw x13, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x16, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x16, 8
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraiw x17, x16, 14
or x18, x19, x19
sext.b x16, x17
mulw x19, x19, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
bexti x13, x18, 6
sub x13, x16, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x16, x19, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 10
fle.s x16, f16, f18
csrrs x18, fflags, x0
c.ebreak
li x13, 1 # SDModel boundary_value: integer boundary operand
max x20, x13, x20
li x10, 2415919066
sb x20, 4(x10)
li x8, 2415919041
sh x16, 2(x8)
fsgnjx.d f15, f19, f18
csrrs x19, fflags, x0
xor x15, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.add x15, x15
fclass.d x17, f19
csrrs x15, fflags, x0
c.nop
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 14(x9)
fence.i
c.addi16sp sp, 16
li x13, 1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x13, 1
fcvt.d.s f17, f18
csrrs x17, fflags, x0
li x8, 2415919069
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x17, (x8)
fleq.s x14, f18, f15
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, dyn
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x15, x16
li x10, 2415919068
amoswap.d.rl x13, x18, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x15, x18, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2156353862 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 861655001 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2670252862 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3816147294 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addi x18, x15, -951
li x15, 0 # SDModel boundary_value: integer boundary operand
subw x17, x15, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rne
csrrs x13, fflags, x0
fnmadd.d f19, f20, f13, f17, dyn
csrrs x15, fflags, x0
fround.d f20, f16, rup
csrrs x20, fflags, x0
fence.tso
c.add x16, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x15, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x16, x16, (x11)
fround.d f13, f20, rmm
csrrs x13, fflags, x0
fcvt.s.d f18, f18, rdn
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x20, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919057
lwu x13, 4(x8)
lui x19, 634880
fclass.s x13, f17
csrrs x15, fflags, x0
fltq.s x19, f17, f19
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x16
fmin.d f17, f17, f17
csrrs x18, fflags, x0
fence.i
fence.i
divuw x18, x14, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x13, x13
fli.d f17, 0.5
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f18, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x20
csrrci x16, dpc, 6
fmaxm.d f15, f13, f17
csrrs x14, fflags, x0
mulhu x18, x16, x13
fmsub.s f19, f17, f19, f15, dyn
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x17, x18, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x14, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x17, fflags, x0
li x12, 2415919038
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x16, (x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x20
fmul.d f14, f14, f19, dyn
csrrs x18, fflags, x0
ctzw x16, x18
fcvt.d.w f19, x15
csrrs x13, fflags, x0
li x8, 2415919070
amominu.d.rl x19, x16, (x8)
fmin.s f20, f14, f15
csrrs x20, fflags, x0
remuw x17, x16, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x17, -1694
c.nop
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x18, x15, 58
li x16, 0 # SDModel boundary_value: integer boundary operand
ori x20, x16, 861
c.andi x15, -18
fltq.d x18, f20, f18
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 8(x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -20
li x2, 2415919039
c.swsp x17, 0(sp)
ctzw x14, x17
fmax.s f14, f17, f16
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, rmm
csrrs x16, fflags, x0
zext.h x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919063
amominu.w x19, x17, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
slli.uw x17, x17, 52
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x14, x15, (x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x10, 2415919044
amoadd.d.aqrl x14, x20, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x17, fflags, x0
fround.s f16, f14, rtz
csrrs x17, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 16(x9)
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f15, f18, f16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.d x15, f19, rmm
csrrs x18, fflags, x0
li x10, 2415919061
amomax.d x20, x20, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x17, x18, x20
li x8, 2415919069
lbu x16, 2(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
srli x17, x16, 49
li x9, 2415919049
lb x18, 5(x9)
li x10, 2415919038
amoand.w.rl x19, x15, (x10)
fnmadd.s f19, f18, f18, f17, rup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f18, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.d f14, f19, f15
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add.uw x13, x18, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x19, (x11)
li x19, 25
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrw x20, fflags, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919060
amomin.w.aq x14, x16, (x12)
cpop x14, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x15, fflags, x0
fminm.s f19, f20, f15
csrrs x19, fflags, x0
clz x17, x17
subw x16, x19, x13
fminm.d f15, f15, f20
csrrs x14, fflags, x0
li x11, 2415919047
c.sd x15, 8(x11)
c.andi x13, 24
fmv.d.x f17, x13
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x18, x18, 307
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x18, (x8)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 15(x11)
fltq.d x19, f15, f18
csrrs x18, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x15, x15, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f19, f17, f17, dyn
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
min x20, x17, x14
fcvt.s.wu f13, x20, rmm
csrrs x20, fflags, x0
li x9, 2415919037
fld f17, 5(x9)
csrrs x16, fflags, x0
fmax.d f13, f14, f14
csrrs x15, fflags, x0
fcvt.d.l f14, x17, rtz
csrrs x14, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 11(x11)
fmadd.s f13, f16, f18, f20, rtz
csrrs x14, fflags, x0
li x10, 2415919038
sh x14, 0(x10)
addi x19, x13, 621
sra x20, x17, x15
srai x18, x16, 20
li x9, 2415919052
amominu.d.rl x18, x18, (x9)
li x11, 2415919039
amomax.d.aq x16, x18, (x11)
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 1(x12)
c.lui x16, 0xffff3
bseti x18, x14, 28
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x15
li x10, 2415919056
amoswap.d.rl x16, x14, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 0(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x17, x14
feq.s x20, f17, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f14, x18
csrrs x17, fflags, x0
li x9, 2415919057
lhu x17, 14(x9)
li x8, 2415919054
ld x19, 11(x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x19
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 4(x10)
c.add x18, x18
ori x19, x18, 528
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x14, 1057
li x10, 2415919072
amoor.w x14, x13, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x9, 2415919064
amoand.w x16, x14, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f18, f17, dyn
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sub x13, x19, x19
andi x16, x18, 1758
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x16, x15
fmv.w.x f16, x19
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919053
c.ld x15, 0(x9)
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x16
slti x14, x18, -853
binvi x19, x19, 62
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0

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