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
li x13, 0x746c140c3ada0095
li x14, 0xbabebb13e37c2608
li x15, 0xcee373ee894fd05d
li x16, 0x6ee62547882c5bfe
li x17, 0xfab4c94b1adc0d28
li x18, 0xdaba21f1433c11c0
li x19, 0xa1d95164a635f76
li x20, 0x9404c8f03153bae6
li x8, 0x3793a68fa2193a5c
fmv.d.x f13, x8
li x8, 0xa931c1a3f03c85f4
fmv.d.x f14, x8
li x8, 0x786a1834344698b
fmv.d.x f15, x8
li x8, 0x8eb3d3fe7987158c
fmv.d.x f16, x8
li x8, 0x4911dd7e5e72c48b
fmv.d.x f17, x8
li x8, 0x279a432dd3f55105
fmv.d.x f18, x8
li x8, 0x151fb8ccc569ed89
fmv.d.x f19, x8
li x8, 0xdd6dc70597bb7180
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf1fabfbc3f24b9d3
sd x10, 0(x9)
li x10, 0x72e57e7225452a8
sd x10, 8(x9)
li x10, 0x92dcdca618403071
sd x10, 16(x9)
li x10, 0xfe169cc9efad103e
sd x10, 24(x9)
li x10, 0x1dec8c897b400f3c
sd x10, 32(x9)
li x10, 0x4c71e91ef428dd7b
sd x10, 40(x9)
li x10, 0x64d6a231c73d4faa
sd x10, 48(x9)
li x10, 0x70478cf06511ea0b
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
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 6(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fclass.d x19, f17
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x13, x20
fleq.s x20, f18, f20
csrrs x17, fflags, x0
li x12, 2415919048
c.lw x14, 8(x12)
fround.d f20, f19, dyn
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x16, x16
fmaxm.s f20, f20, f17
csrrs x18, fflags, x0
fence.i
fcvt.s.wu f18, x20, rtz
csrrs x17, fflags, x0
li x2, 2415919050
c.swsp x15, 0(sp)
fence.i
fcvt.s.wu f16, x16, dyn
csrrs x15, fflags, x0
c.li x19, -9
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x15, x20
li x10, 2415919049
lwu x17, 16(x10)
csrrwi x16, mscratch, 3
fcvt.d.lu f13, x18, dyn
csrrs x14, fflags, x0
slt x15, x16, x20
remw x18, x14, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x16, x17
fcvt.lu.s x16, f15, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 2
li x8, 2415919048
c.sw x15, 0(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x19, x15
c.mv x17, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x13, x13
fclass.s x15, f15
csrrs x19, fflags, x0
fsgnjn.d f15, f13, f15
csrrs x20, fflags, x0
fsub.s f16, f19, f19, rup
csrrs x20, fflags, x0
c.subw x15, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x17, 7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x18, 5
fli.s f18, 16.0
csrrs x19, fflags, x0
mulhu x16, x13, x18
fmul.s f20, f16, f15, dyn
csrrs x18, fflags, x0
fence.i
rem x20, x15, x14
fclass.d x17, f19
csrrs x19, fflags, x0
li x8, 2415919048
ld x17, 0(x8)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x17, x20, x14
c.lui x17, 0x2
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x19
srl x14, x16, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.srli x15, 61
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 6(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x16
fmadd.d f13, f16, f20, f13, dyn
csrrs x15, fflags, x0
fence.i
slli x17, x16, 37
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x19, x14, x15
fence.i
csrrsi x18, dpc, 19
fsgnj.d f20, f14, f13
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x16, x13, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 24
fnmadd.d f16, f15, f20, f16, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x15, x13, x14
fence.i
fnmsub.d f19, f13, f13, f18, dyn
csrrs x16, fflags, x0
fcvt.d.w f19, x13
csrrs x14, fflags, x0
csrrci x15, cycle, 18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addi x13, x17, -766
div x13, x15, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x20, 35
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, dyn
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f13, x19, rne
csrrs x20, fflags, x0
fence.i
fli.d f17, 0.4375
csrrs x14, fflags, x0
fsgnjn.s f15, f17, f15
csrrs x18, fflags, x0
fmin.d f18, f15, f13
csrrs x16, fflags, x0
li x19, 29
csrrw x15, fflags, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x15, x13
mulhu x13, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3043604469 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 45490877 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919067
lbu x14, 10(x9)
c.xor x13, x13
sllw x19, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srai x14, 17
c.slli x14, 7
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 5(x11)
csrrs x13, fflags, x0
li x14, 8
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x16, fflags, x14
fence.tso
fltq.s x16, f19, f19
csrrs x17, fflags, x0
fli.s f13, 0x1.0p-16
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup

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
