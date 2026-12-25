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
li x13, 0xefa8552bd0abcab4
li x14, 0x849c4986ade76b76
li x15, 0xf835add4917284ea
li x16, 0xefec4c19542a60c9
li x17, 0xfb23ab416b1cf576
li x18, 0x5c259858bd43a1c4
li x19, 0x221004462078fa58
li x20, 0x2ee77090cc274996
li x8, 0x32fe30ed6c6b09e3
fmv.d.x f13, x8
li x8, 0x747d1a04eb05b823
fmv.d.x f14, x8
li x8, 0xb284b5918cbfae49
fmv.d.x f15, x8
li x8, 0xef41ad66e6db934a
fmv.d.x f16, x8
li x8, 0x698a9a561be374c7
fmv.d.x f17, x8
li x8, 0xb363bd94c457377d
fmv.d.x f18, x8
li x8, 0x1da13378bd471cf1
fmv.d.x f19, x8
li x8, 0x4c55f307b68ec9ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5db422c6f827fe1f
sd x10, 0(x9)
li x10, 0x2a884b44fa696700
sd x10, 8(x9)
li x10, 0xd53c2cdc6af49e9a
sd x10, 16(x9)
li x10, 0xffdd182f2988781
sd x10, 24(x9)
li x10, 0x6ed945abaaf01dd6
sd x10, 32(x9)
li x10, 0x236001856317c4ad
sd x10, 40(x9)
li x10, 0x51ea8c2ec3c91b71
sd x10, 48(x9)
li x10, 0x15592376af6ef8b4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x2, 2415919049
c.ldsp x14, 0(sp)
fle.d x20, f14, f14
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x15, x17
fcvt.s.lu f16, x16, rtz
csrrs x18, fflags, x0
fadd.s f18, f17, f18, dyn
csrrs x13, fflags, x0
fcvt.d.s f17, f19
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x19
fcvt.d.s f13, f19
csrrs x16, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 7(x10)
csrrs x13, fflags, x0
fmul.s f20, f14, f14, rtz
csrrs x17, fflags, x0
fence.i
fmax.s f16, f16, f16
csrrs x16, fflags, x0
li x17, -3843498575706736053
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch0, x17
fmin.d f15, f16, f17
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8047439972791841553 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8617779730746343357 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x17, x18, x18
slti x18, x14, 1201
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x20, f20, rup
csrrs x16, fflags, x0
fence.i
div x20, x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
remu x16, x18, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x20
li x8, 2415919062
lhu x17, 1(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 62
li x20, -1 # SDModel boundary_value: integer boundary operand
sub x20, x20, x19
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 15(x11)
divw x14, x18, x17
li x2, 2415919047
c.swsp x13, 16(sp)
slt x13, x19, x17
mulhsu x18, x18, x20
fcvt.w.d x13, f14, rne
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x16, x18
fadd.s f19, f20, f20, rmm
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2218832224 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 14(x11)
fleq.s x16, f19, f14
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 4(x12)
csrrs x14, fflags, x0
fence.i
mulhu x13, x16, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 0(x11)
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x13, x17, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 4
c.lui x17, 0xfffee
fmul.d f19, f16, f16, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srliw x14, x18, 5
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x15
c.li x14, -9
li x14, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x19
fle.s x13, f17, f17
csrrs x17, fflags, x0
c.li x16, -25
fdiv.s f14, f19, f13, dyn
csrrs x14, fflags, x0
fround.s f13, f18, rup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -27
remuw x17, x16, x13
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x15
c.mv x13, x19
li x8, 2415919043
sb x14, 13(x8)
fli.d f16, 16.0
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
flt.s x15, f20, f13
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x13
fli.d f18, 1.25
csrrs x14, fflags, x0
li x12, 2415919049
fld f18, 12(x12)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x15, x16, x13
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
c.slli x17, 38
fence.i
srli x20, x18, 30
fmv.x.d x17, f17
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x10, 2415919049
flw f16, 14(x10)
csrrs x15, fflags, x0
li x20, 2508035042180471022
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x17, cycle, x20
fence.i
fle.d x18, f19, f20
csrrs x16, fflags, x0
subw x19, x18, x15
csrrsi x20, mtval, 16
c.mv x14, x19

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
