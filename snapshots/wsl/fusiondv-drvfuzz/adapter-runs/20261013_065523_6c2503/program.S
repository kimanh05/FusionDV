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
li x13, 0xd82e796ae05220d8
li x14, 0xb1c92c88389b6de5
li x15, 0xcdc03cebc85a3455
li x16, 0x45bfdfca0bfc243d
li x17, 0x8239b9bb4fe5f003
li x18, 0x403769ce5361710c
li x19, 0x110049d8ecfbba3b
li x20, 0x3c93dc02442b5239
li x8, 0x9b484719b433b43f
fmv.d.x f13, x8
li x8, 0x37faf6f1a8394b15
fmv.d.x f14, x8
li x8, 0xed28dd44e104256
fmv.d.x f15, x8
li x8, 0x776a4c09b4d98859
fmv.d.x f16, x8
li x8, 0x759f15c47cea84d3
fmv.d.x f17, x8
li x8, 0xe113dfbbd7495684
fmv.d.x f18, x8
li x8, 0xd3706eef877ec6e1
fmv.d.x f19, x8
li x8, 0x4d958e7bd02f36d5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2c157882d208c808
sd x10, 0(x9)
li x10, 0x3c452f553947131a
sd x10, 8(x9)
li x10, 0xa1d8e28353a50da6
sd x10, 16(x9)
li x10, 0x435e44b1a0dc4a72
sd x10, 24(x9)
li x10, 0x61f2c84674af1de2
sd x10, 32(x9)
li x10, 0x7d686b9ff8d060b9
sd x10, 40(x9)
li x10, 0x82025611bd5b47f7
sd x10, 48(x9)
li x10, 0x868868aaa937fd1f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8068427262884219006 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2180584907318104810 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
clzw x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f20, f20, f20, rne
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f18, f20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x17, 0xfffe3
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x14, x14, x19
c.nop
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x13, x14
fleq.d x16, f15, f18
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x20, x13, x16
fmadd.d f13, f19, f19, f16, rtz
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x14
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 9(x9)
fence or, w
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x18, 22
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f20, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x17
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 2(x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x20, x20
fence r, irw
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 3
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x17, x15, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 0(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binv x19, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x13, x15, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, rne
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x14, x19, 27
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f14, f16, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x15, x15, 54
fadd.d f14, f15, f15, dyn
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x16, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x16, (x8)
c.li x15, -19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x16, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x13
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1799239726 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2080906315 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x18, 1414
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x13, x18, 1448
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x14, x18, 3
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f13, f14, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x14, -1147
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x9)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 12(x12)
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 3(x11)
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x16, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x19, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x19, 60
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x20
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x19, x13, (x9)
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 12(x9)
csrrs x16, fflags, x0
fltq.d x19, f13, f19
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 15(x9)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 15(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x14, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 11(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x15, x14
li x11, 2415919048
li x13, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x15, x17
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 0(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x20, x15, -1861
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x17, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x17, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x15
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
maxu x17, x17, x13
csrrci x20, mtval2, 12
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x18, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x15, x13, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
xori x13, x16, 1616
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x14, x13, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 60
fmaxm.s f16, f14, f20
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 3(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x18, x17, -1786
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x20, x15
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 3(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x20, x15, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x16, 336
fminm.s f14, f14, f16
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x17, x16, (x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x20, (x9)
fleq.s x18, f14, f20
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x15, 33
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, -1805
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 6(x9)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 12(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x20, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 14(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x16, x16, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x18, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x17
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f18, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence o, r
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 7(x12)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 6(x9)
csrrs x20, fflags, x0
li x20, 2825118074579051716
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x19, dpc, x20
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 4(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f16, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x13, x16, (x10)
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x18, 688128
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x14, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
max x20, x17, x13
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 6(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
or x19, x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x16, x18, x13
li x11, 2415919040
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x20, (x11)
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fmin.s f16, f16, f16
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x14, x20
fltq.s x19, f14, f19
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x14, x16, (x12)
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x11)
fli.s f19, 2.0
csrrs x16, fflags, x0
fminm.d f18, f13, f13
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.h x14, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f17, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 0(x9)
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x16, 57
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x13, x19, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 4(x12)
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x18, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x13, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x13, (x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, dyn
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 5(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x20, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fmaxm.d f20, f14, f15
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, 10
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x16, x18
fsgnj.s f16, f19, f19
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x16, x19, 1166
fence.tso
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x20, x17, (x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x17, x20, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x20, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
max x20, x18, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x16, x19, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x16, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f18, f16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x14, x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x17, x13, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
slti x17, x15, 975
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x17, x18
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x13
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, rup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x20, x15, -107
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x18, x16, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x14, x20, (x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x19, -1211
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 5
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.h x16, x13
c.ebreak
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x8)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x17, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 13(x11)
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f16, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x18, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x13, x17, -228
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x14, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x13, 14
fminm.s f20, f18, f19
csrrs x14, fflags, x0
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 15(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x18, -303
fltq.d x19, f17, f19
csrrs x16, fflags, x0
fmin.d f18, f14, f14
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x19, 26
li x8, 2415919052
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x17, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
max x15, x14, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 0(x12)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f20, f16, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x20, (x8)
li x17, 1124770120
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x17, dcsr, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srai x18, x14, 47
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rdn
csrrs x13, fflags, x0
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x16, x13, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x19, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x17, (x10)
c.lui x17, 0x3
fmaxm.s f15, f15, f17
csrrs x20, fflags, x0
c.ebreak
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
bset x13, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x13, x13
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x17, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x16, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x17, x16
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 15(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x16, x15, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x19, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f15, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srai x13, x14, 59
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f17, f18, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
or x18, x15, x20
li x10, 2415919042
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x18, (x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 55
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x17, x16, 60
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x19
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 12(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x17, x20, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
slli.uw x16, x18, 54
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x20, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x20, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x16, -19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x19, x20, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x15, x19
fleq.d x18, f15, f20
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x15, x17, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add x15, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x15, x20
c.lui x20, 0xfffeb
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
fleq.s x19, f19, f20
csrrs x19, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x13, x20
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f13, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x17, 47
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x16, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x15, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
add x14, x16, x17
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f19, f17, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 6
fmaxm.d f15, f19, f15
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x13
li x9, 2415919067
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919041
li x19, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x14, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 11
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x18, x17, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
cpop x20, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 62
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x14, x20, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x15
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 4(x12)
csrrs x13, fflags, x0
li x15, -6718023589787975433
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x16, mscratch, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x17, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f18, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x17, x18, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, 14
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, rtz
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 23
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x17, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
add x18, x14, x17
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x13, x17, (x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srli x16, x14, 36
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f13, f14, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x9)
fltq.d x15, f17, f13
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1033554490114228426 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 16(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
fminm.d f15, f14, f15
csrrs x16, fflags, x0
csrrsi x16, mcause, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f18, f17, f16, f16, dyn
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x20, x14
fminm.s f20, f13, f16
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 2(x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x17, x20, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
zext.h x13, x17
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 4(x8)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x15, dyn
csrrs x13, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 11(x12)
fminm.s f16, f13, f19
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x13, mtval, 11
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x17, -22
fminm.d f14, f15, f20
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x16, x18, 11
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, dyn
csrrs x18, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 13(x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x18, x20, 1917
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f15, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x20, (x9)
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 7(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x17, -1322
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x14, x19, x19
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f13, f13, f17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, rtz
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x13, x15, x18
fsub.s f16, f18, f18, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x14, x16, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
li x8, 2415919051
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x20, (x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x19, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x16, 52
fnmadd.d f19, f16, f14, f14, rne
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x17, x20
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 8(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x16, x13, x20
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 6(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x16
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x18, x16, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x20, x14, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x15, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x14, f19, f15
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
add x16, x18, x17
fdiv.s f20, f20, f20, rne
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
ctz x13, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x14, x17, (x11)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x17, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, -1512
li x15, 0 # SDModel boundary_value: integer boundary operand
max x14, x15, x17
li x11, 2415919066
li x19, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x20, (x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 0(x10)
csrrs x18, fflags, x0
fence.tso
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x15, x20, 482
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x14, x14, (x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
minu x19, x19, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x15, x20, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x14, x17
fmin.s f13, f20, f20
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x16, -2048
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x13, 20
lui x18, 487424
fsgnjn.d f17, f13, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, 1289
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x17, x16, (x12)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x12)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 9(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x13, fflags, x0
fleq.d x13, f13, f18
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 587233302 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 970403201 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x17, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, dyn
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x12, 2415919058
li x18, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x16, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x17, x18, -493
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x18, x17, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x14, x14
li x9, 2415919044
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x17, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
and x16, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x15, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x15, x18
fmsub.d f13, f19, f19, f14, dyn
csrrs x14, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 9(x8)
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x18
fltq.d x15, f19, f17
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
and x14, x19, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x17, 39
fence iow, orw
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x19, x20, (x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x16, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x13, 0xffff2
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x13, x17
c.lui x16, 0xffff0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x19, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x15, (x10)
fmaxm.s f16, f16, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bclr x15, x19, x17
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 4(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x15, x17
li x12, 2415919045
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x15, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x19, 1035
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 14(x11)
csrrs x13, fflags, x0
fsgnj.s f18, f15, f15
csrrs x13, fflags, x0
c.lui x15, 0x1b
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 59
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x16, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x14, (x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
fadd.d f17, f14, f14, rne
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x13, x16, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 6
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x19, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x15, x15, -115
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x20, 654
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x16, (x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x13
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x16, x13, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x13, x13, -251
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919041
li x15, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x19, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x19, x18, x16
csrrsi x14, mtval2, 14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x19, x14, (x10)
fsgnj.d f17, f18, f18
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x18, x17, 25
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 2(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
bset x14, x13, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x19, x15, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, -30
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x17, x16, 57
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x16
csrrwi x18, fflags, 4
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x19, 1107861188
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x18, dcsr, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, rup
csrrs x13, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x16, x13
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 6(x10)
csrrs x14, fflags, x0
csrrwi x15, frm, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x19, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x16
fminm.s f18, f18, f16
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, rdn
csrrs x19, fflags, x0
fminm.s f17, f18, f15
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f17, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x15, x13, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
min x20, x13, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x17, x20, -944
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 16(sp)
fdiv.s f17, f19, f19, rdn
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x13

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