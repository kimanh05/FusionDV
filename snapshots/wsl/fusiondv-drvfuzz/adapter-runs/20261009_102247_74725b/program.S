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
li x13, 0x2179c105fcc10f24
li x14, 0xddf3e37f07eb8741
li x15, 0xc9a13b053a7e3c26
li x16, 0x85818b530525bce8
li x17, 0x5855bfbfeb39991b
li x18, 0x662c5285c3a726de
li x19, 0xbe41ae03b066cf0d
li x20, 0x70968f757713f879
li x8, 0x1408cc2d0fc748
fmv.d.x f13, x8
li x8, 0xb4d086639c120eb1
fmv.d.x f14, x8
li x8, 0xcb37ed515552aab3
fmv.d.x f15, x8
li x8, 0xed101c6bf1bd3488
fmv.d.x f16, x8
li x8, 0x81f0f079e1d4463f
fmv.d.x f17, x8
li x8, 0xc1b0d51b93ec2460
fmv.d.x f18, x8
li x8, 0x32890cd0ddc535b4
fmv.d.x f19, x8
li x8, 0xb451790c1beb75ba
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcddd9c6a05ca91ee
sd x10, 0(x9)
li x10, 0x8343d3b514aa717a
sd x10, 8(x9)
li x10, 0xfe0cef54da944e89
sd x10, 16(x9)
li x10, 0x648b66f6bd6fc4d
sd x10, 24(x9)
li x10, 0x8128dc0d1e7cc3a6
sd x10, 32(x9)
li x10, 0xf2eea901bb0cc08e
sd x10, 40(x9)
li x10, 0xd3d6c82a84521789
sd x10, 48(x9)
li x10, 0xc30f0bdca9654926
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x15, -1897
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x14, -31
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f16, f18, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 1192
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x17, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x18, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
maxu x17, x15, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x19, x19, 56
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x13, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
li x9, 2415919048
li x14, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x20, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x17, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x14, x14, (x10)
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x13, x19, x19
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x14, x16, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f14, f18, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 8(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x15, dcsr, 18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f19, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8182127905270851879 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -781444053489357752 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x18, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x14
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x19, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x20, x20, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x15, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x14, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x19, x19, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x16, x14, 57
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
li x9, 2415919064
li x13, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x13, x16, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x18, x18, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 12
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x18, x13, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
bexti x18, x13, 16
li x13, -1 # SDModel boundary_value: integer boundary operand
addi x15, x13, 391
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x14, 24
fleq.d x13, f19, f13
csrrs x19, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x13
fmaxm.d f17, f14, f15
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5920632508300293141 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -3446096023785262943 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x13, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f19, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 7(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x14, x13, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x20, -1 # SDModel boundary_value: integer boundary operand
srli x20, x20, 31
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x16, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x14, rtz
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x19, -1120
lui x14, 172032
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x19, f20, f16
csrrs x16, fflags, x0
fence rw, rw
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x15, x19, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x16, x18, 15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x14, x15
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x19, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f16, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f20, 0.375
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f14, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x14, -5
fleq.d x16, f17, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 6
fltq.s x18, f20, f13
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x15, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x20, x14, x17
lui x15, 589824
lui x18, 270336
li x14, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x14, 10
fleq.d x16, f17, f18
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x18, 24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x18, x16, 28
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 4
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x18, 63
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f17, f13, f13
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x17, 11
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x19, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x14, x16, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 14(x10)
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x13, x13, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x20, (x9)
fminm.s f14, f19, f18
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x14, f17, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x20, x19, (x9)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 1(x9)
c.nop
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 16(sp)
fadd.s f13, f17, f17, rdn
csrrs x18, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rmm
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f19, f17, f17
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x14, x13
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 8(x12)
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
minu x15, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f18, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fleq.s x15, f19, f15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x15, x13, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x13, x17, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srli x19, x16, 20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 9(x9)
li x17, 1107892928
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x19, dcsr, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, dyn
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -32
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 9(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x15, x19, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, dyn
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
min x13, x15, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x18, -1627
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x18, x19, 6
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x17, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
minu x15, x15, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
max x18, x18, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
li x14, 0 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 51
c.lui x15, 0xffff6
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x17, x16, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x18, rup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x13, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x13, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 1472
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x17, x19, 2
fleq.d x19, f16, f20
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 0(sp)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x16, f16, f18
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x20, x20, 1236
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f19, f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x17, x20
fltq.s x16, f19, f14
csrrs x18, fflags, x0
c.ebreak
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x16, x18, (x10)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 8(x9)
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x16, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x18, x14, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x14, x15, 22
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x19, rup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x20, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 14(x8)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x16, x16, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x13, 28
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 0(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x18, x20
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 4(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, 25
fmaxm.s f18, f14, f13
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x17, x18, 48
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 5(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x14, x20, (x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x18, x18
lui x17, 692224
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x17, x17, 22
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x20
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x14, x17, (x9)
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x14, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x16, x17
fleq.d x19, f20, f18
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x16, x13, 1895
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x13, 1449
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2913498076 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fleq.s x18, f19, f14
csrrs x13, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x18, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x20, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f16, f19, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 14(x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x19, x18, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f15, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x18, 21
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x14, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 24
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x17, x15, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x17, -374
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x20, 35
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x15, 1102
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x15, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x18, rup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x17, x20, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x19, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, 1280
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f16, 0x1.0p-16
csrrs x19, fflags, x0
c.nop
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x13, x20, (x9)
lui x15, 135168
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x18, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add x15, x18, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x20, f14, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 1(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x19, x17, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919063
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x17, (x12)
csrrsi x16, cycle, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f19, f15, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x17, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f14, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
c.ebreak
fence.i
feq.s x18, f17, f17
csrrs x15, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x9)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f18, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x19
fence.tso
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x14, (x8)
c.li x16, -31
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x20, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x13, x19, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
add.uw x17, x20, x20
fsgnjn.s f20, f15, f15
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x16, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x17, 5
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x20, (x11)
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 9(x12)
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 10(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x17, x18, x19
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 4(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x15, x14
lui x19, 65536
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 13(x9)
csrrs x13, fflags, x0
lui x14, 339968
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x19, (x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x13, x15, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x19, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binv x20, x17, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x13, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x17, (x10)
lui x18, 548864
li x11, 2415919047
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x16, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x17, x20, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
minu x13, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rtz
csrrs x19, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 6(x9)
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x16, x19
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 14(x11)
li x19, 50
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x15, fcsr, x19
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x19, 831488
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x18, x18, -1533
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x19, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x19, x18, (x11)
c.li x20, -10
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addiw x18, x14, 395
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x19, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x13, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x18
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
xori x14, x16, 1481
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x19, x17, (x9)
fmsub.s f18, f14, f14, f13, rdn
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x15, x16, 62
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 11
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 7(x9)
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x16, x13, (x9)
fli.d f13, 256.0
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -3145348215627609080 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x16
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 1(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x17, x16
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 1(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f13, f14, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919039
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x13, (x10)
li x9, 2415919053
li x13, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x15, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.d f13, f20, f18, f18, rne
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -9
li x15, 3582607959454699334
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x15, time, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x18, x18
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4221458745 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2497626300 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x20, x20, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x20, x16, x19
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 16(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x14, x15
c.li x20, -26
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x13, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -20
fli.s f16, 128.0
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 0(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f15, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x15, x19, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x15, (x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x13, x20, 1325
li x12, 2415919057
li x16, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x20, (x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x20, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, dyn
csrrs x18, fflags, x0
c.ebreak
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rmm
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x14, x17, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x15
csrrs x14, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 13(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 11
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
fence.i
lui x16, 446464
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x13, x15, x20
li x14, 3
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x15, frm, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 14
c.nop
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x20, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
slti x16, x15, -1022
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
min x15, x19, x18
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 0 # SDModel boundary_value: integer boundary operand
or x14, x18, x15
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 15(x9)
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x14, x16, x18
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 14(x10)
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x13, -975
fleq.s x14, f15, f17
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x15, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x18, 57
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x17, x18
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x20, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x17
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x18, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x14, x19, 1115
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x13, 1501
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x18, x19, (x11)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 8(x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x16, x19, (x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 0
li x20, 0 # SDModel boundary_value: integer boundary operand
clzw x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x15, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x17, x14, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x19, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 12(x10)
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x20, x13, 22
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f16, f13, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x19, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, rtz
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x17, fflags, x0
fli.s f14, 0x1.0p-3
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x11)
c.nop
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x13, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
and x13, x20, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x18, x17, 47
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, -1570
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
csrrsi x18, mtval, 4
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bset x15, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 16(x11)
fmax.d f19, f17, f17
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2224618604795646805
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch0, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rdn
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, rne
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x18, x16, x16
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 12(x8)
csrrs x15, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x20
li x12, 2415919052
li x19, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x15, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x13, x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1628537281 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3415137160 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x19, 0
fmax.d f13, f15, f15
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x15, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x20, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x19, (x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x17, 727
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 2(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.s f18, f19, f19
csrrs x16, fflags, x0
fmaxm.s f20, f19, f13
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 20
fltq.s x19, f14, f20
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x13, x19, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f18, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x14, x15, 221
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x16
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 5(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
cpopw x18, x18
fleq.d x15, f13, f18
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x19, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
or x18, x16, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x18, x18
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f19, 1.5
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 13(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f17, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x14, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x16, -809
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x15, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f19, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 5(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x17, x14, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x15
fleq.s x19, f20, f18
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
cpop x13, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x17, x16, (x9)
fli.d f13, 128.0
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x16, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
ori x16, x18, 1273
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x15, (x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x20, x20
csrrsi x20, dpc, 9
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x14, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 15(x12)
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x13
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 5(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x16, x15, x15
fence.i
fltq.s x20, f14, f17
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
minu x17, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x13, -1489
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x20, x14, x20
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 5(x11)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bset x20, x16, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14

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