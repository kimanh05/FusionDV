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
li x13, 0x30c91643b6567170
li x14, 0xf61fe54c734cfff4
li x15, 0x911578fe8aca0c4a
li x16, 0x12abcb943914c81f
li x17, 0xd72c76c193336f16
li x18, 0x356a6edf9c2b4c49
li x19, 0xf1bd2fd96c9fe8fe
li x20, 0x5d5055e6a8972392
li x8, 0x60429cec54907618
fmv.d.x f13, x8
li x8, 0xbe210a6934c09c87
fmv.d.x f14, x8
li x8, 0xaa74a3ed0d83dc85
fmv.d.x f15, x8
li x8, 0xbbb457ac1b6731cf
fmv.d.x f16, x8
li x8, 0x1e24a1e063d0fdc5
fmv.d.x f17, x8
li x8, 0xc7ce8cb00e686378
fmv.d.x f18, x8
li x8, 0xc560f372edec3075
fmv.d.x f19, x8
li x8, 0x8f61b0487a80d4dc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1722591a0b5ce18
sd x10, 0(x9)
li x10, 0xa69f588cac9b059a
sd x10, 8(x9)
li x10, 0x66f7fd4e4fcf2c56
sd x10, 16(x9)
li x10, 0xc4df3f8048110dfe
sd x10, 24(x9)
li x10, 0xbf5a7f00c0be81e4
sd x10, 32(x9)
li x10, 0xe4a5682f4b5339f2
sd x10, 40(x9)
li x10, 0xa4d4312db5a4c84b
sd x10, 48(x9)
li x10, 0x328ecfd857d4e5d2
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
fltq.d x18, f19, f18
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x19, x13, 654
c.add x13, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x17, x20
fcvt.s.lu f14, x14, dyn
csrrs x13, fflags, x0
c.and x15, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x17, x20
li x10, 2415919045
c.sd x15, 16(x10)
fleq.d x18, f14, f13
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x17
mulw x16, x17, x18
fltq.s x16, f14, f18
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x14, x19, 1114
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919048
lwu x15, 12(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x17, x17, x14
fsgnj.d f18, f15, f18
csrrs x13, fflags, x0
srliw x15, x15, 13
c.slli x20, 1
c.ebreak
fsub.d f14, f18, f20, rup
csrrs x15, fflags, x0
fence.i
fence.i
flt.d x20, f18, f17
csrrs x20, fflags, x0
fminm.s f19, f18, f17
csrrs x19, fflags, x0
fmadd.s f16, f14, f19, f14, dyn
csrrs x14, fflags, x0
fcvt.d.l f15, x15, dyn
csrrs x18, fflags, x0
fence.i
fence.i
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
srlw x20, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f14, f15, f18, f13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
mulhu x17, x14, x15
fminm.s f14, f14, f19
csrrs x17, fflags, x0
rem x13, x17, x20
fsub.d f15, f17, f16, dyn
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, dyn
csrrs x15, fflags, x0
divw x19, x20, x14
fsgnj.s f17, f13, f13
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x16, x20
fltq.d x19, f17, f15
csrrs x19, fflags, x0
mulhsu x14, x20, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x16, fflags, x0
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x16, 1754
fence.i
fence.i
fclass.d x13, f18
csrrs x18, fflags, x0
fence.i
fleq.d x18, f13, f15
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x18, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.add x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1124805256
csrrc x14, dcsr, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919041
c.sdsp x20, 8(sp)
fcvt.l.d x20, f18, dyn
csrrs x17, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 6(x12)
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 18
fmul.d f13, f18, f18, rtz
csrrs x17, fflags, x0
fcvt.s.l f15, x16, rne
csrrs x17, fflags, x0
fmax.s f20, f14, f14
csrrs x15, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x10)
csrrs x14, fflags, x0
fcvt.d.l f19, x19, rtz
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x16, 23
csrrwi x13, mtval, 8
fcvt.lu.s x19, f19, dyn
csrrs x20, fflags, x0
fdiv.s f20, f16, f13, rdn
csrrs x14, fflags, x0
divu x15, x13, x18
fsqrt.s f16, f13, dyn
csrrs x18, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x14, x16, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, 13
li x11, 2415919056
lb x14, 6(x11)
feq.s x14, f18, f18
csrrs x15, fflags, x0
fminm.d f19, f19, f18
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand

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
