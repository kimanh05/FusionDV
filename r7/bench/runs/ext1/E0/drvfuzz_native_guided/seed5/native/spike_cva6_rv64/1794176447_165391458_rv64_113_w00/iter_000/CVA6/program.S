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
li x13, 0xeda1bd0412fd8c11
li x14, 0x87c908104f840caf
li x15, 0xaaedf993a7f9689b
li x16, 0x3aeedc5187e0cb68
li x17, 0xb2798b8a7b6c0d66
li x18, 0xf4e9e68a202b24bb
li x19, 0x4833962b25d16270
li x20, 0xc5562ef76ade9029
li x8, 0xd85479c5ea31c0e4
fmv.d.x f13, x8
li x8, 0x677e78d0476206a3
fmv.d.x f14, x8
li x8, 0xf63e451ea5cea2cd
fmv.d.x f15, x8
li x8, 0xe12d111b0671a904
fmv.d.x f16, x8
li x8, 0x9b50e102efb1f304
fmv.d.x f17, x8
li x8, 0xd8632c8deddbd792
fmv.d.x f18, x8
li x8, 0xe51835ac02126081
fmv.d.x f19, x8
li x8, 0x760fe7d0ade34bb0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x60530184cd651108
sd x10, 0(x9)
li x10, 0x79a2b3bd97fbca6a
sd x10, 8(x9)
li x10, 0x53a3918549bfdda4
sd x10, 16(x9)
li x10, 0x8fda7910628335f9
sd x10, 24(x9)
li x10, 0x429bf903943af119
sd x10, 32(x9)
li x10, 0x3358b43b37b8a865
sd x10, 40(x9)
li x10, 0x4662e1894886276c
sd x10, 48(x9)
li x10, 0xf419691642be6dc5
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
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x14, 17
fli.s f20, 0x1.0p-3
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fmadd.d f16, f15, f19, f15, rdn
csrrs x20, fflags, x0
mulhu x17, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f14, f15, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fence.i
flt.s x19, f20, f18
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f18, f16, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f15, f17, f13, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x13, 35
fli.d f18, 4.0
csrrs x13, fflags, x0
c.addi16sp sp, 16
subw x19, x17, x16
li x2, 2415919045
c.swsp x16, 16(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x18, 1134
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
divu x14, x18, x18
mulhsu x19, x19, x19
csrrci x13, dpc, 16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x17, fflags, x0
mulhu x16, x18, x17
fmaxm.d f18, f14, f19
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f20, f20, f13, f18, rmm
csrrs x13, fflags, x0
remw x19, x15, x19
fence.i
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x11, 2415919036
ld x20, 11(x11)
divu x17, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srli x15, 1
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x19, rmm
csrrs x13, fflags, x0
fmaxm.d f18, f13, f16
csrrs x17, fflags, x0
slli x13, x20, 3
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, rne
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x16
fmaxm.d f14, f17, f13
csrrs x17, fflags, x0
fmaxm.d f18, f17, f19
csrrs x20, fflags, x0
c.subw x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f20, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x20, 27
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 1(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 27
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x2, 2415919065
c.ldsp x19, 16(sp)
c.addi x16, 4
fleq.d x16, f19, f16
csrrs x15, fflags, x0
fnmsub.s f16, f16, f14, f19, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x15, f18, f14
csrrs x14, fflags, x0
sub x15, x14, x17
fence.i
c.mv x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f20, f18, f13
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 9(x8)
csrrs x20, fflags, x0
fence.i
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x14
fadd.d f13, f20, f14, rup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x16, x20, -1190
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 6(x8)
srli x17, x18, 53
li x9, 2415919041
flw f19, 13(x9)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fdiv.s f17, f15, f15, dyn
csrrs x13, fflags, x0
fltq.d x16, f20, f14
csrrs x19, fflags, x0
froundnx.d f15, f14, dyn
csrrs x14, fflags, x0
fence.i
fmax.s f15, f13, f15
csrrs x14, fflags, x0
c.lui x18, 0x14
fltq.s x20, f20, f13
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x18, 4
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x20, x14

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
