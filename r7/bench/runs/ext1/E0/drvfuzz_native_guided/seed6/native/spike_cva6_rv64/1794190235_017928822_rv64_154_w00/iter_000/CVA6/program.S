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
li x13, 0xd78b6cca3a49d791
li x14, 0x834b7fd7eb442e50
li x15, 0x47872b97218bd6ab
li x16, 0x2a8dbf1ef4604cf7
li x17, 0x7a737a6efb44069
li x18, 0xa324968dfb1dc519
li x19, 0x43cb71235c331d6f
li x20, 0x4dd11908976d3c2f
li x8, 0x507672d91cf02a4f
fmv.d.x f13, x8
li x8, 0x42d4bd52b026538c
fmv.d.x f14, x8
li x8, 0x4470c27945b8b4de
fmv.d.x f15, x8
li x8, 0x2d129acbd4d4bb1d
fmv.d.x f16, x8
li x8, 0x8337b63e4f1dde99
fmv.d.x f17, x8
li x8, 0xcd4130736d97963e
fmv.d.x f18, x8
li x8, 0x4af63ab3eb499408
fmv.d.x f19, x8
li x8, 0x2409f92d4f7fc094
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6ea050e528874075
sd x10, 0(x9)
li x10, 0x554b7cdefcd6f786
sd x10, 8(x9)
li x10, 0x53fe7710c363edb9
sd x10, 16(x9)
li x10, 0x491adda02069c1d2
sd x10, 24(x9)
li x10, 0xc52edbdd148d262d
sd x10, 32(x9)
li x10, 0xdf62a76480640703
sd x10, 40(x9)
li x10, 0x281c082f2df69ef1
sd x10, 48(x9)
li x10, 0x45deb681c3ca6933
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
xor x20, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x14, x13, -1109
c.xor x14, x13
addw x16, x14, x18
fsgnj.d f20, f19, f16
csrrs x13, fflags, x0
fence.i
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x12)
fcvt.w.d x16, f17, dyn
csrrs x15, fflags, x0
fence.i
sub x20, x19, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 0(x9)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x16, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x17
fnmadd.s f17, f18, f13, f19, rdn
csrrs x20, fflags, x0
fcvt.d.s f15, f19
csrrs x20, fflags, x0
li x11, 2415919070
fsw f13, 0(x11)
csrrs x20, fflags, x0
fnmsub.s f14, f13, f20, f13, rmm
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919042
sh x15, 0(x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f18, f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.l f16, x15, dyn
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x20
c.sub x13, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x20, x17, -1901
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919062
c.sd x14, 8(x9)
rem x16, x14, x17
fminm.d f15, f20, f14
csrrs x19, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x11)
li x16, 7659859773466948440
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x14, dpc, x16
fence.i
fdiv.d f15, f19, f17, rtz
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x15
add x13, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x13, fflags, x0
c.sub x13, x15
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x17
fminm.d f17, f19, f19
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x20, 32
mulhu x16, x16, x13
csrrsi x15, dcsr, 27
fmsub.s f14, f17, f13, f19, dyn
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 1(x9)
csrrsi x16, dcsr, 27
divu x18, x18, x13
fle.s x17, f16, f19
csrrs x16, fflags, x0
sltu x18, x18, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x18, x20, x19
fle.d x16, f14, f14
csrrs x17, fflags, x0
froundnx.s f19, f18, dyn
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x19
srai x13, x15, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x13, x18
mulh x15, x16, x19
csrrwi x15, dscratch1, 0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 11
fleq.s x17, f16, f16
csrrs x16, fflags, x0
li x2, 2415919056
c.lwsp x19, 16(sp)
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
fence.i
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fclass.s x18, f20
csrrs x19, fflags, x0
div x14, x15, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, rne
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x13, 1074408660
csrrs x14, dcsr, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, rne
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x20, f20, f18
csrrs x16, fflags, x0
mul x20, x19, x13
c.nop
remu x13, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x19, dscratch0, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919054
flw f15, 6(x9)
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f20, f18, f18, rup
csrrs x20, fflags, x0
fsqrt.d f13, f17, rup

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
