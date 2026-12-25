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
li x13, 0xfebddb6dc76dbe0e
li x14, 0x43c5e282667d475e
li x15, 0xa938784e97e33828
li x16, 0x946a96498d84a355
li x17, 0x3b8a5ce4d1f2c423
li x18, 0xfbdb4f1a202cd928
li x19, 0x98b87e413f4eaf5e
li x20, 0xf183d882697c4c55
li x8, 0x70fbee7ba5ac7c5c
fmv.d.x f13, x8
li x8, 0x8a790765f9f9528
fmv.d.x f14, x8
li x8, 0xdb4896faf2251dc2
fmv.d.x f15, x8
li x8, 0xf614a208155168af
fmv.d.x f16, x8
li x8, 0x4d48070b969296c0
fmv.d.x f17, x8
li x8, 0xd88c695493cc9ddd
fmv.d.x f18, x8
li x8, 0x5beec6dcf04395f0
fmv.d.x f19, x8
li x8, 0x7d283ee9f24a9e17
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x69d290f86654ce36
sd x10, 0(x9)
li x10, 0xf34cba7bd082daa6
sd x10, 8(x9)
li x10, 0xcb1d7029b2e0e54c
sd x10, 16(x9)
li x10, 0x41af832eb3cbf3f2
sd x10, 24(x9)
li x10, 0xf505f5b825f962b9
sd x10, 32(x9)
li x10, 0xed06daec86dd0d11
sd x10, 40(x9)
li x10, 0x611dfe662d018121
sd x10, 48(x9)
li x10, 0xb18a620a999f39b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x13, 485
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addi x17, x15, -292
li x11, 2415919045
lb x20, 1(x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 8(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x20, x15
fmadd.d f20, f13, f13, f14, rtz
csrrs x14, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
or x17, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6021056587203349609 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9209469818499860170 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919065
sw x16, 16(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 2
divu x18, x17, x20
fence.i
fsqrt.s f20, f20, dyn
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x14
fmsub.s f17, f15, f20, f19, dyn
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f20, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.s f15, f18, f18, f15, rtz
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x15
srl x18, x14, x19
c.and x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sub x16, x13, x14
c.nop
fmaxm.s f16, f13, f13
csrrs x17, fflags, x0
sraiw x14, x15, 5
fli.s f15, 0.75
csrrs x14, fflags, x0
fence.i
fcvt.s.wu f14, x18, rne
csrrs x17, fflags, x0
fsgnj.d f19, f16, f20
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 5(x10)
fence.i
fence.i
fence.tso
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f14, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x13, f17, f16
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f16, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x20, 679936
fli.d f20, nan
csrrs x19, fflags, x0
li x2, 2415919070
c.swsp x18, 12(sp)
fcvt.d.wu f17, x19
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rtz
csrrs x15, fflags, x0
fltq.s x17, f15, f14
csrrs x20, fflags, x0
divu x17, x17, x15
fmax.s f20, f19, f18
csrrs x13, fflags, x0
mulhu x19, x13, x16
fcvt.d.lu f14, x13, dyn
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
c.addw x15, x13
li x2, 2415919070
c.sdsp x17, 16(sp)
fcvt.d.l f16, x16, rmm
csrrs x19, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x17, x17
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fnmadd.s f13, f19, f17, f19, rmm
csrrs x17, fflags, x0
sll x17, x15, x19
xori x15, x18, 396
fmin.s f20, f17, f19
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
slli x20, x18, 5
fmadd.d f20, f18, f13, f13, rup
csrrs x13, fflags, x0
fmv.d.x f19, x17
csrrs x19, fflags, x0
fmsub.d f15, f16, f17, f18, rdn
csrrs x14, fflags, x0
li x16, -4211934112158578679
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval2, x16
flt.s x16, f17, f20
csrrs x15, fflags, x0
mulhsu x17, x20, x18
rem x13, x20, x14
fround.s f19, f14, dyn
csrrs x17, fflags, x0
fence.i
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x20, x19
divuw x14, x13, x18
fence.i
li x8, 2415919055
c.sd x15, 0(x8)
divu x20, x19, x19
fdiv.s f17, f20, f20, rdn
csrrs x20, fflags, x0
fence.i
rem x13, x13, x15
or x15, x19, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2003541285 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 711827120 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f20, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x14, f15, f16
csrrs x14, fflags, x0
fsub.s f20, f19, f16, rtz
csrrs x17, fflags, x0
fence.i
li x13, 19
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, fflags, x13
srai x14, x13, 38
fround.d f15, f19, dyn
csrrs x18, fflags, x0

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
