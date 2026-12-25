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
li x13, 0x127c1d8d2dff249a
li x14, 0x36bdfb2de884c574
li x15, 0xc7eb32fa1869bda9
li x16, 0xa894c35cb4a48e9d
li x17, 0x7d229e4821ab8a51
li x18, 0x6ce3a4ec242dd0f5
li x19, 0x83f804c346e7ec13
li x20, 0x5d4a180ea5967d17
li x8, 0x92cbc41d968768ce
fmv.d.x f13, x8
li x8, 0xd9013bd2a354aee5
fmv.d.x f14, x8
li x8, 0xc6df7c93b12e69b6
fmv.d.x f15, x8
li x8, 0x4f25565ac8ed2df
fmv.d.x f16, x8
li x8, 0x5e056b50f5334060
fmv.d.x f17, x8
li x8, 0xe84f12a5f0db9e10
fmv.d.x f18, x8
li x8, 0x72143a444c87e457
fmv.d.x f19, x8
li x8, 0xca1a858f23c9b724
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x80d49222786bb5e2
sd x10, 0(x9)
li x10, 0xfd3639bc8ed6be6
sd x10, 8(x9)
li x10, 0x19e1fb39db41770
sd x10, 16(x9)
li x10, 0x9d2c35269fba0931
sd x10, 24(x9)
li x10, 0xfdd0ef55547bdc67
sd x10, 32(x9)
li x10, 0x25128746f04dc7ff
sd x10, 40(x9)
li x10, 0x88b6df0e01ade7b6
sd x10, 48(x9)
li x10, 0xadd83ea1ece8bc3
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 3(x12)
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
lui x15, 532480
remu x14, x16, x16
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x16, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x18, x17, x16
csrrwi x16, dpc, 12
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x13
csrrwi x20, cycle, 25
froundnx.d f20, f18, rup
csrrs x13, fflags, x0
fence.i
remuw x14, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f16, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addw x15, x13
or x15, x13, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x17
li x11, 2415919042
fld f13, 4(x11)
csrrs x13, fflags, x0
fence.i
fcvt.d.l f16, x17, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f18, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x15, x14
li x11, 2415919057
c.sw x14, 4(x11)
li x11, 2415919034
fld f18, 7(x11)
csrrs x15, fflags, x0
csrrsi x18, fcsr, 11
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x20, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x14, fflags, x0
fmin.d f16, f17, f17
csrrs x18, fflags, x0
fence.i
fence.i
xori x20, x20, -318
fence.i
c.add x19, x17
li x8, 2415919053
fld f18, 16(x8)
csrrs x18, fflags, x0
li x13, 13
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, fflags, x13
fleq.s x13, f19, f15
csrrs x13, fflags, x0
csrrwi x17, frm, 6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3187991100 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
add x19, x14, x14
fmaxm.s f14, f19, f13
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f17, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919060
c.lwsp x13, 16(sp)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x13, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x15, 11
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.wu f13, x14
csrrs x19, fflags, x0
fnmsub.s f16, f20, f18, f13, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x15, x15, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x13, 2
fcvt.s.l f14, x19, rup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 19
fnmadd.d f18, f16, f18, f18, rdn
csrrs x16, fflags, x0
fsgnjx.s f13, f18, f20
csrrs x14, fflags, x0
fltq.s x16, f16, f18
csrrs x19, fflags, x0
lui x19, 790528
fsgnjn.s f19, f14, f17
csrrs x18, fflags, x0
fnmsub.s f17, f14, f13, f15, rne
csrrs x14, fflags, x0
li x9, 2415919032
ld x15, 2(x9)
fmsub.d f15, f13, f15, f16, rne
csrrs x13, fflags, x0
fence.i
c.nop
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 2(x9)
fadd.s f13, f19, f19, rtz
csrrs x20, fflags, x0
li x2, 2415919057
c.ldsp x19, 8(sp)
fcvt.lu.d x19, f13, rdn
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x17, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x13, fflags, x0
c.lui x16, 0x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x15, 54
slti x20, x16, 1096
fsgnj.s f17, f17, f17
csrrs x15, fflags, x0
fence.i
fltq.s x15, f18, f19
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x16, x17, x18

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
