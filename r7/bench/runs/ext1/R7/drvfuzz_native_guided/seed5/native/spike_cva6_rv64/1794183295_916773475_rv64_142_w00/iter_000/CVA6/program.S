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
li x13, 0xa95e0dc1edbb9ea
li x14, 0x31c43ec4dd0c4b00
li x15, 0x7504b0cfa147daa2
li x16, 0x3821cb449b8c8724
li x17, 0x9cbc6c02ddd3d9b3
li x18, 0x324db16d9f30ea90
li x19, 0x54b1c2ab9cac853f
li x20, 0xcffb760ee9c4b98c
li x8, 0x7089ba084df37656
fmv.d.x f13, x8
li x8, 0xb42ef279614608de
fmv.d.x f14, x8
li x8, 0x6015751b2f504356
fmv.d.x f15, x8
li x8, 0x53d81fbeb1c3b47a
fmv.d.x f16, x8
li x8, 0xfbb91b231a832118
fmv.d.x f17, x8
li x8, 0x2e078e727e5b9179
fmv.d.x f18, x8
li x8, 0xff8abb28597e0a78
fmv.d.x f19, x8
li x8, 0x17e609765f198490
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x58169cd665f432e8
sd x10, 0(x9)
li x10, 0xd72550927c11196a
sd x10, 8(x9)
li x10, 0xd1ff1cf9a76ab07e
sd x10, 16(x9)
li x10, 0xf000702389906f5
sd x10, 24(x9)
li x10, 0x2e1e84d585ce8099
sd x10, 32(x9)
li x10, 0xdb807c13cd507c
sd x10, 40(x9)
li x10, 0xb85d0754d51ae285
sd x10, 48(x9)
li x10, 0x52bfe69d469f9770
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fsgnj.d f19, f14, f17
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x13, x18
li x11, 2415919037
c.lw x13, 4(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.s f18, f17, f17
csrrs x14, fflags, x0
fmsub.d f15, f20, f16, f13, rdn
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 7(x12)
divu x20, x19, x20
fminm.s f20, f13, f20
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x15, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 54
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f18, f17, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f14, f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x17, f20, f18
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x16, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, rdn
csrrs x14, fflags, x0
fmaxm.s f19, f17, f20
csrrs x13, fflags, x0
fmax.s f14, f19, f20
csrrs x16, fflags, x0
c.addiw x18, -15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x20
fcvt.d.s f13, f15
csrrs x19, fflags, x0
fround.d f19, f18, rup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 16(sp)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x13
fence.i
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x20
li x12, 2415919063
sd x14, 11(x12)
slti x16, x17, -1920
csrrsi x19, cycle, 11
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x8)
slli x20, x15, 34
fmaxm.d f18, f16, f15
csrrs x20, fflags, x0
c.lui x19, 0xfffe6
fence.i
fence.i
fle.s x19, f14, f19
csrrs x13, fflags, x0
sll x19, x13, x14
c.ebreak
c.ebreak
li x11, 2415919055
sb x15, 7(x11)
divw x17, x16, x19
c.lui x17, 0x13
li x19, -2851856890312955583
csrrc x18, cycle, x19
csrrwi x15, mscratch, 23
fmv.x.w x13, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.li x13, -16
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x18
c.srli x13, 60
li x12, 2415919038
fsw f13, 14(x12)
csrrs x15, fflags, x0
fence.i
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x20
li x2, 2415919060
c.sdsp x19, 0(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x17, 36
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x18, f20, rne
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x9, 2415919050
sb x19, 1(x9)
fcvt.wu.d x13, f20, rup
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x16
fence io, or
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
fltq.s x18, f20, f16
csrrs x18, fflags, x0
fadd.d f19, f19, f16, dyn
csrrs x15, fflags, x0
fltq.s x19, f19, f16
csrrs x16, fflags, x0
fround.s f14, f14, rup
csrrs x15, fflags, x0
fcvt.l.d x19, f18, rmm
csrrs x16, fflags, x0
xori x15, x19, -541
fcvt.d.wu f20, x19
csrrs x16, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 10(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x14, f19, f17
csrrs x16, fflags, x0
li x11, 2415919033
c.ld x14, 0(x11)
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x19, x13
fence.i
c.or x14, x14
addw x13, x19, x16
feq.d x16, f14, f13
csrrs x18, fflags, x0
fli.d f14, min
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f15, f17, f13
csrrs x14, fflags, x0
fence.i
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x20, x18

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
