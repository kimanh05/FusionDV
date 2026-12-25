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
li x13, 0x5ede65164817eac2
li x14, 0xc739f167decdd319
li x15, 0xb7e96d51bf01c57b
li x16, 0x1a1bf858a6f6e16d
li x17, 0xd966d1c48ebb0f8f
li x18, 0xd841837b3091fd76
li x19, 0x5dc94e79b7310d4a
li x20, 0x5f6bb0304f4b384f
li x8, 0x6711d5c7347118ed
fmv.d.x f13, x8
li x8, 0x3658c2b996854088
fmv.d.x f14, x8
li x8, 0x7c6a2267ecec8a11
fmv.d.x f15, x8
li x8, 0xb553734e866d1536
fmv.d.x f16, x8
li x8, 0xa4ea3b2aa8d21785
fmv.d.x f17, x8
li x8, 0x11385bb3634565f8
fmv.d.x f18, x8
li x8, 0x3284166d8d926d76
fmv.d.x f19, x8
li x8, 0x1c10bb2952ddb45b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5df47a6f177ce617
sd x10, 0(x9)
li x10, 0x8f0b46b0842ab171
sd x10, 8(x9)
li x10, 0x4b70bcbed4b0feef
sd x10, 16(x9)
li x10, 0x44e189c20d14b5a3
sd x10, 24(x9)
li x10, 0xabaa1988446b104f
sd x10, 32(x9)
li x10, 0x6aac35caf479d780
sd x10, 40(x9)
li x10, 0x1c7f35fabb908330
sd x10, 48(x9)
li x10, 0x30a07f18822ced9b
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
c.slli x20, 31
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, -23
sub x14, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f20, x15, rne
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f18, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
addw x18, x20, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
andi x14, x17, -656
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, dyn
csrrs x14, fflags, x0
fmv.w.x f17, x15
csrrs x17, fflags, x0
csrrsi x15, dscratch0, 24
fnmadd.d f16, f14, f19, f18, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f16, f18, f20
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
c.slli x14, 50
rem x20, x13, x18
c.li x13, 4
rem x15, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x20, x19
mulhu x17, x16, x14
li x2, 2415919066
c.ldsp x15, 0(sp)
li x8, 2415919035
lw x18, 10(x8)
fdiv.d f20, f18, f18, dyn
csrrs x15, fflags, x0
fence.i
fence.i
fmul.s f14, f16, f14, rtz
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x16, x13, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x13
li x8, 2415919061
c.lw x15, 4(x8)
fence.i
fleq.d x16, f19, f18
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, rdn
csrrs x16, fflags, x0
fsub.d f13, f16, f13, dyn
csrrs x19, fflags, x0
fcvt.l.s x18, f18, rup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
sll x13, x16, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x15, x13
slli x15, x19, 36
c.subw x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x17, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f15, f17, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x13, -2
fcvt.l.d x17, f15, dyn
csrrs x19, fflags, x0
fminm.s f15, f18, f16
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 27
fence.i
fence.i
c.addi16sp sp, 16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.s f20, f17, rne
csrrs x15, fflags, x0
fmaxm.d f18, f20, f20
csrrs x14, fflags, x0
li x10, 2415919069
c.ld x13, 0(x10)
rem x20, x15, x17
li x19, 1073784448
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x19, dcsr, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x18, fflags, x0
fcvt.w.s x16, f13, rmm
csrrs x14, fflags, x0
csrrsi x18, instret, 1
fmadd.d f16, f14, f14, f16, dyn
csrrs x14, fflags, x0
li x11, 2415919037
lwu x20, 10(x11)
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 7(x8)
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x17
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x19
mulw x16, x14, x14
fnmsub.d f17, f19, f19, f13, rmm
csrrs x13, fflags, x0
fence.i
li x10, 2415919045
sb x20, 8(x10)
fmin.s f18, f15, f14
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x13
ori x13, x20, -161
fmax.d f17, f15, f15
csrrs x20, fflags, x0
fcvt.wu.d x18, f13, dyn
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, dyn
csrrs x13, fflags, x0
mul x19, x15, x13
fle.s x16, f16, f15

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
