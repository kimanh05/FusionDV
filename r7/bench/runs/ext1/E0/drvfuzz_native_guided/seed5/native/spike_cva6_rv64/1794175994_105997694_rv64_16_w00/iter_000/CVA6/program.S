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
li x13, 0x139500fe45b98da5
li x14, 0x4c23f2b597810e31
li x15, 0x9e74c6fc80c8de04
li x16, 0x9722c7b40df37d92
li x17, 0xe0135c9bec8b1a26
li x18, 0xef115db8280c2a7b
li x19, 0x2a3a848aeb55b26a
li x20, 0xeb0396e5d54f7cf5
li x8, 0xef6a57d7b223e559
fmv.d.x f13, x8
li x8, 0x2cef41393cd46163
fmv.d.x f14, x8
li x8, 0x37ad42b4492ec06
fmv.d.x f15, x8
li x8, 0x3b116486e5a2f1ca
fmv.d.x f16, x8
li x8, 0xf77fd3b7f731ffca
fmv.d.x f17, x8
li x8, 0xcec19e4e55e66710
fmv.d.x f18, x8
li x8, 0x717df3764c633919
fmv.d.x f19, x8
li x8, 0xb2273da648e40df9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x438044289c9df986
sd x10, 0(x9)
li x10, 0xe7fbf51ee5588dac
sd x10, 8(x9)
li x10, 0xdb147b6b227af9cc
sd x10, 16(x9)
li x10, 0xce5f4b916ddb6d04
sd x10, 24(x9)
li x10, 0xf74d16a17c77b2a7
sd x10, 32(x9)
li x10, 0xf3912f93015ce31d
sd x10, 40(x9)
li x10, 0xe18cdbdb42d830cf
sd x10, 48(x9)
li x10, 0x382cb08dc48e1a86
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
fcvt.w.s x19, f18, rdn
csrrs x15, fflags, x0
fence.i
fminm.s f14, f16, f20
csrrs x16, fflags, x0
li x10, 2415919072
c.sd x13, 8(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x15, x20
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x20, -161
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sub x17, x20, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, rne
csrrs x14, fflags, x0
c.srli x14, 55
and x16, x13, x17
c.lui x20, 0xa
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x18, x15, x19
fence.i
fadd.d f20, f16, f15, dyn
csrrs x14, fflags, x0
fmin.d f16, f20, f15
csrrs x19, fflags, x0
fcvt.lu.d x15, f20, dyn
csrrs x16, fflags, x0
mulw x13, x13, x15
rem x17, x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, dyn
csrrs x20, fflags, x0
fmaxm.d f13, f14, f19
csrrs x14, fflags, x0
rem x13, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 992469410 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 874769676 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f15, f18, f18, f20, dyn
csrrs x17, fflags, x0
li x9, 2415919052
fsw f13, 7(x9)
csrrs x18, fflags, x0
fence.i
mulhsu x19, x17, x18
fcvt.lu.d x20, f18, dyn
csrrs x13, fflags, x0
rem x20, x18, x19
fmul.s f19, f20, f19, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraiw x15, x13, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
srliw x17, x17, 18
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x15
li x10, 2415919039
lb x20, 12(x10)
fence.i
fmin.d f16, f14, f18
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 10
li x12, 2415919050
sb x16, 4(x12)
fence.i
fli.d f16, 128.0
csrrs x15, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 4(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x14
fsgnj.d f16, f16, f16
csrrs x20, fflags, x0
fleq.s x15, f16, f17
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
fmv.d.x f15, x19
csrrs x19, fflags, x0
sllw x16, x15, x15
sra x15, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.d.wu f16, x13
csrrs x20, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fnmadd.s f18, f14, f19, f13, rtz
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f19, f14, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.s f17, f17, f19, dyn
csrrs x19, fflags, x0
csrrci x16, dpc, 3
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f14, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033
c.ldsp x15, 16(sp)
mulhsu x15, x13, x19
li x20, -4264982166789342700
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch0, x20
fence.i
c.ebreak
sltiu x17, x14, 552
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 55
fadd.d f17, f19, f20, rne
csrrs x15, fflags, x0
remuw x19, x18, x14
divu x20, x14, x19
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x13, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 17
or x16, x16, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x16
csrrwi x19, time, 27
fsgnj.s f13, f14, f16
csrrs x16, fflags, x0
c.and x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 9(x12)
fmsub.d f14, f13, f14, f15, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x16
fcvt.wu.d x15, f14, dyn
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 3(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0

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
