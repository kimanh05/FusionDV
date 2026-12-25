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
li x13, 0x6fad520724955ca9
li x14, 0xcce4e0ede22045f6
li x15, 0xb8675c9e3b9f1707
li x16, 0xf0294cb533cec6af
li x17, 0x2f01031d21701b53
li x18, 0xb1e969056f8dfc90
li x19, 0x7ea1cb4ae14de24f
li x20, 0x8ffae0cde0a987aa
li x8, 0x3d28211203a45d6
fmv.d.x f13, x8
li x8, 0xb8bcbb37d07152f5
fmv.d.x f14, x8
li x8, 0x564870b7b469ee5c
fmv.d.x f15, x8
li x8, 0x44ff7dd9848fffce
fmv.d.x f16, x8
li x8, 0x27f9939309396baf
fmv.d.x f17, x8
li x8, 0x795a58135b25b0b5
fmv.d.x f18, x8
li x8, 0x3f3195a2700f0cf9
fmv.d.x f19, x8
li x8, 0x952e34476571a1d3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcb44f75127afef9c
sd x10, 0(x9)
li x10, 0x9088b9eae2ca6618
sd x10, 8(x9)
li x10, 0x2a384a6accc86ba8
sd x10, 16(x9)
li x10, 0xf870d3d11605ee2b
sd x10, 24(x9)
li x10, 0x5625f423d261196f
sd x10, 32(x9)
li x10, 0xb3d4e7eaf1573894
sd x10, 40(x9)
li x10, 0xce8f4d8000ebd1aa
sd x10, 48(x9)
li x10, 0x82704a7f6426bcf7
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli x18, x20, 42
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.s f17, f20, f20
csrrs x16, fflags, x0
li x2, 2415919057
c.swsp x15, 16(sp)
fminm.d f14, f18, f14
csrrs x20, fflags, x0
li x9, 2415919060
fld f20, 4(x9)
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x14, 33
fence.i
c.and x13, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x17, x16
fence.i
divuw x20, x14, x20
c.slli x16, 9
fmaxm.s f17, f19, f19
csrrs x13, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x20
c.or x15, x13
mulhsu x19, x20, x18
fence.i
or x17, x18, x16
fsgnjx.d f20, f19, f17
csrrs x16, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1417629184 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
addiw x16, x18, 1504
div x19, x15, x20
c.sub x15, x15
fence.i
fence ow, ow
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 0(x9)
csrrwi x17, fflags, 2
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x15
sltiu x15, x17, -310
fadd.s f13, f19, f19, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f13, f18, f16, f15, rup
csrrs x20, fflags, x0
fleq.d x19, f18, f17
csrrs x19, fflags, x0
c.li x17, -9
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, rmm
csrrs x20, fflags, x0
divuw x16, x19, x13
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, -11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, rdn
csrrs x19, fflags, x0
fnmadd.s f13, f15, f17, f20, rmm
csrrs x17, fflags, x0
fsub.d f19, f16, f20, dyn
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.l f19, x17, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 6(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhsu x16, x18, x13
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x16, rmm
csrrs x17, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 16(x10)
slliw x15, x18, 10
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x17
li x8, 2415919062
sh x17, 10(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, 22
fround.d f14, f16, rtz
csrrs x17, fflags, x0
csrrci x19, mscratch, 7
fnmadd.d f20, f14, f15, f19, rne
csrrs x13, fflags, x0
fcvt.lu.d x20, f20, rne
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x17, f19, f20
csrrs x19, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
mul x18, x20, x16
c.subw x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, 1003
or x15, x15, x19
fence.i
csrrsi x18, cycle, 26
csrrsi x13, mtval, 18
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 4(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x16, x14, -1138
fcvt.d.wu f18, x14
csrrs x20, fflags, x0
fcvt.lu.s x19, f18, dyn
csrrs x17, fflags, x0
fcvt.l.d x15, f16, dyn
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 57
fcvt.s.w f13, x15, dyn
csrrs x19, fflags, x0
fcvt.wu.d x17, f16, rne
csrrs x18, fflags, x0
fcvt.d.s f17, f20
csrrs x13, fflags, x0
froundnx.s f20, f15, dyn
csrrs x16, fflags, x0
remw x17, x14, x20
div x14, x15, x13
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x17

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
