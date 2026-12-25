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
li x13, 0x647f0d79579edd54
li x14, 0xcb769c4311719cff
li x15, 0xeaa562872705b474
li x16, 0xddb9ee1bc4d28c96
li x17, 0xcdcc193bd15c570a
li x18, 0x2a3bdb44b8340920
li x19, 0x2bbe7c26843ba20a
li x20, 0x65230664814a60ca
li x8, 0x55ed3279f0c0cf71
fmv.d.x f13, x8
li x8, 0xabc0ef48a7d34a83
fmv.d.x f14, x8
li x8, 0xe0e2073a557db94b
fmv.d.x f15, x8
li x8, 0x44efe3facb7cc10c
fmv.d.x f16, x8
li x8, 0x9b27edd23555014
fmv.d.x f17, x8
li x8, 0x33ea451b6d89e96a
fmv.d.x f18, x8
li x8, 0xe0fbf8801c26a55d
fmv.d.x f19, x8
li x8, 0x4e3599e35f523ec1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe90cbd2f5618efde
sd x10, 0(x9)
li x10, 0xa9a6a44cc691b229
sd x10, 8(x9)
li x10, 0xe0497b6a5c047820
sd x10, 16(x9)
li x10, 0x6f5153406b752605
sd x10, 24(x9)
li x10, 0x39b52ad6cb90f88c
sd x10, 32(x9)
li x10, 0x1e1ed7f0c4a9776e
sd x10, 40(x9)
li x10, 0x149f2f172a920e13
sd x10, 48(x9)
li x10, 0x3aaa0be2215729a8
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
fdiv.s f19, f13, f13, rne
csrrs x20, fflags, x0
li x8, 2415919057
c.sw x15, 8(x8)
fsgnjn.d f13, f15, f18
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x13, x13
fli.s f15, 0.625
csrrs x13, fflags, x0
rem x20, x17, x16
div x20, x17, x14
fmul.s f15, f18, f16, rup
csrrs x16, fflags, x0
fnmsub.d f15, f15, f18, f18, dyn
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f13, f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f19, f13, f15, f20, dyn
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x20, x15
li x2, 2415919033
c.swsp x13, 16(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sub x18, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x13, 27
fence.i
fence.i
fround.s f17, f14, dyn
csrrs x17, fflags, x0
fcvt.w.d x20, f18, rtz
csrrs x13, fflags, x0
fmaxm.s f16, f16, f16
csrrs x15, fflags, x0
remuw x15, x19, x15
slt x18, x16, x20
fence.i
li x2, 2415919041
c.swsp x20, 8(sp)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x11)
flt.d x13, f13, f13
csrrs x19, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 6(x11)
fcvt.s.l f16, x17, rtz
csrrs x17, fflags, x0
fclass.s x20, f14
csrrs x18, fflags, x0
fadd.d f17, f17, f16, rtz
csrrs x18, fflags, x0
li x9, 2415919047
lb x17, 6(x9)
fmsub.s f20, f17, f15, f15, rtz
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 11(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
c.addi16sp sp, 16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, -1521
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x18, x18
fltq.s x20, f13, f16
csrrs x20, fflags, x0
rem x14, x13, x17
c.subw x14, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
li x2, 2415919065
c.sdsp x20, 16(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919037
c.swsp x20, 0(sp)
li x15, 8193934157234826517
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrs x13, time, x15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.s x14, f17, dyn
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x18
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 12(x8)
csrrs x17, fflags, x0
srliw x15, x20, 24
fmul.d f20, f19, f17, rdn
csrrs x16, fflags, x0
fminm.d f18, f13, f19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x16, x17
li x8, 2415919067
fsd f15, 14(x8)
csrrs x16, fflags, x0
li x15, -6877904640865064886
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrw x13, instret, x15
c.mv x20, x15
fsqrt.d f14, f16, rne
csrrs x16, fflags, x0
remuw x20, x19, x17
c.srai x14, 2
li x11, 2415919035
lw x17, 6(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 11(x9)
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x18
fsub.s f20, f17, f18, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x13
fcvt.s.wu f17, x14, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fadd.s f18, f20, f19, rtz
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x15, x20
fmaxm.s f19, f16, f15
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x19
fence.i
feq.d x17, f15, f17
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x17, 683
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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
