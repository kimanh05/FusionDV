    .section .text
    .globl   _start

_start:
    la       t0, trap_handler
    csrw     mtvec, t0

    csrr     t0, mstatus
    li       t1, 0x00003000         # enable FPU (FS = 0b11)
    or       t0, t0, t1
    csrw     mstatus, t0
    csrw     fcsr, x0               # clear floating-point status

    j        user_code

user_code:
li x13, 0x7651a3f4f800ab52
li x14, 0x335d8b02e651eece
li x15, 0x460c1588a5e83587
li x16, 0x9471c9ddbdb64338
li x17, 0x2f822501c067c8d0
li x18, 0x14389bbd67a9a419
li x19, 0x56c6e01c7508daba
li x20, 0x80b95d0c918be08e
li x8, 0x8a56f0ff6b7140c0
fmv.d.x f13, x8
li x8, 0x2221ac714dfdb322
fmv.d.x f14, x8
li x8, 0x174bcc8b0fd06dc9
fmv.d.x f15, x8
li x8, 0xd9a0b3094e18c6b
fmv.d.x f16, x8
li x8, 0xf3935600b9f3265c
fmv.d.x f17, x8
li x8, 0x9ede86c272394555
fmv.d.x f18, x8
li x8, 0x7906a276017b222d
fmv.d.x f19, x8
li x8, 0x40912c965ac710b7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x353b485477743aa9
sd x10, 0(x9)
li x10, 0x4ec62d04a736f518
sd x10, 8(x9)
li x10, 0x8db836f95fb0253c
sd x10, 16(x9)
li x10, 0x3e290d9c876d7e70
sd x10, 24(x9)
li x10, 0x1c59383064bdb318
sd x10, 32(x9)
li x10, 0xeda7feaa0586e465
sd x10, 40(x9)
li x10, 0x3fa94b84e428e8bc
sd x10, 48(x9)
li x10, 0x6abb19178b34d52
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
fsgnj.d f15, f19, f15
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2692654445622188762 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 775601429564430517 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulh x15, x17, x17
li x2, 2415919041
c.lwsp x20, 4(sp)
fence.i
andi x20, x19, 791
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x13
ori x17, x13, 27
and x16, x17, x18
fence.i
csrrci x20, mtval2, 20
sub x19, x18, x20
fmadd.d f13, f16, f18, f18, dyn
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 31
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x17, x15
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 7(x10)
c.addw x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x18, mscratch, 27
c.li x20, -17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x18
fleq.d x14, f19, f14
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9027904152637958570 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8582208857411885359 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f17, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 6(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 37
fcvt.wu.d x20, f17, rdn
csrrs x15, fflags, x0
fcvt.w.d x20, f15, rtz
csrrs x14, fflags, x0
c.add x14, x14
fence.i
csrrwi x16, dscratch0, 12
divu x18, x18, x18
fence.i
fleq.s x14, f17, f15
csrrs x18, fflags, x0
li x10, 2415919054
fsw f18, 1(x10)
csrrs x18, fflags, x0
fli.s f19, 256.0
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.s f19, f20
csrrs x19, fflags, x0
li x9, 2415919056
sh x19, 5(x9)
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 14(x10)
csrrs x20, fflags, x0
fli.s f14, 1.75
csrrs x15, fflags, x0
fcvt.d.wu f15, x16
csrrs x19, fflags, x0
fmv.x.d x20, f18
csrrs x19, fflags, x0
fence.i
fmul.s f13, f16, f18, rdn
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addi x20, -17
fli.d f16, 65536.0
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x16
remu x16, x19, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 0(x9)
fence.i
rem x19, x16, x19
fsgnjn.s f18, f13, f17
csrrs x15, fflags, x0
c.and x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1904618143 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1556561306 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
fadd.s f19, f17, f17, rdn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033
c.lw x15, 12(x10)
c.srai x14, 58
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 8(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 31
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x17, x14
fsqrt.s f15, f15, dyn
csrrs x15, fflags, x0
sll x20, x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f14, f14, f15
csrrs x16, fflags, x0
csrrci x13, mtval2, 12
fence.i
feq.d x19, f13, f16
csrrs x15, fflags, x0
divuw x19, x18, x14
c.mv x17, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, rne
csrrs x13, fflags, x0
li x2, 2415919041
c.ldsp x16, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 0(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

exit:
    li       t0, 1                  # always report success (exit code 0)
    la       t1, tohost
    sd       t0, 0(t1)
1:
    j        1b

    .align   2
trap_handler:
    csrr     t0, mepc               # offending PC
    csrr     t1, mcause             # trap cause
    slli     t5, t1, 1              # clear interrupt bit -> synchronous cause only
    srli     t1, t5, 1

    li       t2, 2                  # default length (compressed)
    li       t3, 2                  # illegal instruction -> mtval holds encoding
    beq      t1, t3, use_mtval
    li       t3, 1                  # instruction access fault
    beq      t1, t3, update_mepc
    li       t3, 12                 # instruction page fault
    beq      t1, t3, update_mepc

    lhu      t4, 0(t0)              # fetch lower half-word of instruction
    j        decode_length

use_mtval:
    csrr     t4, mtval              # mtval contains the faulting instruction

decode_length:
    andi     t4, t4, 3
    li       t3, 3
    bne      t4, t3, compressed_len
    li       t2, 4                  # standard 32-bit instruction
    j        update_mepc

compressed_len:
    li       t2, 2                  # compressed instruction

update_mepc:
    add      t0, t0, t2             # skip offending instruction
    csrw     mepc, t0
    csrw     mcause, x0
    csrw     mtval, x0
    csrw     mip, x0
    mret

    .section .tohost,"aw",@progbits
    .align   6
    .globl   tohost
    .globl   fromhost
tohost:
    .dword  0
fromhost:
    .dword  0
