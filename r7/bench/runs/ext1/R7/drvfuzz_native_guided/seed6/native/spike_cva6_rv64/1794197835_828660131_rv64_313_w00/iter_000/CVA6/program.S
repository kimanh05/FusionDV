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
li x13, 0x2294bc07467e2fa8
li x14, 0x7ea46da9a7feb72a
li x15, 0xfe3f2cafb6d41957
li x16, 0x4862a4774c4f04cb
li x17, 0x13c66ffc2ed3a733
li x18, 0x570a1a47ae55a2ec
li x19, 0x318ad9bc1af57f48
li x20, 0x923fe212b2aa6aa1
li x8, 0x34a26d4f3d229706
fmv.d.x f13, x8
li x8, 0xc719d262eb7a66b7
fmv.d.x f14, x8
li x8, 0x26a46c6ad8ffa883
fmv.d.x f15, x8
li x8, 0xd59b3339e5df17be
fmv.d.x f16, x8
li x8, 0xabd0f0862c1b0e41
fmv.d.x f17, x8
li x8, 0x6cef362e2a5f8569
fmv.d.x f18, x8
li x8, 0xdf454b0b619e76ad
fmv.d.x f19, x8
li x8, 0xf22e21b3c326ce9a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe49020e16b9c167c
sd x10, 0(x9)
li x10, 0x9f24aef66e020730
sd x10, 8(x9)
li x10, 0xfdfbd19da07ecbea
sd x10, 16(x9)
li x10, 0xedd13f8d41f16909
sd x10, 24(x9)
li x10, 0x316e4be8b6d83f08
sd x10, 32(x9)
li x10, 0xce650204679ceb52
sd x10, 40(x9)
li x10, 0x7441b501b08b08b2
sd x10, 48(x9)
li x10, 0xb09572d15e6a77e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x9, 2415919051
fld f17, 3(x9)
csrrs x18, fflags, x0
fltq.s x16, f20, f17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919044
c.sdsp x14, 8(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, rup
csrrs x19, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 8(x10)
c.lui x14, 0xffff8
slliw x20, x19, 29
feq.d x17, f14, f20
csrrs x16, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
div x16, x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
li x13, 1950141779592101577
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x16, mtval2, x13
slti x16, x17, -433
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x19
fli.s f20, 1.75
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x15
fence.i
fleq.s x16, f20, f20
csrrs x15, fflags, x0
li x11, 2415919071
fsw f16, 16(x11)
csrrs x14, fflags, x0
srli x15, x19, 40
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
fmul.d f17, f17, f18, rtz
csrrs x16, fflags, x0
li x8, 2415919062
flw f13, 5(x8)
csrrs x20, fflags, x0
fence.i
fence.i
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x14, x15
mul x15, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x14
fcvt.d.w f20, x18
csrrs x18, fflags, x0
fcvt.s.lu f13, x19, dyn
csrrs x14, fflags, x0
fcvt.d.l f13, x19, dyn
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 16(x10)
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -3
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
slti x20, x16, -47
fmaxm.s f16, f13, f19
csrrs x15, fflags, x0
remuw x19, x20, x13
fence.i
fence.i
fcvt.s.d f13, f14, rne
csrrs x18, fflags, x0
fsub.d f18, f16, f17, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x19, x16, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, dyn
csrrs x19, fflags, x0
fnmadd.d f13, f19, f13, f18, rmm
csrrs x14, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
c.subw x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2052507737 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 305083235 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence or, r
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f17, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f20, f19, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addw x15, x14, x17
li x2, 2415919060
c.swsp x14, 16(sp)
c.sub x13, x14
fsgnjn.s f16, f14, f14
csrrs x19, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x11)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.mv x20, x16
fmul.s f19, f20, f19, rmm
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x19, x20
slliw x17, x17, 19
and x16, x13, x13
fcvt.l.d x19, f14, rmm
csrrs x18, fflags, x0
div x16, x20, x19
fminm.d f15, f13, f18
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 0(sp)
fmaxm.s f18, f17, f15
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 4(x8)
c.mv x20, x16
slli x18, x17, 15
fcvt.d.lu f16, x15, rup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x18, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, dyn
csrrs x16, fflags, x0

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
