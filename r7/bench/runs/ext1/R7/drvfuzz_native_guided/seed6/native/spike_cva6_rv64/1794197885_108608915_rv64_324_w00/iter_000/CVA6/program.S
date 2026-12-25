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
li x13, 0x696d152e132e8792
li x14, 0x3fedec800717524
li x15, 0xa258304e7669602f
li x16, 0x5c46645f5fe79601
li x17, 0xb5a655d300482533
li x18, 0x28be5fd4bd880f5e
li x19, 0x46dc52b6bb3e4487
li x20, 0x21995b4d473e348a
li x8, 0x7ab87edd9ba761e1
fmv.d.x f13, x8
li x8, 0x4a15d9e110fb3fc6
fmv.d.x f14, x8
li x8, 0x291cc32bec51643
fmv.d.x f15, x8
li x8, 0xabba04739fad0005
fmv.d.x f16, x8
li x8, 0x5a87a6d1cb500ab
fmv.d.x f17, x8
li x8, 0xf4a1fe706595355e
fmv.d.x f18, x8
li x8, 0xa5db9bc513d45498
fmv.d.x f19, x8
li x8, 0x37420685ce8ffd59
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7a0154b7ab9a94bf
sd x10, 0(x9)
li x10, 0x8a25c5d57053287e
sd x10, 8(x9)
li x10, 0x460a4c85603d5bf9
sd x10, 16(x9)
li x10, 0xae2640a8dc5f39b0
sd x10, 24(x9)
li x10, 0xe05b59c0200b6248
sd x10, 32(x9)
li x10, 0xcddb5ad30a774967
sd x10, 40(x9)
li x10, 0x853f359ae94a74f6
sd x10, 48(x9)
li x10, 0xfa55e85295b11d4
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
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x20, x19
fmin.s f19, f15, f14
csrrs x13, fflags, x0
and x13, x19, x17
mulhsu x18, x16, x18
mulhu x13, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
addiw x19, x16, 1748
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x14, 1453
fdiv.s f14, f19, f15, dyn
csrrs x13, fflags, x0
fmin.s f19, f18, f15
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x16
slliw x13, x16, 31
fcvt.d.l f15, x17, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f19, 256.0
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x13, -1797
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
remuw x17, x13, x15
sltiu x15, x18, 977
fsgnjn.d f20, f16, f18
csrrs x17, fflags, x0
fence.i
fence.i
li x13, -3782254896772024515
csrrs x16, cycle, x13
li x12, 2415919070
c.ld x14, 8(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x13, fflags, x0
c.subw x13, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
c.nop
fcvt.s.l f19, x18, rne
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x17, x17, x16
subw x19, x15, x20
li x2, 2415919036
c.lwsp x20, 0(sp)
fli.d f16, 0.4375
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x14, f16
csrrs x15, fflags, x0
froundnx.d f13, f16, rne
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x19
fence.i
fence.i
c.li x13, -27
rem x19, x15, x15
addi x16, x13, 492
fence.i
fmaxm.s f13, f20, f20
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x13, x19, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x15, x17, -933
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f20, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvtmod.w.d x15, f17, rtz
csrrs x14, fflags, x0
li x9, 2415919032
c.sd x15, 0(x9)
fence.i
remw x16, x14, x19
ori x15, x18, 880
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
c.xor x13, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f16, f19, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, 1365
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 15(x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 8(sp)
remu x20, x20, x19
lui x17, 212992
fence.i
fadd.s f16, f13, f14, rtz
csrrs x20, fflags, x0
li x9, 2415919067
flw f13, 12(x9)
csrrs x19, fflags, x0
li x12, 2415919039
fld f19, 3(x12)
csrrs x19, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.s.lu f14, x14, dyn
csrrs x13, fflags, x0
fdiv.s f20, f18, f15, dyn
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, rtz
csrrs x15, fflags, x0
fmin.d f13, f16, f15
csrrs x13, fflags, x0
csrrci x20, mtval2, 7
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x20, x19, x20
c.mv x18, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup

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
