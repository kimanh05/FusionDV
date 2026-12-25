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
li x13, 0x98033ba3c95dc648
li x14, 0xc7df0782c8177735
li x15, 0x64894ec6b9b4b08c
li x16, 0x8ca134d58f82bdab
li x17, 0xd3a62f7534300062
li x18, 0x2b481378c47e20f4
li x19, 0xc5aeca73a0b51eea
li x20, 0x514d3b3cc289c89
li x8, 0x308087b69054637c
fmv.d.x f13, x8
li x8, 0x9618fcfffef8a999
fmv.d.x f14, x8
li x8, 0xf75d9dcef0fca967
fmv.d.x f15, x8
li x8, 0x73a9673ca89c399d
fmv.d.x f16, x8
li x8, 0x1f81529c81fe8e7c
fmv.d.x f17, x8
li x8, 0xb94a09890603dafd
fmv.d.x f18, x8
li x8, 0x3b0c99d174e716f0
fmv.d.x f19, x8
li x8, 0x15d215d9bc92190c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x220ca07460415afe
sd x10, 0(x9)
li x10, 0xa3a207b1f1821db4
sd x10, 8(x9)
li x10, 0x28e81dadd3f965cf
sd x10, 16(x9)
li x10, 0x96c869859985e291
sd x10, 24(x9)
li x10, 0x132eaebde371d100
sd x10, 32(x9)
li x10, 0x1d05ab1d71ab9678
sd x10, 40(x9)
li x10, 0xf163a76dafd2daf
sd x10, 48(x9)
li x10, 0x7bc92b64fe327e31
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
li x15, -3758329831276412421
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x13, mscratch, x15
li x15, 7805845868959677384
csrrs x16, dpc, x15
fcvt.s.l f15, x17, dyn
csrrs x18, fflags, x0
slti x16, x20, 1528
c.add x16, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rmm
csrrs x13, fflags, x0
fmadd.s f18, f20, f20, f13, rdn
csrrs x20, fflags, x0
fmv.w.x f18, x14
csrrs x19, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, rmm
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x20
c.ebreak
fmul.s f20, f14, f15, dyn
csrrs x20, fflags, x0
c.mv x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f14, f16, f16, dyn
csrrs x16, fflags, x0
fmul.d f16, f13, f15, rtz
csrrs x14, fflags, x0
fcvt.w.s x20, f15, dyn
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x20
mulh x17, x13, x17
li x8, 2415919045
sh x16, 15(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulw x14, x20, x15
fltq.d x19, f17, f19
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x17, x17
divw x17, x14, x13
li x12, 2415919062
c.lw x14, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
c.addi16sp sp, 16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x19
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x20, x19
fmaxm.s f14, f18, f13
csrrs x13, fflags, x0
ori x16, x13, -1632
c.lui x16, 0xffff9
fence.i
divu x16, x20, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, dyn
csrrs x14, fflags, x0
fleq.s x13, f16, f18
csrrs x17, fflags, x0
li x2, 2415919062
c.lwsp x19, 0(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
and x14, x14, x13
fcvt.d.l f17, x20, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x16, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, -22
srliw x17, x16, 29
fnmsub.d f17, f15, f17, f17, dyn
csrrs x20, fflags, x0
fround.d f17, f14, rup
csrrs x14, fflags, x0
andi x19, x17, -465
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x20, rup
csrrs x16, fflags, x0
fcvtmod.w.d x15, f20, rtz
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, rdn
csrrs x13, fflags, x0
li x9, 2415919071
fsd f20, 12(x9)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.l f18, x18, rdn
csrrs x20, fflags, x0
fence.i
slliw x17, x16, 0
add x18, x20, x14
c.addw x14, x14
li x19, 7266106491325968964
csrrs x15, dpc, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x17, x14, x16
fnmadd.s f16, f14, f19, f16, rdn
csrrs x20, fflags, x0
li x2, 2415919051
c.ldsp x15, 0(sp)
div x17, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi16sp sp, 16
fence.i
fcvt.l.d x13, f17, dyn
csrrs x16, fflags, x0
c.add x15, x20
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 6(x9)
csrrsi x16, instret, 24
fence.i
fsub.s f16, f17, f13, rmm
csrrs x19, fflags, x0
li x12, 2415919054
c.sd x15, 0(x12)
fmsub.s f15, f14, f15, f16, rup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f15, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 10(x9)
fadd.d f19, f19, f15, dyn
csrrs x14, fflags, x0
mulw x16, x18, x14
fence.i
li x12, 2415919045
fsd f19, 2(x12)
csrrs x18, fflags, x0
fminm.d f19, f13, f13
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919052
lbu x13, 14(x11)
csrrci x18, fflags, 19
csrrsi x20, frm, 3
srlw x17, x20, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 6761002928070783590 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 5065211559053048541 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f20, f17, rdn # Post data-sensitive cleanup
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
