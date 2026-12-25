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
li x13, 0x1239fd64be060cdc
li x14, 0x315dcaaa527f3bc9
li x15, 0xb48cc3e7506eef51
li x16, 0x9301fd0ab61efefd
li x17, 0x15a7a49002b1499a
li x18, 0x56905353ff724db9
li x19, 0xe963dee87abea69e
li x20, 0x86cf9ab90ee5df05
li x8, 0xff66e7299435a407
fmv.d.x f13, x8
li x8, 0x5a20fd133d0ac061
fmv.d.x f14, x8
li x8, 0x172d5c0c713ff592
fmv.d.x f15, x8
li x8, 0xa847856287a67d4a
fmv.d.x f16, x8
li x8, 0x46ae0a45673f7684
fmv.d.x f17, x8
li x8, 0x8300c284473dc3c4
fmv.d.x f18, x8
li x8, 0x8ec241d24145f1cc
fmv.d.x f19, x8
li x8, 0xbe2c8659840e661e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdb1d9a02e5ddef97
sd x10, 0(x9)
li x10, 0xe2a85fb9b0914d8d
sd x10, 8(x9)
li x10, 0x3d6e93968121f867
sd x10, 16(x9)
li x10, 0x99e8b2cdebb49ff4
sd x10, 24(x9)
li x10, 0x69302aded5a4e866
sd x10, 32(x9)
li x10, 0xb0eaa3cc8b3545a0
sd x10, 40(x9)
li x10, 0x14347e3c04d34830
sd x10, 48(x9)
li x10, 0xa3c50dc9518ec196
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rdn
csrrs x15, fflags, x0
fleq.s x18, f18, f13
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x20, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.sub x13, x13
ori x16, x15, -1154
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x14, -24
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x13, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, -7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.addi16sp sp, 16
fltq.s x18, f17, f15
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x13, x13
li x10, 2415919055
amoand.d.aq x17, x18, (x10)
sh2add x15, x18, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, rne
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x15
add x19, x15, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x13, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
divw x15, x13, x20
fcvt.d.l f20, x14, rmm
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 0(x9)
csrrs x16, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x13, 19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x20, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f14, f19, dyn
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rmm
csrrs x14, fflags, x0
fli.d f19, 2.0
csrrs x16, fflags, x0
addw x13, x16, x17
li x8, 2415919032
amoswap.d.aq x14, x15, (x8)
c.nop
lui x18, 364544
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x20
add.uw x17, x14, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x13, x13, -698
fli.d f14, 65536.0
csrrs x17, fflags, x0
c.ebreak
c.srai x15, 55
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x17, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x15, x20, x19
li x9, 2415919066
amomin.d.aqrl x19, x16, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x16, x17, x14
addw x17, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
maxu x15, x19, x17
li x9, 2415919051
sh x20, 14(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x17, x14
flt.d x13, f13, f19
csrrs x15, fflags, x0
clz x19, x13
c.addiw x16, -16
srai x17, x20, 24
fcvt.d.wu f15, x19
csrrs x20, fflags, x0
sext.b x13, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x18, x16, x18
divuw x19, x20, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srai x17, x17, 10
fmv.x.w x15, f20
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x17, (x8)
fminm.s f15, f14, f14
csrrs x15, fflags, x0
fence.i
fnmadd.s f18, f17, f18, f18, dyn
csrrs x19, fflags, x0
li x12, 2415919058
c.sd x15, 0(x12)
fsgnjx.d f14, f14, f13
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 13(x8)
csrrs x13, fflags, x0
fmv.x.d x20, f17
csrrs x17, fflags, x0
clzw x20, x18
fmaxm.s f18, f18, f15
csrrs x15, fflags, x0
fmv.x.d x14, f13
csrrs x13, fflags, x0
fmv.w.x f18, x18
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x14, -1363
bset x14, x15, x14
fence.i
c.ebreak
froundnx.s f13, f14, dyn
csrrs x13, fflags, x0
divuw x20, x15, x13
sraiw x19, x17, 22
li x2, 2415919038
c.sdsp x16, 16(sp)
fmadd.s f17, f14, f14, f16, rdn
csrrs x13, fflags, x0
li x12, 2415919050
amoxor.d.rl x16, x18, (x12)
zext.h x15, x20
fmaxm.s f19, f16, f13
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x17, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x14
sltiu x15, x17, 857
li x11, 2415919035
sb x16, 15(x11)
clz x18, x20
lui x19, 114688
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
srlw x19, x18, x17
cpopw x20, x19
sltu x13, x14, x14
slli.uw x13, x17, 18
sllw x15, x13, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fnmadd.d f19, f17, f15, f15, dyn
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x20, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f18, f15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2195558286 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919048
amomaxu.d.aqrl x13, x13, (x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x16, x18
fcvt.d.s f13, f16
csrrs x20, fflags, x0
c.addiw x20, -30
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x20
fsub.s f18, f18, f19, rtz
csrrs x18, fflags, x0
fence.i
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 10(x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x18, x15, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f19, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
rem x13, x19, x20
sh3add x19, x18, x14
c.li x13, -18
c.addiw x14, -3
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x14
li x8, 2415919041
sb x20, 0(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 5
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919039
c.lw x14, 4(x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
bext x13, x20, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x19, (x12)
slli x19, x19, 47
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x20, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x14, x15
c.srli x14, 38
fcvt.d.s f15, f14
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x14, x13, (x9)
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 16(x10)
bseti x13, x20, 63
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x14, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3312345194 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 228073977 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x20, x17
and x14, x20, x15
max x17, x14, x16
sll x15, x20, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x13, x16
bclr x16, x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4093970226532738715 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -7228962014528156164 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f15, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 2(x11)
csrrs x18, fflags, x0
li x2, 2415919055
c.sdsp x16, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f14, f20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
ctzw x14, x19
fcvt.l.s x20, f18, dyn
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x15, 57
li x19, 1 # SDModel boundary_value: integer boundary operand
addw x18, x19, x20
fcvt.s.w f18, x20, rne
csrrs x17, fflags, x0
c.addi x18, 9
ori x19, x13, -84
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x17, (x12)
li x12, 2415919036
amoadd.d x15, x13, (x12)
fltq.s x17, f16, f20
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, -1070
sh3add.uw x16, x16, x14
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 15(x8)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919043
lbu x19, 15(x12)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 9(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f20, 0.875
csrrs x13, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 4(x10)
li x11, 2415919063
sw x15, 12(x11)
li x10, 2415919067
amomin.w x13, x13, (x10)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f17, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add x17, x17, x18
fmax.s f18, f16, f13
csrrs x13, fflags, x0
remw x13, x18, x17
add.uw x20, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f19, 1.5
csrrs x13, fflags, x0
fmax.d f18, f20, f19
csrrs x19, fflags, x0
li x8, 2415919056
c.sd x13, 16(x8)
li x11, 2415919065
lh x17, 4(x11)
li x10, 2415919051
lbu x20, 15(x10)
c.addi16sp sp, 16
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, 1769
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f13, f20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919061
amoand.d.rl x13, x14, (x12)
fcvt.d.l f16, x17, dyn
csrrs x16, fflags, x0
fle.d x20, f13, f13
csrrs x18, fflags, x0
fround.s f15, f19, rup
csrrs x20, fflags, x0
fcvtmod.w.d x15, f16, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919071
amoor.w.rl x13, x19, (x10)
fsub.s f18, f13, f17, rdn
csrrs x19, fflags, x0
mul x20, x16, x17
mulhsu x15, x14, x17
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 9(x9)
csrrs x18, fflags, x0
srlw x17, x18, x14
li x8, 2415919032
ld x20, 3(x8)
fdiv.d f15, f19, f20, dyn
csrrs x13, fflags, x0
c.lui x17, 0x5
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x19, x17, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919066
amomaxu.d.aq x16, x18, (x9)
c.li x14, 13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x17, x18, x14
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 3(x11)
csrrs x13, fflags, x0
fmul.s f18, f17, f13, rup
csrrs x16, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 16(x8)
csrrs x18, fflags, x0
add x19, x13, x19
fence.i
fround.d f18, f19, rmm
csrrs x16, fflags, x0
sraiw x20, x19, 2
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x13, x16, 2
lui x19, 737280
c.ebreak
max x18, x13, x19
fence irw, ior
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 8(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.lui x17, 0x12
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x20, (x12)
li x9, 2415919056
c.ld x14, 16(x9)
cpop x17, x17
li x12, 2415919053
amoadd.d.rl x19, x20, (x12)
li x9, 2415919047
amoor.w.rl x19, x13, (x9)
fence.tso
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x14
li x12, 2415919051
amomin.d x13, x17, (x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x17, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x13, 1928
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f14, f13, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
divuw x13, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x20, x14, x16
fminm.d f15, f13, f14
csrrs x14, fflags, x0
fsub.s f18, f18, f18, dyn
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x20
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x11)
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x16
divuw x19, x19, x18
c.sub x14, x13
li x12, 2415919034
sh x13, 16(x12)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919056
c.swsp x13, 12(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x20
csrrs x13, fflags, x0
li x12, 2415919045
amominu.d x13, x15, (x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x13, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x20, x17, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x14, x19, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f15, f14, f20, f17, rdn
csrrs x13, fflags, x0
clz x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence rw, i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
andi x17, x15, 1879
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -8
fclass.s x18, f20
csrrs x16, fflags, x0
fmsub.s f13, f15, f17, f14, rmm
csrrs x16, fflags, x0
sh3add.uw x16, x20, x14
divw x15, x16, x13
flt.s x13, f18, f20
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x14, x13, x18
mulhu x18, x13, x20
fli.d f18, 0.3125
csrrs x20, fflags, x0
csrrci x15, frm, 4
fleq.s x17, f17, f19
csrrs x20, fflags, x0
c.li x18, 7
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f15, f19, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x14, 31
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fround.s f14, f16, rtz
csrrs x19, fflags, x0
c.mv x14, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x16, x13, 48
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f19, f20, f16, rne
csrrs x13, fflags, x0
fli.s f17, 256.0
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919067
sb x20, 15(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x15, x20
fmsub.s f20, f13, f14, f16, dyn
csrrs x14, fflags, x0
li x12, 2415919046
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x18, (x12)
fdiv.s f14, f20, f16, dyn
csrrs x18, fflags, x0
fli.d f18, 0x1.0p-15
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x16, x18, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f20, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919053
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x20, (x11)
binvi x18, x16, 37
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x19, x18, x18
fence.i
slliw x19, x18, 4
fcvt.s.l f14, x13, dyn
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, dyn
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srli x18, x15, 13
c.lui x15, 0xfffeb
xori x13, x16, -1332
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
bext x15, x19, x16
li x8, 2415919058
amomaxu.d.aq x19, x18, (x8)
fence.i
li x9, 2415919046
lhu x18, 2(x9)
sltu x19, x13, x16
fcvt.wu.s x13, f13, rdn
csrrs x19, fflags, x0
mulh x15, x14, x20
li x12, 2415919062
amoor.d.aqrl x18, x20, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
sh3add.uw x19, x19, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x18, x19, x16
feq.d x19, f15, f17
csrrs x16, fflags, x0
fence ow, io
li x15, -1 # SDModel boundary_value: integer boundary operand
minu x18, x15, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
ori x16, x15, -777
fltq.d x16, f13, f14
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x17
ori x13, x14, -266
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x13
fmsub.d f17, f18, f13, f18, rne
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x18, x14, (x12)
li x9, 2415919058
flw f19, 5(x9)
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x20, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x14, (x10)
li x10, 2415919064
amoadd.d x13, x20, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919065
c.lwsp x17, 16(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
ctzw x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x19, x18, (x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 23
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
bset x16, x15, x20
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 7(x10)
fnmadd.d f18, f16, f15, f20, rtz
csrrs x18, fflags, x0
csrrci x16, dcsr, 3
li x12, 2415919045
sb x18, 6(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x15, x13, x19
li x9, 2415919043
c.sd x15, 16(x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 9
lui x15, 266240
max x15, x18, x18
fleq.s x13, f19, f17
csrrs x16, fflags, x0
fle.s x14, f15, f20
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1365877624161053479 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6853943369916081745 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x19, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, dyn
csrrs x16, fflags, x0
mulhsu x13, x17, x15
fmin.d f18, f15, f14
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
sllw x15, x18, x19
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 3(x9)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 45
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x16
c.ebreak
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x13, x19, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, -14
li x10, 2415919032
amomin.w x17, x20, (x10)
li x8, 2415919067
amoor.d x16, x15, (x8)
froundnx.s f18, f17, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x13, 1604
li x12, 2415919034
amomaxu.d x20, x13, (x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x20, (x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x16
fcvt.s.lu f20, x17, rup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x20
fltq.s x19, f17, f15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x17, x15
li x9, 2415919069
amoswap.w x19, x18, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 38
fsub.d f16, f19, f19, dyn
csrrs x16, fflags, x0
fnmsub.d f16, f16, f19, f20, rup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
ctzw x20, x19
clz x14, x16
c.lui x20, 0x1d
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4236476079 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srlw x16, x14, x15
fround.d f14, f18, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x19, f14, f19
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x19, x18, (x10)
li x8, 2415919069
lw x20, 1(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.andi x13, 31
fcvt.d.lu f18, x20, dyn
csrrs x15, fflags, x0
fleq.s x13, f15, f15
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x20, x18, 3
li x8, 2415919034
amoswap.w x20, x20, (x8)
fnmadd.s f13, f16, f13, f18, rdn
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x19, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x15, 12
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x17, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 10(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x17, x17, x19
li x13, 2558557275195616932
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x20, time, x13
li x9, 2415919058
amoor.w.aqrl x18, x16, (x9)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 7(x8)
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 38
bclr x17, x17, x16
li x9, 2415919060
c.ld x14, 0(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 25
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
sext.b x16, x14
csrrci x15, dcsr, 3
fnmadd.d f19, f19, f15, f16, rdn
csrrs x19, fflags, x0
li x9, 2415919060
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x20, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x19, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
and x14, x19, x14
fle.d x19, f13, f13
csrrs x15, fflags, x0
li x11, 2415919034
c.ld x14, 16(x11)
fle.d x20, f13, f19
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.slli x13, 60
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f13, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.l f20, x18, rmm
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x18, x13
c.add x14, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x18
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f14, f20, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x17, 262144
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sllw x17, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f16, f14, f19
csrrs x16, fflags, x0
li x12, 2415919071
amoadd.d.aqrl x20, x17, (x12)
li x8, 2415919045
amominu.w.aqrl x13, x17, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x20, x14, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
bext x16, x13, x14
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 54
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x18, x15
c.li x13, 8
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
maxu x20, x15, x19
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 10(x8)
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x12)
srlw x18, x18, x18
and x17, x15, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x13, x18, -806
fence.i
bexti x18, x16, 54
fcvt.l.d x17, f16, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f18, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.s x16, f14, f20
csrrs x15, fflags, x0
andi x17, x17, 1356
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x14, x14, -1050
c.lui x19, 0x14
and x14, x16, x13
fence iorw, ow
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x20, (x11)
fmax.d f18, f14, f16
csrrs x17, fflags, x0
fli.d f19, 0.3125
csrrs x18, fflags, x0
minu x20, x15, x16
mul x13, x16, x13
zext.h x13, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
slli.uw x19, x15, 51
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x14, -17
maxu x16, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x14, x17, 37
c.addw x13, x14
add x16, x19, x15
sh1add x15, x17, x20
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 1(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f14, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x15, x13
cpopw x19, x18
fcvt.s.w f18, x19, rtz
csrrs x15, fflags, x0
fmadd.d f18, f16, f15, f20, dyn
csrrs x20, fflags, x0
slli.uw x14, x14, 23
c.subw x14, x14
fclass.s x15, f15
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, -24
and x19, x18, x16
li x18, 4
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x20, frm, x18
slli.uw x18, x14, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
li x12, 2415919061
amoor.d.aqrl x14, x19, (x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x17, x13
fence.i
fmsub.d f18, f19, f13, f18, dyn
csrrs x20, fflags, x0
li x10, 2415919043
amomax.w.aq x20, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.h x17, x14
c.xor x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f15, f17, f18
csrrs x14, fflags, x0
or x20, x18, x18
li x10, 2415919050
c.lw x14, 8(x10)
fcvt.s.lu f16, x17, rup
csrrs x19, fflags, x0
feq.d x15, f19, f19
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 1(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x20, x17, x20
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x19, fflags, x0
c.addi16sp sp, 16
fsub.d f19, f13, f14, dyn
csrrs x16, fflags, x0
srai x13, x18, 57
fclass.d x15, f18
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, dyn
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2893850188 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
fli.s f19, 1.5
csrrs x15, fflags, x0
fmul.s f18, f15, f17, rup
csrrs x19, fflags, x0
fence.i
li x8, 2415919059
lb x17, 14(x8)
fence ior, orw
fminm.s f15, f15, f16
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x20, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 51
slliw x18, x16, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.s f14, f14
csrrs x17, fflags, x0
li x12, 2415919068
amomin.d x20, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f19, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x13, 26
c.ebreak
divuw x13, x15, x14
fcvt.d.s f16, f13
csrrs x20, fflags, x0
c.srli x15, 5
li x9, 2415919067
lhu x13, 1(x9)
c.addi16sp sp, 16
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x19, x14
li x11, 2415919060
fsw f13, 1(x11)
csrrs x17, fflags, x0
li x10, 2415919039
fsd f19, 2(x10)
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x18, 17
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x15, x16, x14
li x12, 2415919059
sd x13, 16(x12)
fadd.s f14, f14, f20, dyn
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x15, x15
feq.s x17, f13, f20
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2773002070 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 495004907 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f19, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
xori x16, x20, 530
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.wu.s x17, f13, rmm
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
bexti x16, x18, 50
div x20, x14, x18
c.sub x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, dyn
csrrs x16, fflags, x0
sh3add x15, x14, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x14, x13, x16
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 14(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x16, (x10)
c.nop
sll x15, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f19, f13, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bset x19, x20, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x14, fflags, x0
sra x15, x15, x18
bset x20, x16, x17
xori x17, x16, -1983
feq.d x20, f16, f16
csrrs x19, fflags, x0
minu x18, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi x20, 5
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x15, x15, -738
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 41
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919050
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x18, (x9)
c.and x14, x14
li x8, 2415919046
lw x18, 14(x8)
fcvt.s.w f13, x20, rdn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
add x19, x13, x15
fmin.d f20, f16, f15
csrrs x19, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 2(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x16, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x20, x17, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x19, x20, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 29
slti x17, x16, 1564
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f19, f16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
sh1add.uw x20, x13, x13
fmv.x.d x13, f20
csrrs x14, fflags, x0
fence.i
li x9, 2415919035
amomax.d.aq x18, x18, (x9)
li x10, 2415919071
sb x14, 9(x10)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 9(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x13, fflags, x0
fmv.d.x f19, x19
csrrs x14, fflags, x0
rem x18, x19, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x20, x17
maxu x13, x13, x16
fcvt.s.l f19, x19, dyn
csrrs x16, fflags, x0
fminm.s f16, f14, f16
csrrs x20, fflags, x0
li x12, 2415919067
flw f20, 10(x12)
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmax.d f18, f13, f20
csrrs x14, fflags, x0
fdiv.d f14, f19, f14, rup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x15, x18, x19
sraw x15, x13, x14
fcvt.lu.d x15, f13, rmm
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0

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