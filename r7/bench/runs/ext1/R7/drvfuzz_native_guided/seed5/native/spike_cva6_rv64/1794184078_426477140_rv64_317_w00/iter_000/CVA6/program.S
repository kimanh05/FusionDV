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
li x13, 0x6ac6a02a8f4b888c
li x14, 0x6e9c5b24e648c697
li x15, 0xe8b6fc231731ba15
li x16, 0x1355e76bfee951f
li x17, 0x81beedd4f77ccffa
li x18, 0x98f9ab302a9227ed
li x19, 0xffe0e59cd9a55e9
li x20, 0xd12b7eefdfeb01b9
li x8, 0xbf33df0ac16ba32c
fmv.d.x f13, x8
li x8, 0x5a328e83260a6745
fmv.d.x f14, x8
li x8, 0xc74cec0ceedd946
fmv.d.x f15, x8
li x8, 0xb7b78d1cdf27eb88
fmv.d.x f16, x8
li x8, 0x5ce4abc3be85dabd
fmv.d.x f17, x8
li x8, 0xfd4eea452720e6ef
fmv.d.x f18, x8
li x8, 0x8f226fb81cd66bb3
fmv.d.x f19, x8
li x8, 0xd3985f5c5c82065c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95d1c76777eb8d76
sd x10, 0(x9)
li x10, 0xa6a0058f63acc017
sd x10, 8(x9)
li x10, 0xef3bf5d982a0f0db
sd x10, 16(x9)
li x10, 0xe8c2e3bffb2069cc
sd x10, 24(x9)
li x10, 0x35b6e28b4dea11b
sd x10, 32(x9)
li x10, 0x433396ebb84bd959
sd x10, 40(x9)
li x10, 0x6be551be09f215ba
sd x10, 48(x9)
li x10, 0x5d8f0a9dcd436770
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
div x17, x17, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x19, x18, -105
feq.d x14, f17, f15
csrrs x16, fflags, x0
fmax.d f19, f13, f13
csrrs x14, fflags, x0
fle.d x15, f15, f16
csrrs x17, fflags, x0
fence.i
c.li x14, 14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.andi x15, 24
sllw x17, x20, x18
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x19
fdiv.d f13, f14, f16, rmm
csrrs x13, fflags, x0
fcvt.wu.s x18, f18, rdn
csrrs x17, fflags, x0
fminm.s f13, f15, f20
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2187840415 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2568727195 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919042
lbu x17, 6(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulw x17, x20, x16
fsgnjn.s f13, f18, f18
csrrs x14, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x20, x17, x14
feq.d x17, f18, f13
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fmv.x.d x19, f18
csrrs x17, fflags, x0
csrrci x20, fcsr, 8
fsgnjx.d f15, f15, f16
csrrs x14, fflags, x0
c.addw x13, x15
or x14, x17, x20
fnmadd.s f15, f20, f18, f16, dyn
csrrs x16, fflags, x0
mulhu x14, x16, x14
csrrci x18, mtval, 30
li x12, 2415919064
flw f16, 11(x12)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x18, f20, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.d f16, f18, dyn
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x19, x19, x17
srai x13, x20, 18
froundnx.d f14, f18, rup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f20, f15, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x18, x13, -1933
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x12)
fleq.s x18, f15, f17
csrrs x13, fflags, x0
fence.i
fcvt.w.d x19, f19, dyn
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
sll x18, x20, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x16
fcvt.d.s f18, f14
csrrs x18, fflags, x0
li x9, 2415919042
lb x15, 15(x9)
li x12, 2415919070
ld x15, 14(x12)
fence.i
fnmadd.s f17, f20, f16, f19, rmm
csrrs x14, fflags, x0
fence.i
csrrci x20, dscratch0, 5
remuw x19, x16, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x17
c.lui x18, 0xffff6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi x15, 12
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.d x13, f15, f16
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, rne
csrrs x13, fflags, x0
addiw x13, x14, 1101
fnmadd.s f18, f15, f17, f16, dyn
csrrs x16, fflags, x0
slt x17, x13, x17
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 3(x9)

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
