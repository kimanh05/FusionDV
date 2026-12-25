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
li x13, 0xfb4c7803661a6e1d
li x14, 0xabbdf1207b1a3984
li x15, 0xda7ccfeca5d61f9
li x16, 0x89c974f274ce24b
li x17, 0x111dac64f15e345f
li x18, 0x8a4ea9db7bfaf2f7
li x19, 0xecc9ceebc1c2662c
li x20, 0x40cd02428dc5dc20
li x8, 0x5bbaabaaf097856c
fmv.d.x f13, x8
li x8, 0xc092c539a1499aa8
fmv.d.x f14, x8
li x8, 0x37a1c207cfff4f02
fmv.d.x f15, x8
li x8, 0x87222222da657aaa
fmv.d.x f16, x8
li x8, 0x5e8fb86c39766f74
fmv.d.x f17, x8
li x8, 0x4dabab8a55b40dfa
fmv.d.x f18, x8
li x8, 0x57936db4d9153c74
fmv.d.x f19, x8
li x8, 0xa45287f7f2a911f9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe446d8b452ee4ca5
sd x10, 0(x9)
li x10, 0xd4851f4b88f845e5
sd x10, 8(x9)
li x10, 0xc6636b269eae6966
sd x10, 16(x9)
li x10, 0x35aa5ea9e3e6d82f
sd x10, 24(x9)
li x10, 0x852f36ec86caafe2
sd x10, 32(x9)
li x10, 0x5ba597f206fbd0fe
sd x10, 40(x9)
li x10, 0xf370296925fe1008
sd x10, 48(x9)
li x10, 0xa8b907e4778f9cb3
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, -1 # SDModel boundary_value: integer boundary operand
cpop x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919063
lw x14, 15(x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x19
andi x20, x14, -409
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x13
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
cpop x14, x13
fminm.d f15, f15, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919061
amoxor.d.aqrl x15, x17, (x8)
orc.b x20, x16
c.li x17, 24
c.li x13, 24
flt.d x14, f17, f15
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -1
fltq.d x18, f13, f20
csrrs x14, fflags, x0
sra x16, x15, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f18, f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.mv x20, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 8
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x16
li x12, 2415919057
amominu.d.aq x15, x14, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x14, 40
fcvt.wu.d x13, f14, rtz
csrrs x14, fflags, x0
c.lui x14, 0x5
srli x14, x17, 51
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x17, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x19, (x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x18
fltq.d x19, f13, f14
csrrs x19, fflags, x0
fmv.x.d x19, f13
csrrs x13, fflags, x0
li x11, 2415919052
lwu x20, 1(x11)
c.or x13, x13
sh1add x17, x16, x19
c.and x13, x15
li x12, 2415919055
sd x15, 4(x12)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 7(x9)
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x14, (x10)
fcvt.d.s f19, f18
csrrs x20, fflags, x0
fcvt.l.s x16, f18, rup
csrrs x13, fflags, x0
c.addi16sp sp, 16
divw x15, x20, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x16
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srliw x20, x15, 6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
andi x19, x15, 776
slti x15, x16, 1229
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addi x15, x17, -729
fltq.s x20, f14, f16
csrrs x13, fflags, x0
csrrwi x18, mscratch, 2
fsqrt.d f14, f18, rmm
csrrs x18, fflags, x0
fence.i
li x12, 2415919040
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x14, (x12)
srliw x19, x20, 22
add.uw x13, x19, x16
rem x16, x20, x16
sra x13, x17, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
sllw x17, x17, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x15, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x14
fli.d f19, inf
csrrs x20, fflags, x0
fmv.d.x f14, x16
csrrs x16, fflags, x0
li x10, 2415919049
amoand.w.aqrl x13, x18, (x10)
sh2add x14, x15, x19
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x16
fcvt.d.lu f16, x17, dyn
csrrs x20, fflags, x0
fli.d f17, 2.0
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fcvt.d.l f14, x19, rup
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sraiw x16, x17, 13
slliw x13, x13, 24
zext.h x14, x18
froundnx.d f14, f17, rup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fmsub.s f17, f18, f15, f20, rup
csrrs x14, fflags, x0
fmaxm.s f14, f14, f13
csrrs x18, fflags, x0
fence.i
sll x17, x15, x18
sll x18, x18, x18
fcvt.s.l f17, x18, rdn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bext x17, x18, x14
fmv.w.x f20, x19
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fmaxm.s f17, f14, f19
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x13, -1643
fcvt.d.w f19, x13
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x16
fmv.d.x f20, x13
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 9(x8)
min x18, x13, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x15, x17
c.nop
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 39
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x14, 1
fclass.s x18, f17
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x15
xor x16, x15, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x15
c.andi x13, 31
li x10, 2415919061
amoswap.d.aq x18, x15, (x10)
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x15
li x8, 2415919066
lbu x16, 7(x8)
max x13, x13, x16
sub x16, x16, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x13, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x19, x20, -1121
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
bexti x19, x20, 48
li x9, 2415919047
amoadd.d.aq x13, x17, (x9)
maxu x17, x13, x18
sh1add x18, x15, x19
fsgnj.s f13, f13, f18
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
slli x14, x19, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 12(x12)
csrrs x20, fflags, x0
fmax.s f17, f16, f19
csrrs x16, fflags, x0
ctzw x14, x18
c.addw x14, x13
lui x13, 708608
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x18, x14, 1248
fmax.d f14, f18, f18
csrrs x19, fflags, x0
fsgnjx.d f13, f17, f13
csrrs x18, fflags, x0
fmaxm.s f17, f15, f13
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 20
c.lui x14, 0xfffec
cpop x16, x16
li x11, 2415919046
c.sw x14, 4(x11)
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x16, x15
fcvt.d.s f16, f18
csrrs x20, fflags, x0
csrrci x14, mcause, 10
li x12, 2415919047
li x19, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x13, (x12)
li x15, -7085114980209903070
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x15, time, x15
fence ow, o
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x18, x19
li x9, 2415919067
sb x15, 9(x9)
div x16, x15, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x14, x19
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x19, x17
fcvt.s.d f16, f17, rne
csrrs x14, fflags, x0
fmaxm.s f13, f13, f16
csrrs x16, fflags, x0
li x8, 2415919067
lb x15, 14(x8)
fmin.s f20, f16, f15
csrrs x15, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
remu x18, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f20, f15, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srai x14, x16, 20
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 14(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x14
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x17, 38
li x14, 0 # SDModel boundary_value: integer boundary operand
orc.b x13, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 52
li x17, 0 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x19
fnmsub.s f13, f19, f20, f14, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x18
xor x14, x14, x18
li x11, 2415919062
sh x15, 7(x11)
li x9, 2415919067
ld x18, 5(x9)
slt x20, x14, x15
c.and x14, x15
li x12, 2415919058
amoswap.d.aq x15, x18, (x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
bset x17, x17, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x17, (x10)
orc.b x16, x15
fmv.d.x f14, x14
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, dyn
csrrs x16, fflags, x0
fminm.d f16, f15, f15
csrrs x14, fflags, x0
divw x20, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f14, x15, dyn
csrrs x16, fflags, x0
fadd.s f15, f14, f13, dyn
csrrs x17, fflags, x0
fcvt.lu.s x15, f18, rmm
csrrs x14, fflags, x0
li x11, 2415919042
amomax.d.rl x19, x15, (x11)
fleq.s x17, f18, f20
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
fnmsub.d f18, f16, f16, f15, rmm
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919043
amomin.d.aq x16, x14, (x11)
fsgnj.s f17, f19, f15
csrrs x15, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 1(x12)
csrrs x18, fflags, x0
addw x18, x19, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x19, -1746
slti x14, x17, -1691
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 7
fcvt.s.lu f14, x17, dyn
csrrs x19, fflags, x0
max x18, x17, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 4
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -30
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x15, (x11)
clzw x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x13, x13, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x15, 443
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
slli.uw x18, x13, 56
fcvt.wu.d x20, f15, dyn
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x15
fclass.s x18, f16
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x20
fcvt.d.lu f14, x13, rne
csrrs x17, fflags, x0
fmax.s f18, f16, f16
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
minu x20, x18, x16
slli x18, x20, 39
slli.uw x19, x19, 49
li x9, 2415919056
c.sd x14, 16(x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
max x16, x20, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x19, 31
sraw x19, x19, x18
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x19, x20, (x10)
li x10, 2415919071
lwu x13, 9(x10)
li x15, -8582823739781988256
csrrw x18, dscratch0, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.w f19, x17, dyn
csrrs x19, fflags, x0
fnmsub.d f17, f18, f18, f17, rdn
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x19, x20
sh2add.uw x15, x17, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x16, x19, -561
fmadd.s f20, f14, f17, f14, rup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x16, -1304
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 0(x9)
csrrs x15, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -29
fmadd.s f13, f17, f17, f19, dyn
csrrs x13, fflags, x0
sub x15, x18, x19
li x8, 2415919059
amomin.d x13, x13, (x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 9
li x15, -1 # SDModel boundary_value: integer boundary operand
ctz x13, x15
bclri x17, x18, 29
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x19, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x20, 1
fminm.s f17, f15, f19
csrrs x14, fflags, x0
fcvt.w.d x13, f17, rne
csrrs x18, fflags, x0
orc.b x14, x18
fcvt.wu.s x16, f20, rne
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x19, x19, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, rne
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.w f17, x17
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x15, fflags, x0
li x10, 2415919069
fsd f15, 2(x10)
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 8(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 17
bexti x18, x16, 25
subw x14, x18, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x20, x13
c.add x19, x13
fltq.d x17, f14, f19
csrrs x13, fflags, x0
li x10, 2415919060
sd x20, 4(x10)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
fmax.d f13, f16, f17
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x16
slt x13, x14, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
bset x14, x18, x13
rem x16, x20, x20
bset x13, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.w f16, x14, dyn
csrrs x17, fflags, x0
mul x18, x18, x20
c.sub x15, x14
fle.s x16, f13, f14
csrrs x13, fflags, x0
mulhsu x16, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
binvi x13, x19, 5
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 8(x8)
csrrs x15, fflags, x0
li x2, 2415919071
c.swsp x14, 16(sp)
fleq.s x19, f13, f17
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.srai x13, 2
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919058
amoadd.d.rl x19, x16, (x9)
fle.d x14, f15, f19
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x13, 35
li x9, 2415919058
lhu x15, 4(x9)
fnmsub.s f18, f19, f15, f13, rmm
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x20, x16, x20
c.nop
fsub.d f13, f15, f15, rdn
csrrs x13, fflags, x0
clzw x17, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 16(x8)
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x18, x20, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x17, x18
li x9, 2415919065
lbu x14, 1(x9)
divw x13, x16, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x16, x13
fclass.d x18, f13
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x18, fflags, x0
fcvt.s.lu f15, x13, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sraiw x14, x13, 4
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 14(x11)
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x13
bclri x20, x13, 22
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
or x18, x15, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraw x19, x19, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x13
fcvt.s.lu f14, x13, rup
csrrs x16, fflags, x0
li x10, 2415919061
flw f15, 3(x10)
csrrs x19, fflags, x0
bext x18, x15, x13
maxu x18, x17, x15
cpop x14, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divw x14, x20, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x18, x17, -621
fminm.d f19, f13, f18
csrrs x20, fflags, x0
li x11, 2415919070
fsw f18, 2(x11)
csrrs x18, fflags, x0
sh3add x20, x16, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x13, -25
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x18, 31
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x19, rne
csrrs x18, fflags, x0
fli.s f16, nan
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x17, x14, x19
srli x14, x19, 63
fmaxm.d f17, f13, f13
csrrs x15, fflags, x0
li x11, 2415919050
c.ld x13, 16(x11)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f16, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f13, x17, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x13, (x9)
addiw x15, x15, -797
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x13, x15, (x8)
div x16, x14, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x16, x17, x15
sll x18, x13, x19
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x20, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x20, f15, f14
csrrs x20, fflags, x0
fle.s x14, f17, f18
csrrs x19, fflags, x0
fcvt.s.wu f15, x17, rne
csrrs x18, fflags, x0
lui x14, 552960
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, rne
csrrs x14, fflags, x0
li x12, 2415919052
amoswap.d.rl x16, x14, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x18, 5
remw x15, x17, x15
li x13, 28
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x19, fflags, x13
li x9, 2415919055
fsw f19, 3(x9)
csrrs x20, fflags, x0
fminm.s f13, f20, f13
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x17
fli.s f14, 0x1.0p-3
csrrs x15, fflags, x0
bext x15, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.mv x16, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x18
li x9, 2415919046
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x15, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
binvi x18, x19, 42
or x19, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, dyn
csrrs x14, fflags, x0
clzw x13, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x15, x19
addi x18, x16, 1215
li x11, 2415919059
c.lw x14, 16(x11)
li x10, 2415919041
amominu.w x19, x14, (x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fsgnj.d f20, f16, f20
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x13, f20, f18
csrrs x16, fflags, x0
fleq.d x13, f20, f14
csrrs x18, fflags, x0
li x2, 2415919032
c.lwsp x19, 16(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x16, x18, (x11)
li x10, 2415919066
amoswap.d x14, x19, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, rne
csrrs x18, fflags, x0
addi x20, x17, 1592
bclr x16, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f16, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh2add.uw x15, x16, x16
fcvt.wu.d x20, f14, rup
csrrs x16, fflags, x0
fsgnjx.d f13, f16, f17
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x14, (x10)
fcvt.d.lu f15, x19, rup
csrrs x14, fflags, x0
clzw x13, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x15, 44
c.nop
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x18, x19, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x13, x15, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919050
lbu x20, 4(x8)
remw x15, x16, x20
sh3add.uw x15, x18, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x17, x13, 50
slliw x17, x15, 7
c.subw x13, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x13, x17
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
binv x17, x18, x20
xori x20, x16, -232
li x10, 2415919037
c.lw x14, 4(x10)
li x9, 2415919050
amoand.w.aqrl x20, x16, (x9)
and x19, x19, x14
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 2(x10)
li x2, 2415919053
c.swsp x14, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
xori x13, x20, 1517
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x18, x19
li x11, 2415919033
lhu x13, 14(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x15, x16
li x11, 2415919042
amomin.d x16, x15, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x20, x18, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919064
sd x16, 12(x12)
fcvt.w.d x15, f15, rdn
csrrs x15, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 14(x8)
fence.i
li x8, 2415919034
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x20, (x8)
addi x14, x18, -1292
bclr x15, x19, x20
sh1add.uw x17, x13, x20
li x10, 2415919055
lw x18, 2(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x18, fflags, x0
fence.i
li x10, 2415919067
fsd f16, 4(x10)
csrrs x17, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x14, x13
minu x15, x16, x20
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 5(x12)
csrrs x13, fflags, x0
fnmadd.d f14, f18, f20, f20, rdn
csrrs x19, fflags, x0
c.li x14, -13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
clzw x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f13, f20, f13
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 20
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 16(x12)
bseti x20, x19, 34
fsub.d f16, f14, f20, rup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1542366091278505809 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -742262856810604409 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x14, x18, x17
addiw x15, x15, 1102
fle.d x18, f19, f17
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rne
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7615892402951714788 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6099673308989369203 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x11, 2415919071
amoor.w.aqrl x17, x20, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
sraw x17, x20, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.s f20, f14, f15, f15, rup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x19
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 14(x9)
fcvt.d.s f16, f20
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 762727780 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1132555118 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x19, x20, (x11)
c.addiw x16, 6
fcvt.d.s f15, f18
csrrs x14, fflags, x0
binvi x17, x18, 40
li x2, 2415919033
c.lwsp x17, 4(sp)
fmv.w.x f14, x19
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x17, x20
fleq.d x20, f16, f14
csrrs x17, fflags, x0
srl x17, x14, x15
c.slli x20, 38
fli.d f13, 128.0
csrrs x18, fflags, x0
li x8, 2415919054
amoor.d.rl x19, x19, (x8)
li x12, 2415919067
flw f15, 5(x12)
csrrs x15, fflags, x0
c.subw x14, x14
li x12, 2415919054
amomaxu.w.aq x16, x13, (x12)
fleq.d x15, f20, f16
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f14, f13, f17, f14, dyn
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x16, (x10)
fli.d f16, 2.0
csrrs x17, fflags, x0
remu x13, x18, x19
fadd.d f18, f19, f15, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 8(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, 16
fnmadd.d f20, f14, f17, f16, rmm
csrrs x18, fflags, x0
fleq.s x20, f13, f19
csrrs x16, fflags, x0
fsgnjn.s f18, f14, f16
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x16, x18, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x16, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x14, x16, x15
fli.s f13, 0x1.0p-15
csrrs x20, fflags, x0
fadd.s f16, f20, f13, rne
csrrs x18, fflags, x0
fleq.s x16, f18, f20
csrrs x15, fflags, x0
fcvt.s.lu f20, x19, rne
csrrs x14, fflags, x0
fmv.w.x f18, x15
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 59
li x9, 2415919066
amoor.w.aqrl x14, x19, (x9)
srli x19, x13, 23
maxu x14, x20, x15
fminm.d f16, f14, f20
csrrs x17, fflags, x0
fcvt.d.w f16, x16
csrrs x17, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x15, x16, x18
c.addw x14, x15
csrrwi x16, fflags, 29
fminm.s f17, f13, f18
csrrs x20, fflags, x0
fsgnj.s f16, f13, f20
csrrs x19, fflags, x0
srliw x18, x15, 15
fence.i
c.xor x14, x13
fleq.s x19, f14, f17
csrrs x13, fflags, x0
sll x13, x15, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x16
fcvtmod.w.d x13, f20, rtz
csrrs x19, fflags, x0
sext.h x19, x19
fence.i
li x8, 2415919060
sh x17, 10(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x16, 33
c.mv x17, x16
fclass.d x15, f13
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
ctz x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.andi x14, 8
li x11, 2415919054
amoxor.d.aqrl x19, x17, (x11)
fence.i
sh3add.uw x15, x20, x20
srai x15, x19, 8
li x12, 2415919047
li x14, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x18, (x12)
c.nop
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x17, x16
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919055
amoswap.d.aqrl x15, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f20, f16, f17, rup
csrrs x13, fflags, x0
fdiv.d f18, f15, f18, dyn
csrrs x19, fflags, x0
c.sub x15, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x13
li x8, 2415919052
amoor.d x13, x16, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x13, (x10)
fround.d f20, f15, rtz
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x13, x20, x20
fnmadd.s f19, f18, f20, f14, rdn
csrrs x15, fflags, x0
c.and x15, x14
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x13, x17
fmv.d.x f17, x13
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x16, x16, 20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x19, (x11)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x17
fminm.d f14, f17, f13
csrrs x18, fflags, x0
fence.tso
flt.s x19, f16, f17
csrrs x20, fflags, x0
fadd.s f19, f15, f19, rtz
csrrs x18, fflags, x0
li x8, 2415919041
c.lw x14, 0(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x20, 62
c.add x19, x18
bclri x15, x20, 30
c.mv x13, x13
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 5(x12)
fmin.s f15, f19, f20
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 21
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x13, x16, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x15, x18, (x9)
li x2, 2415919066
c.swsp x13, 16(sp)
fcvt.wu.s x17, f15, rmm
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x19
fltq.s x20, f20, f19
csrrs x14, fflags, x0
add x18, x18, x14
flt.d x14, f15, f20
csrrs x20, fflags, x0
fcvtmod.w.d x17, f15, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f17, f15, f14
csrrs x17, fflags, x0
li x12, 2415919048
amoor.d.aq x14, x18, (x12)
li x11, 2415919066
lwu x17, 13(x11)
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 5(x12)
csrrs x13, fflags, x0
add x13, x18, x15
fcvt.w.s x16, f13, dyn
csrrs x15, fflags, x0
fence.i
fmadd.d f20, f20, f14, f14, rmm
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x17, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -7
fcvt.s.l f13, x14, rup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x13, x19, x19
fence.i
fmul.s f19, f20, f17, dyn
csrrs x18, fflags, x0
fsub.d f16, f13, f18, dyn
csrrs x16, fflags, x0
bext x15, x17, x16
slti x18, x17, -1916
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x13, fflags, x0
fcvt.s.w f18, x16, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence orw, ir
add x16, x19, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919070
amomaxu.d.aq x13, x18, (x8)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x16, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x17, x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x17, x13, (x9)
csrrwi x18, dscratch1, 0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x15, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x17, x17, (x12)
li x12, 2415919047
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x15, (x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x19
li x8, 2415919035
amomin.w x19, x16, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 0(x12)
fence.i
divw x19, x16, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, rtz
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x13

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