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
li x13, 0x222845d25f6aec81
li x14, 0x9207a394fa9aea60
li x15, 0x2a47a06fa21c7bff
li x16, 0xcbe5ccececc9510
li x17, 0x1de7b3ced2bd8a74
li x18, 0x4f3a6e6cf8eacf58
li x19, 0x2756666b109fd429
li x20, 0x44f2bfcc9f710bbf
li x8, 0xbfe0b166262d1829
fmv.d.x f13, x8
li x8, 0xa1397c54f681cfc9
fmv.d.x f14, x8
li x8, 0xf4f242fb2888f392
fmv.d.x f15, x8
li x8, 0x1488070361da7826
fmv.d.x f16, x8
li x8, 0xab709c4fd39c78af
fmv.d.x f17, x8
li x8, 0xdd451f5885de7948
fmv.d.x f18, x8
li x8, 0xddc023d354f54a18
fmv.d.x f19, x8
li x8, 0x227289c18f602598
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfc4855e7ad7678fd
sd x10, 0(x9)
li x10, 0xe92b002bd0005210
sd x10, 8(x9)
li x10, 0xe162a6a58b52188a
sd x10, 16(x9)
li x10, 0xf2ce0fad1b4bf8b7
sd x10, 24(x9)
li x10, 0x75fec49a3d1e35ba
sd x10, 32(x9)
li x10, 0x780ad1699c8ac133
sd x10, 40(x9)
li x10, 0xd70cd2619e8e5b9e
sd x10, 48(x9)
li x10, 0xebb252a2b75e055c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -377925667895031711 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1040922223553737199 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f18, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919050
c.ldsp x19, 8(sp)
fcvt.wu.d x14, f14, rdn
csrrs x17, fflags, x0
fmul.d f17, f13, f20, rne
csrrs x15, fflags, x0
fminm.s f13, f17, f17
csrrs x18, fflags, x0
sh2add.uw x14, x18, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x17, f20, f18
csrrs x20, fflags, x0
fsgnjn.s f17, f17, f19
csrrs x16, fflags, x0
flt.d x19, f20, f14
csrrs x18, fflags, x0
c.li x16, -21
sext.h x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919053
amomin.w x18, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x20, x13, (x8)
remw x17, x16, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x14, x20
li x12, 2415919063
amomax.d.aq x16, x14, (x12)
feq.d x16, f13, f19
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x13, x13, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x17, x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x19, (x9)
mulhu x19, x16, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x14, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
min x14, x13, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
ctz x19, x19
sext.h x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divu x20, x20, x17
fence.i
fmaxm.s f13, f14, f19
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x15, x14, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
sh1add x20, x16, x17
fmaxm.s f15, f17, f13
csrrs x16, fflags, x0
li x9, 2415919040
sw x20, 14(x9)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 1(x8)
slt x15, x16, x20
fcvt.s.d f17, f17, dyn
csrrs x18, fflags, x0
li x10, 2415919060
amoswap.d x19, x19, (x10)
fcvt.lu.d x15, f16, dyn
csrrs x15, fflags, x0
fnmadd.d f14, f16, f13, f20, dyn
csrrs x19, fflags, x0
fcvt.s.l f19, x18, rup
csrrs x14, fflags, x0
li x8, 2415919070
amominu.d.rl x18, x16, (x8)
max x17, x18, x19
c.or x13, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x15
li x10, 2415919066
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919065
lbu x16, 8(x12)
fltq.d x18, f17, f19
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x13, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 1048
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x17
fcvt.d.l f13, x20, rdn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.d f19, f13, rdn
csrrs x20, fflags, x0
fnmadd.d f14, f16, f20, f16, rup
csrrs x14, fflags, x0
fminm.d f15, f19, f18
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x17, x18
bext x15, x14, x13
sh3add.uw x13, x16, x17
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 5(x12)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 2(x10)
ctz x16, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fmax.s f13, f16, f13
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -10
li x9, 2415919045
li x20, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x17, (x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x19, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x16, x16, x13
srlw x14, x17, x15
li x12, 2415919055
amoand.d.aq x20, x18, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f16, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919063
amoxor.d x13, x20, (x10)
fadd.s f20, f17, f14, dyn
csrrs x16, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 5(x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f19, f14, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x16, x16, 706
fence.i
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 2(x9)
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 25
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x13, x18
c.srli x15, 23
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x13, x16
li x2, 2415919036
c.ldsp x17, 0(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x16, -1523
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x15, x18, x15
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
ctz x16, x20
rem x20, x13, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
froundnx.d f14, f18, dyn
csrrs x14, fflags, x0
fcvt.lu.d x16, f19, dyn
csrrs x17, fflags, x0
li x8, 2415919040
lwu x16, 15(x8)
fmadd.s f15, f14, f14, f17, rne
csrrs x15, fflags, x0
li x10, 2415919071
sh x16, 10(x10)
ctzw x15, x15
xor x14, x19, x18
c.addi16sp sp, 16
li x12, 2415919061
c.lw x14, 0(x12)
li x8, 2415919037
amomin.d x19, x20, (x8)
c.slli x20, 29
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sub x15, x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.and x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f13, f14, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 9(x10)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
c.subw x13, x15
flt.d x20, f16, f18
csrrs x13, fflags, x0
fence.i
sllw x16, x18, x15
c.addi16sp sp, 16
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x16, 3131718244603039684
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrw x18, mscratch, x16
li x2, 2415919066
c.lwsp x18, 8(sp)
li x11, 2415919059
amomax.w.aq x15, x20, (x11)
and x17, x17, x16
or x16, x20, x19
fmv.x.d x19, f15
csrrs x15, fflags, x0
bseti x20, x19, 63
c.addiw x14, 31
li x19, 1 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 19
csrrsi x13, dscratch1, 28
fli.d f13, 0x1.0p-16
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1246718189 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 196156906 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f13, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x15, x18, 40
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x15, fflags, x0
fminm.d f14, f14, f18
csrrs x16, fflags, x0
li x8, 2415919048
sw x20, 16(x8)
fcvt.d.w f17, x14
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x17
fcvt.d.lu f17, x20, dyn
csrrs x13, fflags, x0
fmaxm.d f17, f18, f17
csrrs x17, fflags, x0
addi x18, x17, -1810
fltq.d x13, f20, f17
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x17, 1364
fcvt.s.l f16, x16, rne
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x20, x16, x13
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 13(x9)
li x10, 2415919053
amomaxu.w x17, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919065
sh x13, 2(x9)
fcvt.d.l f14, x17, rtz
csrrs x13, fflags, x0
flt.s x15, f16, f16
csrrs x14, fflags, x0
fmv.w.x f19, x15
csrrs x16, fflags, x0
c.slli x18, 55
li x11, 2415919062
amomin.w.aq x19, x17, (x11)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 2(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmv.x.d x14, f13
csrrs x17, fflags, x0
fli.d f16, nan
csrrs x20, fflags, x0
addiw x17, x16, -388
fdiv.d f18, f19, f14, rtz
csrrs x18, fflags, x0
li x12, 2415919066
amoswap.d.aqrl x15, x17, (x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 13
fminm.d f20, f18, f14
csrrs x14, fflags, x0
li x8, 2415919035
amomin.d.aqrl x18, x18, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919058
amoxor.d.aqrl x15, x20, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x15, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x18, x17
li x9, 2415919056
amoxor.w x20, x16, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x18, x13
fnmadd.d f20, f15, f16, f18, dyn
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x19, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, dyn
csrrs x14, fflags, x0
fli.d f17, 1.25
csrrs x14, fflags, x0
c.xor x14, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x16, x19
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 15(x12)
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -1590
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slt x20, x15, x16
mul x18, x19, x15
li x12, 2415919064
c.ld x14, 8(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x20, x19
fleq.d x16, f19, f16
csrrs x15, fflags, x0
fminm.s f17, f16, f14
csrrs x20, fflags, x0
fsqrt.s f16, f20, dyn
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x14, x16, x17
fmul.d f17, f20, f20, rmm
csrrs x19, fflags, x0
li x9, 2415919033
amomin.w.aq x14, x20, (x9)
li x8, 2415919065
amoand.d.aq x19, x14, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
max x18, x15, x15
li x10, 2415919071
lwu x16, 14(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 50
li x10, 2415919069
amoxor.w.aqrl x20, x15, (x10)
fsgnj.s f15, f20, f17
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x20, x13, x14
fence.i
remu x17, x14, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x16, x16, (x9)
slti x16, x17, -1072
li x9, 2415919045
amoswap.w.rl x13, x20, (x9)
li x2, 2415919046
c.ldsp x17, 16(sp)
fcvt.d.s f18, f17
csrrs x18, fflags, x0
sraiw x19, x13, 26
fsub.d f19, f15, f15, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.tso
fence.i
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 14(x10)
c.ebreak
fcvt.d.l f20, x15, rne
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x13, -655
fsgnj.s f20, f16, f15
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2415919046
amoand.d x17, x14, (x8)
li x8, 2415919070
amoand.d.aq x15, x18, (x8)
slli x20, x18, 3
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x17, x14
froundnx.s f16, f15, rdn
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x17, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x13
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x17, (x11)
fcvt.wu.s x19, f14, rup
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x16, x17
bseti x13, x13, 48
fcvt.wu.d x18, f13, dyn
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slti x20, x16, 147
sll x20, x17, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -21
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x15, x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x14, x17
fmin.d f16, f14, f17
csrrs x13, fflags, x0
fle.s x18, f15, f16
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x16
fcvt.w.s x13, f16, rup
csrrs x20, fflags, x0
fmax.s f15, f18, f14
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x17, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 48
fcvtmod.w.d x18, f17, rtz
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x13, x18
fence ir, iow
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, rdn
csrrs x13, fflags, x0
fround.s f14, f17, rne
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f13, f19, f15
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f14, f19, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f13, f18, f14, f16, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x15, x14
li x8, 2415919050
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x19, (x8)
li x2, 2415919071
c.sdsp x18, 8(sp)
srlw x19, x20, x20
fsgnj.d f17, f15, f16
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 0
clz x13, x19
fclass.d x16, f16
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x15, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x18, 1911
fence iw, i
mulw x16, x20, x20
bseti x15, x19, 43
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 51
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, 16
li x16, -1 # SDModel boundary_value: integer boundary operand
clzw x18, x16
fmv.d.x f15, x19
csrrs x18, fflags, x0
li x8, 2415919057
amoxor.d.aq x20, x16, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f19, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.s f15, f19, f15
csrrs x19, fflags, x0
sllw x18, x15, x20
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 2(x12)
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x16, x13, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x15, x16, (x10)
addi x19, x20, -269
fmax.s f15, f19, f16
csrrs x15, fflags, x0
li x2, 2415919059
c.swsp x13, 16(sp)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 13(x11)
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x15
fdiv.s f16, f15, f20, rdn
csrrs x13, fflags, x0
clzw x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.sub x15, x13
fcvt.lu.s x13, f13, rtz
csrrs x17, fflags, x0
srlw x16, x16, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
max x20, x19, x14
fmaxm.s f15, f17, f17
csrrs x17, fflags, x0
fence.i
feq.s x18, f16, f17
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x14, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, 13
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x18, fflags, x0
li x10, 2415919033
amoadd.w x18, x20, (x10)
froundnx.s f20, f18, rmm
csrrs x18, fflags, x0
fadd.s f17, f14, f20, dyn
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x13, x15, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f18, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.d f14, f13, f20
csrrs x19, fflags, x0
fminm.s f14, f17, f14
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x20
csrrsi x15, dpc, 20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x19, x20, (x9)
fleq.d x16, f17, f18
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x16, x20, 1702
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
remuw x19, x20, x15
sh3add x16, x16, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 55
c.addi x14, -26
fround.s f17, f19, rtz
csrrs x16, fflags, x0
li x10, 2415919062
lw x16, 0(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x15, -180
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x13, x14, 168
fminm.d f13, f17, f16
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f14, 0x1.0p-16
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x19, x20, 52
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 4(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x14
xor x14, x16, x19
li x8, 2415919070
lw x18, 2(x8)
slli.uw x14, x14, 45
fsub.s f20, f19, f13, dyn
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x14, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x13, x17, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
bseti x13, x19, 15
li x19, 0 # SDModel boundary_value: integer boundary operand
minu x19, x19, x15
fmaxm.s f15, f16, f16
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
bext x20, x14, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x12, 2415919064
amomaxu.d x14, x16, (x12)
divw x20, x13, x18
fence.i
sh2add.uw x15, x19, x19
fsub.s f14, f15, f14, rtz
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x16, x14, x17
sraiw x13, x14, 7
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x18, x18, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x18, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slli.uw x20, x18, 38
lui x17, 20480
c.xor x15, x14
c.or x13, x14
c.ebreak
fcvt.l.s x18, f17, rmm
csrrs x16, fflags, x0
andi x13, x20, 1301
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x20
li x14, -703296739383598145
li x14, -1 # SDModel boundary_value: integer boundary operand
csrrs x20, instret, x14
fmaxm.d f20, f14, f14
csrrs x16, fflags, x0
fsub.d f20, f15, f16, rup
csrrs x18, fflags, x0
fence.i
fence irw, rw
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919038
lb x14, 4(x11)
c.sub x13, x14
divuw x17, x13, x19
subw x17, x20, x14
fcvt.w.d x19, f19, dyn
csrrs x15, fflags, x0
li x12, 2415919035
fld f19, 6(x12)
csrrs x20, fflags, x0
fence.tso
srlw x14, x16, x19
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x20, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x18, (x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, -31
fmaxm.d f15, f16, f14
csrrs x16, fflags, x0
fmin.s f16, f14, f19
csrrs x19, fflags, x0
csrrwi x17, mscratch, 2
fltq.s x20, f15, f15
csrrs x16, fflags, x0
slt x17, x16, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x17
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x14
fcvt.wu.s x16, f14, dyn
csrrs x17, fflags, x0
li x10, 2415919047
lb x19, 11(x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x20, x20
srlw x20, x18, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
sra x17, x17, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x14
flt.d x14, f18, f18
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fclass.d x17, f15
csrrs x16, fflags, x0
li x11, 2415919047
amomin.w.aq x15, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addiw x19, -24
li x12, 2415919038
lwu x19, 15(x12)
fmaxm.d f20, f17, f17
csrrs x14, fflags, x0
fcvt.w.d x17, f19, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x13, x15, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x15, fflags, x0
fle.s x17, f18, f14
csrrs x16, fflags, x0
csrrsi x18, mtval2, 4
rem x16, x16, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
or x16, x15, x20
fence.i
fnmadd.d f18, f17, f15, f15, dyn
csrrs x20, fflags, x0
srl x19, x17, x15
fcvt.w.s x13, f14, dyn
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
srai x13, x19, 53
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x16, x13, (x10)
li x9, 2415919059
fsd f15, 15(x9)
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x16, x13
lui x18, 229376
mulw x16, x13, x19
sext.b x17, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f13, f20, f15
csrrs x13, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 14(x11)
fsqrt.d f17, f13, rtz
csrrs x16, fflags, x0
li x17, -9223372036854775782
csrrw x19, mcause, x17
fmv.w.x f17, x19
csrrs x19, fflags, x0
fsqrt.s f13, f19, rup
csrrs x14, fflags, x0
csrrsi x15, fcsr, 10
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x17, x15
bexti x15, x18, 42
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x15, (x11)
fnmadd.d f15, f15, f16, f18, rne
csrrs x16, fflags, x0
sh3add.uw x18, x16, x19
li x16, 7911855564338344813
csrrc x14, dscratch0, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x13, x13, x18
fcvt.wu.s x18, f19, rup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x20, f16
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x17, x14
c.li x16, -12
fcvtmod.w.d x15, f17, rtz
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f15, f18, f14, f18, dyn
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slt x16, x13, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
remuw x14, x14, x17
sra x20, x13, x15
fclass.s x20, f20
csrrs x14, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x9)
li x11, 2415919033
lwu x13, 6(x11)
add.uw x17, x20, x20
clzw x14, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 5
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x20, x14
li x2, 2415919035
c.ldsp x16, 0(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x17, x15, 59
li x10, 2415919035
amoswap.w.rl x17, x18, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
csrrsi x14, mtval2, 1
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
srli x20, x18, 61
fmin.d f18, f15, f19
csrrs x14, fflags, x0
cpop x14, x16
div x20, x16, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, rtz
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -6281482641490403332 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
max x14, x20, x20
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x19, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919059
amominu.d.aqrl x15, x20, (x10)
fence.i
fmv.x.d x16, f14
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x16, x16
lui x15, 1007616
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x19, rmm
csrrs x20, fflags, x0
xori x15, x16, 2036
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
addiw x16, x15, -911
fadd.s f15, f15, f15, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x17, x13, x14
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 11(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x19, x13, 41
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
slt x18, x14, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 8
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x14, x13
fmax.d f16, f16, f19
csrrs x17, fflags, x0
div x15, x20, x20
fcvt.d.l f19, x19, dyn
csrrs x13, fflags, x0
sllw x13, x15, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x20, x15, (x10)
fli.s f20, 0.375
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x16, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x19, x15
binv x16, x16, x18
fmaxm.s f20, f16, f15
csrrs x14, fflags, x0
li x12, 2415919039
amomin.w.rl x15, x19, (x12)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 12(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x16, x15, x17
fli.d f19, 0x1.0p-15
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919057
lw x15, 10(x11)
max x15, x16, x18
fcvt.d.wu f15, x18
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
ori x19, x15, 1388
fli.d f18, 3.0
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f19, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x19, x15
sra x18, x15, x18
fcvt.lu.s x20, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x17, (x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f18, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, 0
li x8, 2415919044
lbu x16, 7(x8)
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, dyn
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x17, x18
csrrwi x17, fflags, 18
c.li x13, -28
sh3add.uw x20, x20, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srli x18, x20, 49
fmul.d f13, f20, f17, rup
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 0(sp)
flt.s x16, f13, f15
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 13
flt.s x20, f15, f19
csrrs x16, fflags, x0
fence.i
c.li x17, 20
li x12, 2415919066
amominu.d.aq x20, x14, (x12)
li x2, 2415919059
c.ldsp x13, 0(sp)
li x12, 2415919045
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x14, x15
sltu x16, x20, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x13, x15, x16
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x17, x20
slti x20, x15, 623
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.s x13, f15, rdn
csrrs x20, fflags, x0
mulh x19, x16, x19
fsqrt.s f13, f19, rdn
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
c.srli x14, 20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x14
fmv.w.x f14, x16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x14, x17
li x8, 2415919065
amomax.d.aq x19, x16, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x16, (x8)
fnmadd.d f15, f16, f16, f17, rtz
csrrs x14, fflags, x0
bexti x18, x19, 23
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 53
fmin.s f20, f19, f14
csrrs x16, fflags, x0
bclri x19, x19, 60
ori x17, x14, -42
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x15, x13, (x9)
ctzw x15, x13
fround.d f20, f18, dyn
csrrs x16, fflags, x0
li x8, 2415919072
flw f18, 9(x8)
csrrs x20, fflags, x0
fround.d f20, f17, rdn
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919056
c.ldsp x13, 0(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 24
fdiv.d f18, f15, f20, dyn
csrrs x18, fflags, x0
fcvt.l.d x20, f19, dyn
csrrs x19, fflags, x0
fmin.s f14, f13, f16
csrrs x13, fflags, x0
lui x17, 401408
fsqrt.s f14, f16, rdn
csrrs x18, fflags, x0
slli.uw x13, x20, 38
sh3add x20, x15, x13
fmaxm.s f19, f17, f13
csrrs x15, fflags, x0
divuw x19, x17, x14
fnmsub.s f13, f15, f15, f13, rtz
csrrs x13, fflags, x0
fminm.d f14, f13, f20
csrrs x18, fflags, x0
fltq.s x13, f15, f18
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, 2
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 7(x9)
fsub.s f13, f14, f14, dyn
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x18, x18
fmv.x.w x13, f19
csrrs x14, fflags, x0
c.ebreak
addi x14, x17, -945
fcvt.lu.d x14, f20, rmm
csrrs x18, fflags, x0
c.li x19, 17
sra x18, x15, x16
mulhu x19, x14, x16
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 15(x11)
srli x13, x19, 43
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.wu.s x14, f19, rtz
csrrs x20, fflags, x0
fsgnjx.s f16, f18, f20
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.s f18, f18, f17
csrrs x20, fflags, x0
remuw x18, x18, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x13, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1934075503 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2789750196 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 7220948976505814892
csrrc x20, instret, x17
li x12, 2415919045
li x15, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x20
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fround.d f17, f16, dyn
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x13, x17, (x9)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x18, -12
li x9, 2415919047
sd x15, 13(x9)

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