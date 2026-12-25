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
li x13, 0xb38a7316a8b1b188
li x14, 0xa85348715ad42333
li x15, 0x420229d30bfa786
li x16, 0x575f50726278b852
li x17, 0x1e8dea610c6cf83d
li x18, 0xd9834633d55b4f3b
li x19, 0x6d5029192ac80243
li x20, 0x30aac0ee06e9e2e8
li x8, 0x81d4fddd393f5cdf
fmv.d.x f13, x8
li x8, 0xe9ed11e8c1f21bf6
fmv.d.x f14, x8
li x8, 0x38d7122c820ca566
fmv.d.x f15, x8
li x8, 0xf972e22dbd2bdeef
fmv.d.x f16, x8
li x8, 0x277aaf98bccc9ca4
fmv.d.x f17, x8
li x8, 0x60d380014b9edf1c
fmv.d.x f18, x8
li x8, 0x935eac74fab2596d
fmv.d.x f19, x8
li x8, 0x2dae1f03c1a162b9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x43b778fc4fa4c2e2
sd x10, 0(x9)
li x10, 0xf40e369d8d7e4881
sd x10, 8(x9)
li x10, 0xaac3cc497e3c9def
sd x10, 16(x9)
li x10, 0xdc8a1dcfbace2626
sd x10, 24(x9)
li x10, 0x60d5bc4048146f1e
sd x10, 32(x9)
li x10, 0x41d0f458dee6eff6
sd x10, 40(x9)
li x10, 0x31578a0d19b26780
sd x10, 48(x9)
li x10, 0x429f7cb36928103
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rtz
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x20, x13, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 12(x11)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 10(x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x18, x19, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x15, x20, (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f14, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f17, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x15, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f15, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 51
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x19, x18, 23
li x19, -1392393363262970711
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch1, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x17, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x14, x15, (x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
fence.tso
fsgnjx.s f16, f19, f19
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rne
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 27
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x16, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x18, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, -1345
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 2(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, 19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x13, 1360
fmadd.s f20, f20, f20, f16, dyn
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 16(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x19, f19, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f19, f13, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x15, x16, x14
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 4994323955698008951
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch1, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, rdn
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x16, x16, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x15, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x14, -106
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 5(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x17, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x13, x20, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x13, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x15, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rmm
csrrs x15, fflags, x0
fmaxm.s f16, f13, f14
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x17, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x14, x14, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x13, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x20, x17, 53
li x13, 0 # SDModel boundary_value: integer boundary operand
ctzw x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 21
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x20, x15, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x20, x19, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 12(x10)
csrrs x19, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 9(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 12(x12)
csrrs x14, fflags, x0
fminm.d f16, f20, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f13, f19, f19
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3019609035 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1430163167 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f16, 0.375
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x15, x17
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 9(x11)
li x11, 2415919059
li x17, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x20, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
minu x13, x16, x17
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x15, x20, 46
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x20, x16, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f16, f19, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f16, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x17, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 11(x10)
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
bset x15, x17, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x18, 16
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 4(x9)
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x16, x14, -1464
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x19, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x19, -1069
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f18, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x13, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, dyn
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x18, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x20, x14, (x11)
c.ebreak
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x13, (x12)
fmax.d f15, f14, f14
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
fli.s f18, 2.0
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f18, f20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x20, x17, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x14, 35
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x18, x17
fnmadd.s f17, f19, f19, f16, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f18, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f14, f15, f13
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rne
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f17, 0x1.0p-8
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 2(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f18, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x19, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x19, x17, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 8
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x13, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1876845010619313724 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4089581333655953496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f17, f18, f17
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x20, x15, 30
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
orc.b x13, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x19, 4
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x16, x17, 39
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x17, x19
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x13, x13
fmaxm.d f18, f14, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srlw x14, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 7(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
xori x13, x19, 1469
fence.i
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x11)
fltq.s x14, f20, f13
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x16, x17, 1039
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x15, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f15, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3908823934 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, dyn
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x18, x17
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x15, x14
fence ow, orw
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 3(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x18, x14
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f19, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x18, f16, f17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x15, f18, f15
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
fence.i
fnmadd.s f14, f14, f17, f17, dyn
csrrs x14, fflags, x0
li x12, 2415919065
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f20, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x20, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x19, x16, 50
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
min x19, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x20, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f19, -1.0
csrrs x18, fflags, x0
fmaxm.s f13, f17, f17
csrrs x18, fflags, x0
fminm.d f19, f17, f20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x16
lui x17, 438272
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sub x15, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x17, x17, (x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x18, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
li x8, 2415919049
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x15, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 612
fence.tso
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, dyn
csrrs x13, fflags, x0
fmaxm.s f19, f14, f16
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x15, x20, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
c.li x15, -19
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, 15
fmadd.d f18, f18, f18, f19, rdn
csrrs x19, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 7(x9)
fmaxm.d f14, f14, f15
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x14, x18, (x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x15, 223
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x17, -204
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f13, 0x1.0p-16
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x15, (x8)
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 15(x10)
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x19
fltq.d x19, f17, f14
csrrs x16, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x17, x19, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
fli.s f16, inf
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
cpop x15, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, dyn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919045
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x14, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919068
li x15, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x17, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x19, x16, -1764
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 16(x8)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x19
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 3(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.b x19, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 15
c.lui x16, 0xf
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x13, x19, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
ori x18, x19, 2017
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 9(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x14, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x18, x17
fleq.d x19, f17, f14
csrrs x15, fflags, x0
fleq.d x20, f17, f20
csrrs x17, fflags, x0
fltq.s x20, f15, f18
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x20, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x15, x18, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
minu x18, x19, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -29
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x14, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 10(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x16, x14, 33
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x14, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x13, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x20, x16, x13
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 1(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, dyn
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
bclr x17, x14, x15
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f13, f14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
minu x16, x14, x17
fence.tso
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x14, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 16(x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rtz
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x17, 4
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x17, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.h x15, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 0(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
binv x20, x14, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 21
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x16, x19, (x11)
li x9, 2415919066
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x18, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bext x15, x13, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 38
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x14, x14
fmaxm.s f18, f15, f14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 0(x10)
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x16, x16, x18
fence irw, io
li x8, 2415919036
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x18, (x8)
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919047
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x14, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x14, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x13, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 0(x11)
c.nop
li x8, 2415919048
li x18, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x13, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, rup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4058392621 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4101321662 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.lui x17, 0x6
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 13
fleq.d x16, f17, f15
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -9
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919069
li x17, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x19, x18, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x18, x20
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 6(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x20, x19, 12
li x8, 2415919035
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x16, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 11
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 4(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x20, -1238
li x17, -1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x17, 7
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 14(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x19
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.h x13, x18
fleq.s x18, f20, f18
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rmm
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x16, x13, (x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x20
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -18
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x16, x13, x19
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 6(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 16(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x13, -26
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f13, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x17, x18, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x19, x20, x18
fmaxm.d f14, f19, f19
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f17, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x13, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f20, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x20, x14, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 8(x12)
fminm.d f15, f13, f14
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x16, x14, (x11)
lui x20, 204800
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x18, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, dyn
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x18, x17, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
sub x14, x15, x18
lui x15, 192512
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
binv x20, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x10, 2415919035
li x13, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x19, (x10)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x14, x16, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x15, 1541
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x20, -716
li x13, -1 # SDModel boundary_value: integer boundary operand
add x17, x13, x17
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 7(x8)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 13(x8)
csrrs x17, fflags, x0
c.ebreak
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x16, x19, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x16, x13, 0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 39
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x17, x14, (x10)
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 5(x8)
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x20, x13, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x14, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x20, x13, 1424
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x18, x20, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x18, x19, 913
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x17, (x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -2035
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x14, x13, x19
fnmsub.s f14, f20, f15, f15, rdn
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x13, (x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x19, x19, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 1
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 8(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f19, f17, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sll x20, x16, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x15, x13, x13
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x15, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
slliw x18, x13, 21
li x14, -1 # SDModel boundary_value: integer boundary operand
max x13, x14, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rne
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x13, x13
fmul.d f13, f16, f16, rne
csrrs x14, fflags, x0
c.lui x14, 0x13
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 44
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 4(sp)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f16, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 8(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x17, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
or x18, x17, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 614
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, -8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 7(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x14, 135
c.lui x15, 0xc
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x16
li x13, -1 # SDModel boundary_value: integer boundary operand
add x15, x13, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x14, x19, (x8)
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x20, x20
li x19, 19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x15, fflags, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x16, x18, -18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x15, x19, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x15, x15, 1231
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 13(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
bexti x16, x16, 3
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 10(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x19, x13, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x17, (x10)
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 26
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x18, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x19, (x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x18, x19, 49
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binv x13, x20, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x20, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
bset x17, x16, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 8(x8)
fence.tso
fminm.d f17, f14, f14
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x15, x16, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
binv x14, x18, x17
fli.d f14, 8.0
csrrs x17, fflags, x0
fence.i
li x15, -2387156973618378810
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrc x14, instret, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x19, x18, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x17, x14, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x20, dyn
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x15, x17
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 15(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x17, (x12)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x17, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4585743554660890658 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -47825629551795710 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x20, (x10)
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x20
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 2(x8)
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 1(x12)
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 2(x8)
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f13, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add x14, x20, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x15, x16, (x9)
fsgnjn.s f14, f13, f13
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x16, x14, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x19, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x15
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 51
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x17, (x10)
c.nop
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x16
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, -6
feq.d x20, f16, f16
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 7
li x13, 0 # SDModel boundary_value: integer boundary operand
ctzw x20, x13
fltq.d x20, f15, f19
csrrs x13, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 11(x8)
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x18, fflags, x18
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 8(x10)
csrrs x13, fflags, x0
li x17, -9223372036854775791
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrs x13, mcause, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x19, x20, x18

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