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
li x13, 0xd5398e6ed087c57f
li x14, 0x5a2d1d5ac6c2e40a
li x15, 0x9c8de86fea3d9786
li x16, 0xd98abad198aec3cc
li x17, 0xfa93a8e6414172c8
li x18, 0x6e7f4d334d874db0
li x19, 0x6968778e343cb704
li x20, 0x6bb0036d34f6aa86
li x8, 0xa07cf420a6619a2b
fmv.d.x f13, x8
li x8, 0x1faea3102be5a5a9
fmv.d.x f14, x8
li x8, 0x7a704d34e4ecd4ed
fmv.d.x f15, x8
li x8, 0x5bffc69ec841eb47
fmv.d.x f16, x8
li x8, 0xbb9e3238246e7474
fmv.d.x f17, x8
li x8, 0x77d55788bd75cafa
fmv.d.x f18, x8
li x8, 0xdc79ade9af3dd1ec
fmv.d.x f19, x8
li x8, 0x944960576338fd5f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4b949de327341a1
sd x10, 0(x9)
li x10, 0x20e95f4445a2d834
sd x10, 8(x9)
li x10, 0x2dc025c33293217f
sd x10, 16(x9)
li x10, 0x7fdebdabb67be315
sd x10, 24(x9)
li x10, 0x45ba7beef4263a33
sd x10, 32(x9)
li x10, 0xfb20b6bdfc63c704
sd x10, 40(x9)
li x10, 0xfaa90e537fdd4e72
sd x10, 48(x9)
li x10, 0xd2186699f94c8c87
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
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x15, fflags, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f16, f19, f16
csrrs x20, fflags, x0
c.srli x15, 30
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x20, x19
feq.s x15, f13, f19
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remu x16, x14, x15
div x17, x15, x17
fmsub.d f20, f18, f19, f16, dyn
csrrs x15, fflags, x0
c.ebreak
li x15, 1710208968162872346
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch1, x15
fmv.x.d x19, f16
csrrs x15, fflags, x0
fence.i
fcvt.s.w f14, x15, rdn
csrrs x15, fflags, x0
fence.i
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 12(x10)
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 5(x10)
fcvt.s.l f17, x16, rup
csrrs x13, fflags, x0
fence.i
fcvt.d.l f18, x17, dyn
csrrs x15, fflags, x0
fli.s f14, 128.0
csrrs x20, fflags, x0
fltq.s x16, f15, f16
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x16, x19
fsgnjx.s f19, f17, f20
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x20
li x10, 2415919032
c.sw x13, 4(x10)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 9(x9)
csrrs x16, fflags, x0
li x11, 2415919068
lbu x19, 5(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x14, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
add x20, x20, x16
c.sub x14, x15
fsgnjn.s f13, f15, f20
csrrs x18, fflags, x0
mulw x16, x20, x17
fcvt.d.l f20, x18, rne
csrrs x14, fflags, x0
fltq.s x13, f19, f17
csrrs x14, fflags, x0
fence.i
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x18, x20
mulh x19, x14, x18
li x10, 2415919065
flw f14, 6(x10)
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srli x13, x16, 51
addw x16, x17, x18
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f18, f18, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x17, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.s f15, f17, f17
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f15, f19, f15, f16, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x14, x13, x16
fmv.w.x f14, x14
csrrs x13, fflags, x0
fdiv.d f20, f18, f14, rup
csrrs x13, fflags, x0
li x12, 2415919032
c.sw x13, 8(x12)
fence.i
sraiw x18, x18, 6
or x19, x14, x15
fence.i
fence.i
fleq.s x19, f14, f15
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x10, 2415919046
ld x16, 3(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f15, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x19, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
fnmadd.s f17, f20, f19, f16, dyn
csrrs x15, fflags, x0
addw x15, x19, x16
fmaxm.d f14, f13, f14
csrrs x14, fflags, x0
c.srai x15, 16
c.nop
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 20
add x17, x18, x20
fence.i
lui x20, 24576
fleq.s x18, f15, f18
csrrs x13, fflags, x0
fcvt.d.wu f17, x16
csrrs x18, fflags, x0
slli x16, x16, 25
csrrwi x18, dscratch0, 30
divu x16, x17, x16
csrrwi x20, dscratch1, 22
li x2, 2415919064
c.swsp x20, 12(sp)
fmin.s f15, f13, f18
csrrs x17, fflags, x0
c.nop
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, 432
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x16, x14, x13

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
