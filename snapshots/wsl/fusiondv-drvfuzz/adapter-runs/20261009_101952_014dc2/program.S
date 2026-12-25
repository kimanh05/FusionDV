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
li x13, 0xb88ac1572480e848
li x14, 0xa73a66f5c6982f0
li x15, 0x4a4e41aaafb4abeb
li x16, 0xb5be6e23610ec227
li x17, 0xbf6c715da7d0fa67
li x18, 0xab59bad9f9487e5c
li x19, 0xdfd8773fdd0afea8
li x20, 0x31ffb880ee14487c
li x8, 0x2e0e80b07c9bb8d9
fmv.d.x f13, x8
li x8, 0xc0caeb54946ed6fc
fmv.d.x f14, x8
li x8, 0x561d195a539a5465
fmv.d.x f15, x8
li x8, 0x266a792a284a42ba
fmv.d.x f16, x8
li x8, 0x7d810a374f8be935
fmv.d.x f17, x8
li x8, 0xaa1f1c76d9804f8
fmv.d.x f18, x8
li x8, 0x96fb96dd5c4b7f4
fmv.d.x f19, x8
li x8, 0xf4059d813228cea3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc0466f97a4e35248
sd x10, 0(x9)
li x10, 0x72c486c3ef8ba709
sd x10, 8(x9)
li x10, 0xfaa6b77c2c6e8aab
sd x10, 16(x9)
li x10, 0x3513f62bc603fdf7
sd x10, 24(x9)
li x10, 0x91cbe8498ddc7c08
sd x10, 32(x9)
li x10, 0xfe19f50149082e36
sd x10, 40(x9)
li x10, 0x5ddd831f2815f787
sd x10, 48(x9)
li x10, 0xf69d35c2cb3744d5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x18, x17, (x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 28
fence ior, ir
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x13, x15
c.nop
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rmm
csrrs x18, fflags, x0
fnmsub.d f17, f17, f16, f15, dyn
csrrs x20, fflags, x0
li x11, 2415919055
amoadd.d.aq x20, x18, (x11)
fmaxm.s f13, f14, f16
csrrs x15, fflags, x0
fmsub.d f17, f19, f16, f20, rup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x20
fdiv.d f13, f16, f14, rup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f16, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraiw x18, x17, 10
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919039
amoadd.w.rl x20, x16, (x8)
bext x14, x16, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
xor x17, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
srlw x14, x20, x18
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
and x16, x18, x15
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 2(x10)
fminm.d f14, f20, f13
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sll x16, x16, x15
fadd.s f13, f20, f18, rmm
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x14, f14, f18
csrrs x19, fflags, x0
c.addi16sp sp, 16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x15
sext.b x13, x14
fsgnj.d f20, f19, f20
csrrs x14, fflags, x0
fcvt.w.s x19, f13, rtz
csrrs x14, fflags, x0
max x18, x20, x20
fclass.d x15, f14
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919065
c.sd x15, 16(x9)
fclass.s x14, f16
csrrs x14, fflags, x0
c.addiw x15, -15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 27
xor x14, x18, x20
fsub.d f20, f20, f20, rtz
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
binvi x18, x18, 49
li x9, 2415919064
lbu x18, 15(x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x18, 21
fli.s f14, 0.375
csrrs x16, fflags, x0
li x19, 2215534962548303385
csrrw x15, dscratch1, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x18, x13, x18
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 3(x9)
li x12, 2415919039
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x15, (x12)
fltq.s x17, f13, f13
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x18, x19, x16
fminm.s f16, f19, f18
csrrs x13, fflags, x0
c.xor x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fsqrt.d f18, f20, rne
csrrs x13, fflags, x0
fence.i
fence.i
c.srai x14, 22
slli.uw x16, x20, 12
fsgnjn.s f15, f18, f15
csrrs x14, fflags, x0
fcvt.w.d x15, f15, dyn
csrrs x15, fflags, x0
c.lui x17, 0xffff7
fence iow, iow
subw x13, x18, x14
li x11, 2415919041
li x15, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x16, (x11)
bclri x20, x14, 31
li x12, 2415919060
amomin.w x13, x20, (x12)
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x18
and x15, x20, x17
fence.i
li x12, 2415919032
fsw f14, 10(x12)
csrrs x17, fflags, x0
fli.s f20, 8.0
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
slliw x15, x14, 24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8411838050027300361 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 12376962596258233 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f13, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x18, f19, f20
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sext.b x15, x15
li x12, 2415919046
amomin.w x15, x15, (x12)
ori x20, x15, 832
sh2add.uw x14, x20, x13
li x12, 2415919068
lhu x17, 8(x12)
sext.b x17, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x19, x16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x8)
ori x13, x14, 900
li x2, 2415919063
c.swsp x20, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sraw x14, x19, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x15, x20
fadd.s f19, f16, f16, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
fltq.s x16, f18, f18
csrrs x20, fflags, x0
c.srai x15, 22
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x15
rem x16, x20, x18
fcvt.d.wu f19, x13
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x17, x14
fcvtmod.w.d x17, f16, rtz
csrrs x18, fflags, x0
fltq.d x13, f18, f13
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x13, (x9)
li x10, 2415919053
c.lw x15, 16(x10)
fsgnjn.d f18, f17, f19
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x16, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x19, x16, x16
c.addi16sp sp, 16
sh3add x16, x17, x19
fmsub.s f15, f14, f20, f15, dyn
csrrs x13, fflags, x0
mulw x17, x18, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f15, f13, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919036
li x16, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x15, (x9)
fnmadd.s f15, f13, f14, f20, dyn
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x15
fli.d f14, 0.375
csrrs x16, fflags, x0
li x9, 2415919064
li x15, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x18, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fadd.d f20, f13, f13, rup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x19, -1726
div x16, x18, x13
fcvt.s.w f20, x18, rup
csrrs x13, fflags, x0
c.srli x14, 48
li x10, 2415919057
amominu.d.aqrl x16, x18, (x10)
sraw x14, x19, x16
fsub.s f17, f18, f15, rdn
csrrs x16, fflags, x0
c.addiw x15, 15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 34
sra x18, x15, x17
fence i, ow
fence.i
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 6(x9)
fcvt.wu.s x19, f18, dyn
csrrs x19, fflags, x0
c.srai x15, 28
li x11, 2415919071
amomax.d.rl x19, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltiu x19, x19, 1241
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x20, fflags, x0
li x10, 2415919065
lw x15, 3(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x20, x14, -347
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, 90
li x13, 0 # SDModel boundary_value: integer boundary operand
minu x14, x13, x16
c.or x15, x14
fleq.d x15, f13, f16
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x17, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x15, fflags, x0
c.li x17, 24
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 2(x8)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x9)
sub x15, x19, x16
li x2, 2415919059
c.lwsp x15, 0(sp)
fmul.s f17, f13, f17, dyn
csrrs x13, fflags, x0
rem x16, x17, x13
fround.d f15, f17, rne
csrrs x15, fflags, x0
fltq.s x16, f14, f18
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 16(x9)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 4(sp)
li x11, 2415919041
li x18, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x15, (x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
binv x13, x20, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x17, x20
slli.uw x14, x20, 9
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, dyn
csrrs x20, fflags, x0
li x11, 2415919061
lhu x17, 16(x11)
fcvt.s.lu f15, x20, dyn
csrrs x13, fflags, x0
fence w, w
froundnx.d f17, f14, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 12(x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, dyn
csrrs x16, fflags, x0
li x12, 2415919055
lb x18, 0(x12)
fcvt.l.s x16, f17, rne
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rdn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x15, (x8)
minu x15, x18, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x15, x14, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
subw x13, x15, x17
andi x14, x17, 497
li x9, 2415919072
c.lw x15, 12(x9)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x13, x16, -1232
fmv.x.w x13, f14
csrrs x15, fflags, x0
remuw x17, x15, x13
c.li x17, 9
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.s f19, f17, f15, rne
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x17, x14, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x19, x17, x19
li x8, 2415919064
lh x17, 10(x8)
c.subw x13, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x14, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x13, x20, x18
li x12, 2415919051
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x15, (x12)
fmsub.s f18, f17, f19, f15, rne
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x20, x18
li x12, 2415919045
li x15, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x16, (x12)
cpop x19, x16
fsqrt.d f19, f17, rtz
csrrs x17, fflags, x0
li x11, 2415919042
amomin.w x20, x18, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x13, x17, (x10)
divu x14, x20, x20
fence.tso
divw x13, x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.d f15, f13, f15
csrrs x13, fflags, x0
fadd.s f18, f18, f14, rtz
csrrs x18, fflags, x0
fli.d f14, 0x1.0p-16
csrrs x14, fflags, x0
ctz x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x14, x19
li x8, 2415919061
amoand.d.rl x18, x18, (x8)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 12(x10)
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x17
feq.s x20, f13, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f18, f18, f16, f15, rne
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2817121307 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 821266509 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f20, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
subw x13, x14, x18
fleq.s x13, f14, f14
csrrs x14, fflags, x0
c.lui x17, 0x9
li x12, 2415919049
sh x14, 10(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
rem x13, x18, x15
li x2, 2415919040
c.ldsp x19, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1738073862 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
bseti x19, x18, 61
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slti x17, x20, -115
fli.d f18, 0.75
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x20, x13, 505
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 4(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919040
amomin.w.aqrl x20, x15, (x10)
fcvt.w.d x19, f17, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -6261485940557139820 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x20, -15
sh2add.uw x19, x15, x18
fmin.s f13, f13, f13
csrrs x20, fflags, x0
fence iorw, r
froundnx.s f20, f18, rne
csrrs x15, fflags, x0
xori x17, x13, -638
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x16, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f14, f13, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltu x20, x19, x14
sext.h x19, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
ctzw x15, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
and x15, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f16, f17, f13
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x20, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.s f15, f16
csrrs x17, fflags, x0
li x12, 2415919051
lhu x17, 3(x12)
li x11, 2415919049
amoadd.w.aq x13, x14, (x11)
li x11, 2415919042
amomaxu.w x16, x18, (x11)
fli.d f16, 0.625
csrrs x17, fflags, x0
li x8, 2415919046
sw x19, 10(x8)
li x11, 2415919050
lbu x18, 13(x11)
fence ow, rw
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x15, x19, (x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x13, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f18, f16, f14, f20, rmm
csrrs x19, fflags, x0
fsgnjn.d f18, f17, f14
csrrs x14, fflags, x0
fsgnjn.s f17, f18, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x13, x20, (x8)
fdiv.d f20, f17, f14, dyn
csrrs x20, fflags, x0
binvi x19, x19, 43
sh2add.uw x13, x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x17, x20, x20
c.li x18, 27
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 44
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
minu x15, x18, x14
c.slli x13, 32
remw x15, x19, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x18, x13, (x11)
feq.d x17, f16, f15
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x14, x19
andi x17, x20, 1556
fcvt.l.s x17, f19, dyn
csrrs x15, fflags, x0
xori x18, x13, -1256
bexti x18, x13, 19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f19, f17, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f17, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh2add.uw x14, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f13, f14, f17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919062
fsd f15, 3(x10)
csrrs x15, fflags, x0
li x8, 2415919059
c.ld x15, 8(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 18
mul x14, x20, x17
flt.d x20, f20, f14
csrrs x17, fflags, x0
and x19, x20, x13
c.addw x14, x14
sltiu x17, x17, 1161
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.d f17, f16, f16
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x19
binv x15, x20, x19
fdiv.s f13, f20, f19, rup
csrrs x20, fflags, x0
fleq.d x18, f13, f19
csrrs x14, fflags, x0
sh2add x20, x19, x18
li x2, 2415919046
c.ldsp x15, 0(sp)
fence.i
fmin.d f20, f17, f16
csrrs x17, fflags, x0
binvi x16, x16, 39
li x12, 2415919036
amoxor.w.rl x14, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x16, f15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x17, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x13, 2
li x17, 1 # SDModel boundary_value: integer boundary operand
bclri x18, x17, 34
fence.i
cpop x14, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x17, x18, x17
csrrci x19, dscratch0, 22
fcvt.s.wu f20, x14, dyn
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bset x14, x13, x20
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x15
csrrwi x18, time, 11
slli.uw x14, x15, 9
li x15, 1 # SDModel boundary_value: integer boundary operand
slli x13, x15, 61
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 0(x11)
csrrs x15, fflags, x0
fsub.s f17, f13, f17, dyn
csrrs x18, fflags, x0
li x10, 2415919046
amominu.w.aq x13, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f14, 0.875
csrrs x13, fflags, x0
li x12, 2415919067
amoadd.w x17, x19, (x12)
fli.s f13, 0x1.0p-15
csrrs x16, fflags, x0
addw x19, x20, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x18, (x10)
li x10, 2415919064
sd x18, 15(x10)
div x14, x20, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x19, x13
xor x16, x14, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x20
csrrs x16, fflags, x0
fsgnjx.d f15, f20, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.s x14, f14, f17
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x15, x18, (x12)
fltq.d x14, f20, f18
csrrs x16, fflags, x0
li x8, 2415919034
amoor.d x16, x17, (x8)
fleq.s x18, f18, f13
csrrs x18, fflags, x0
li x9, 2415919067
lhu x20, 4(x9)
li x11, 2415919054
lw x13, 14(x11)
li x10, 2415919037
sd x17, 8(x10)
srai x17, x20, 7
li x8, 2415919044
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x20, (x8)
li x8, 2415919033
c.sw x13, 12(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x13, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x20
and x13, x14, x18
xor x19, x17, x14
li x9, 2415919062
amomaxu.w.aqrl x20, x13, (x9)
fence.i
minu x15, x13, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 2
li x12, 2415919043
fld f13, 9(x12)
csrrs x13, fflags, x0
srliw x16, x16, 11
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 12(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x18
li x10, 2415919070
ld x17, 16(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x18, fflags, x0
fminm.d f18, f15, f13
csrrs x20, fflags, x0
li x8, 2415919041
amoswap.w.aq x17, x19, (x8)
fleq.d x20, f16, f17
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x16, x20, (x10)
sllw x20, x17, x14
fdiv.d f18, f20, f16, dyn
csrrs x16, fflags, x0
feq.d x18, f14, f13
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x16, x19, -1594
cpop x16, x19
mulw x15, x17, x19
fround.d f14, f13, rup
csrrs x20, fflags, x0
fleq.s x15, f16, f14
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x16, x19, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x20, x19, (x12)
li x12, 2415919040
amoand.w.aq x18, x16, (x12)
lui x18, 430080
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 10(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x20
bclri x19, x18, 46
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x14, x15, 44
c.and x13, x13
addw x17, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x13, 1267
c.srli x15, 37
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x19, x18, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f13, f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.lu f13, x18, rmm
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x14, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x17
fence.i
ctz x18, x16
fmadd.s f20, f16, f17, f20, dyn
csrrs x17, fflags, x0
mulhsu x14, x20, x15
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x18, f15
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slt x18, x18, x15
fence or, io
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x13, x18
sh2add x17, x14, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f20, f19, f19, f17, rtz
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x12)
max x13, x16, x14
li x8, 2415919047
amomin.d x16, x17, (x8)
mulhsu x20, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 1(x9)
csrrs x16, fflags, x0
csrrwi x17, instret, 1
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x17, x16, x19
c.mv x17, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fmaxm.d f13, f20, f16
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f17, f13, f15, f16, rmm
csrrs x19, fflags, x0
fnmadd.s f14, f17, f20, f14, rtz
csrrs x14, fflags, x0
rem x16, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f14, f18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f20, f15, f14
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x13, x15, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x14, x16
fmin.d f13, f13, f14
csrrs x14, fflags, x0
and x13, x16, x16
lui x17, 827392
fnmsub.s f19, f18, f17, f15, dyn
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x14, x16, x18
fcvt.s.wu f14, x20, rne
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x17, -6
li x15, -1 # SDModel boundary_value: integer boundary operand
max x18, x15, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.andi x13, 8
li x2, 2415919062
c.ldsp x15, 8(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, -21
li x20, 0 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x18, x13, x20
fminm.d f18, f18, f18
csrrs x15, fflags, x0
c.slli x18, 54
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
bexti x14, x15, 59
li x10, 2415919048
ld x20, 10(x10)
slti x20, x17, -1177
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, -1085
mulhu x16, x13, x19
slliw x16, x17, 17
sllw x17, x20, x20
li x11, 2415919040
amoswap.d.rl x19, x19, (x11)
fence.i
c.add x20, x14
fcvt.d.lu f17, x16, rtz
csrrs x18, fflags, x0
ctzw x20, x19
li x12, 2415919061
lw x18, 1(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f14, f17, f19
csrrs x15, fflags, x0
binv x18, x16, x15
fence.tso
slli.uw x16, x14, 25
ori x17, x16, -1161
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x17, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
addiw x18, x17, -1354
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 15(x11)
csrrs x13, fflags, x0
fnmsub.d f13, f16, f13, f14, rtz
csrrs x14, fflags, x0
max x16, x19, x20
fcvtmod.w.d x14, f17, rtz
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x9)
c.slli x18, 52
divuw x13, x20, x19
fmadd.d f19, f19, f16, f19, rup
csrrs x17, fflags, x0
fltq.s x17, f19, f19
csrrs x20, fflags, x0
or x19, x18, x15
c.nop
binvi x18, x16, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 9(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x14, x17, (x10)
bseti x18, x17, 60
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x20, x15, (x12)
fence.i
li x11, 2415919053
amomax.w.aq x17, x18, (x11)
fsgnj.d f18, f15, f20
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f13, f15, f18, dyn
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 30
div x13, x13, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x16, x13, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x19, x20, (x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x15, x14
li x8, 2415919060
lh x17, 10(x8)
remw x15, x18, x13
c.srai x13, 48
fsub.s f17, f19, f14, rtz
csrrs x18, fflags, x0
c.nop
fsgnjn.s f17, f18, f18
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x20, x18, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x13
fadd.d f20, f20, f16, rup
csrrs x13, fflags, x0
c.nop
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x18, x17, (x11)
fsgnjn.d f15, f17, f15
csrrs x20, fflags, x0
binv x19, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x19, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x15, x20
fmadd.s f18, f20, f15, f15, rtz
csrrs x13, fflags, x0
bext x16, x15, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x15
fminm.s f19, f15, f20
csrrs x20, fflags, x0
sh3add x16, x17, x16
csrrwi x20, mcause, 19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
li x9, 2415919070
amomax.w x16, x20, (x9)
fminm.d f20, f14, f17
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x16, x20, -1611
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x16, x18, 11
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919068
amoswap.w.aqrl x13, x20, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
bset x18, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
cpop x19, x17
zext.h x15, x20
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x12)
li x10, 2415919066
lb x16, 14(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x16, x19, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x20, (x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x13, x13
fnmadd.d f20, f15, f18, f15, rtz
csrrs x15, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clz x15, x18
fmv.x.w x18, f16
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x17, x19, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x14
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x17, x19, 48
zext.h x13, x20
ctzw x20, x13
li x9, 2415919067
fld f13, 13(x9)
csrrs x15, fflags, x0
sh2add.uw x18, x13, x14
addiw x13, x20, -529
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x20
fcvt.wu.d x20, f14, rdn
csrrs x18, fflags, x0
mulw x14, x19, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x16, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slti x16, x13, 1368
fnmadd.s f20, f18, f14, f18, rmm
csrrs x20, fflags, x0
li x12, 2415919059
amoor.d.rl x18, x20, (x12)
fcvt.lu.d x17, f16, rdn
csrrs x15, fflags, x0
ctz x17, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x13, fflags, x0
addw x17, x13, x14
fsub.d f19, f13, f17, rmm
csrrs x18, fflags, x0
fence.tso
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x9)
srli x14, x18, 50
fltq.d x17, f19, f20
csrrs x14, fflags, x0
lui x19, 106496
fence.tso
li x9, 2415919052
lh x14, 16(x9)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x18
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x19, x18, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
bseti x19, x18, 32
c.addi16sp sp, 16
li x16, 0 # SDModel boundary_value: integer boundary operand
xori x18, x16, -1936
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x18
c.nop
c.li x17, 15
addi x18, x18, 659
fmv.d.x f17, x18
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x14, x16
fmul.s f15, f15, f15, rdn
csrrs x13, fflags, x0
sllw x15, x15, x14
fsgnjx.d f20, f14, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f19, f18, f14, f18, rtz
csrrs x13, fflags, x0
fmin.d f16, f15, f17
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x14, 63
li x2, 2415919038
c.lwsp x18, 4(sp)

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