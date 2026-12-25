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
li x13, 0x2f3c6bc98ee58335
li x14, 0x217b28cfc3892f2c
li x15, 0x916884d2a704cb0c
li x16, 0xa7e9ad42d4dc647f
li x17, 0xb81e339b84680c2
li x18, 0xc7f00fc04563e2a1
li x19, 0xcbd3ce1c564fe897
li x20, 0x65c7b2f745204b74
li x8, 0xc4cba5b4e9bb26b
fmv.d.x f13, x8
li x8, 0xb022cdd78eeb6974
fmv.d.x f14, x8
li x8, 0xb10a808a0d8258b9
fmv.d.x f15, x8
li x8, 0x63939cb34b425e08
fmv.d.x f16, x8
li x8, 0xbea10556cc2e6383
fmv.d.x f17, x8
li x8, 0x565f5458c19e1d9f
fmv.d.x f18, x8
li x8, 0xc59bab61e84f2bf9
fmv.d.x f19, x8
li x8, 0x2caafa6bdb2fba0f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x711a5deb7f426964
sd x10, 0(x9)
li x10, 0xcdc6a6910c3865d1
sd x10, 8(x9)
li x10, 0xbdc0f6030aa2c738
sd x10, 16(x9)
li x10, 0x47288c70812b737a
sd x10, 24(x9)
li x10, 0x5cfef117334d6def
sd x10, 32(x9)
li x10, 0xd35c75a8fd680ae2
sd x10, 40(x9)
li x10, 0x781f4fdce5b149de
sd x10, 48(x9)
li x10, 0x7cbe7362e4ff1938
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
fence.i
li x12, 2415919049
lb x14, 0(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x17, f13, f17
csrrs x20, fflags, x0
li x2, 2415919034
c.ldsp x13, 8(sp)
fcvtmod.w.d x18, f13, rtz
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fence.i
fmax.s f16, f20, f20
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x13
fsub.d f16, f20, f16, dyn
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
sll x16, x20, x13
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x19, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x20, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x8)
mulhsu x20, x18, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
remuw x16, x20, x18
remuw x16, x16, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
fltq.d x16, f14, f13
csrrs x14, fflags, x0
remuw x17, x14, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x20, x18, -1448
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x13
fcvt.s.l f16, x14, rne
csrrs x20, fflags, x0
c.lui x18, 0xffffa
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x17, x18
fence.i
fcvt.s.l f17, x13, rup
csrrs x19, fflags, x0
li x9, 2415919045
fld f18, 2(x9)
csrrs x17, fflags, x0
li x14, 8195299273701327985
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x14, dscratch1, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 26
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x14
csrrs x15, fflags, x0
fcvt.lu.s x19, f15, dyn
csrrs x16, fflags, x0
mulh x15, x18, x18
fcvt.s.w f20, x16, rmm
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x14, fflags, x0
fence.i
li x9, 2415919039
c.lw x15, 8(x9)
c.xor x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x18, x16, x20
c.sub x14, x15
fence.i
li x10, 2415919036
fsd f14, 10(x10)
csrrs x13, fflags, x0
fmsub.d f20, f16, f19, f14, rup
csrrs x13, fflags, x0
c.addi x17, 26
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
srliw x16, x13, 9
c.nop
div x18, x17, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.d f16, f14, f17
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, dyn
csrrs x19, fflags, x0
c.xor x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919043
lbu x16, 12(x11)
lui x17, 368640
fcvt.d.lu f18, x16, rup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x14, x19
fdiv.s f14, f18, f15, rdn
csrrs x20, fflags, x0
fence.i
divu x19, x14, x19
xori x14, x19, 648
fclass.s x19, f18
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x19
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9159865245093808784 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8525287844097634034 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f14, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x18, f19, f15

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
