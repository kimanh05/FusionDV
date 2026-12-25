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
li x13, 0xe68bb570cd94a89c
li x14, 0x4106a8fb9e99fdb8
li x15, 0xe8ae868a7a47fa2f
li x16, 0x940895512dfbf2d5
li x17, 0xac0f040fd92e6976
li x18, 0x908f0e909032f3e7
li x19, 0xb652e265e318dba
li x20, 0xbc9d4b0842f894ab
li x8, 0x7a445151f03c16ed
fmv.d.x f13, x8
li x8, 0xfafb4e68ce8a6a7d
fmv.d.x f14, x8
li x8, 0x9f80f3e2526ee4b1
fmv.d.x f15, x8
li x8, 0xa66a7d71701cc200
fmv.d.x f16, x8
li x8, 0x6058a7453ad98f99
fmv.d.x f17, x8
li x8, 0x30bfb5e8dafd9157
fmv.d.x f18, x8
li x8, 0xed4e4948df9333cf
fmv.d.x f19, x8
li x8, 0x9856f57442ef995a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb2cd6671491a8158
sd x10, 0(x9)
li x10, 0x65adf9206387e388
sd x10, 8(x9)
li x10, 0xddccd9715004df87
sd x10, 16(x9)
li x10, 0xba04b3657c11f31c
sd x10, 24(x9)
li x10, 0xd08b8c5ea30e0b97
sd x10, 32(x9)
li x10, 0x52357d4ee9402f6c
sd x10, 40(x9)
li x10, 0x8442be44ed4bd9c1
sd x10, 48(x9)
li x10, 0xc21a5347198e85d9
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
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x18, x16
fltq.d x20, f14, f18
csrrs x20, fflags, x0
fmax.d f15, f20, f16
csrrs x16, fflags, x0
li x10, 2415919061
fsd f15, 0(x10)
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x9)
c.li x18, -15
li x2, 2415919046
c.sdsp x19, 0(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x16, x19, x15
fcvt.lu.s x20, f18, dyn
csrrs x20, fflags, x0
fli.s f16, 2.0
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.subw x14, x14
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 13(x8)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulh x14, x17, x19
mul x16, x13, x15
fcvt.l.s x13, f18, dyn
csrrs x18, fflags, x0
fcvt.lu.d x20, f13, rne
csrrs x17, fflags, x0
li x18, -8929188844570389700
csrrs x13, instret, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x11)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 7(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
xor x20, x16, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x20, x14
fcvt.d.lu f17, x16, rdn
csrrs x19, fflags, x0
li x17, 1
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, frm, x17
remu x16, x20, x19
li x20, 8204667256572610160
csrrw x19, dpc, x20
fli.d f19, 0.875
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
remuw x19, x13, x13
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x16, x16
fence.i
li x12, 2415919033
flw f16, 6(x12)
csrrs x15, fflags, x0
c.li x16, 17
li x17, 3
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, frm, x17
fli.s f13, 1.75
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 4
fmsub.d f20, f13, f15, f20, rup
csrrs x15, fflags, x0
fence.i
fround.s f15, f18, dyn
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
fcvt.s.lu f13, x20, rmm
csrrs x18, fflags, x0
fence.i
li x2, 2415919057
c.sdsp x18, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fsgnjx.d f15, f13, f15
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x16
li x12, 2415919044
lw x13, 9(x12)
fcvt.d.lu f16, x18, dyn
csrrs x16, fflags, x0
c.ebreak
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 6(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, dyn
csrrs x17, fflags, x0
mulh x19, x20, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x16, x15, x15
fmv.x.w x20, f19
csrrs x15, fflags, x0
fsgnj.s f18, f13, f14
csrrs x17, fflags, x0
fminm.s f18, f19, f13
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x13, dyn
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x10)
fsgnj.s f16, f19, f20
csrrs x14, fflags, x0
slti x20, x15, 929
c.li x15, -32
c.srai x13, 34
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
fmin.s f19, f16, f13
csrrs x16, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x16, x18, x16
lui x19, 290816
li x19, 4
csrrc x14, frm, x19
fence.i
divw x17, x17, x18
remuw x18, x16, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x14, x16
fnmsub.s f16, f16, f17, f17, dyn
csrrs x13, fflags, x0
li x8, 2415919045
sh x13, 6(x8)
fltq.s x20, f19, f16
csrrs x18, fflags, x0
fnmsub.d f19, f15, f20, f14, rup
csrrs x13, fflags, x0
li x9, 2415919060
sd x16, 3(x9)
mul x18, x17, x19
c.add x15, x13
fence.i
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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
