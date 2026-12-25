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
li x13, 0x3ee1de24362a1500
li x14, 0xc2fa64d651ff02c3
li x15, 0xd7ad4997d1fc71a1
li x16, 0xab49623d06d6f6f0
li x17, 0x563d5ba61a690cc8
li x18, 0x245980b382e97658
li x19, 0x71eb844c655c4f01
li x20, 0xa84808b8e5562451
li x8, 0xb6b04efe05f16402
fmv.d.x f13, x8
li x8, 0x4c22b1fb6ba7d71a
fmv.d.x f14, x8
li x8, 0xedd3437671d968ae
fmv.d.x f15, x8
li x8, 0xd5cc078ac8921ec8
fmv.d.x f16, x8
li x8, 0x70b6a9ab9322bc55
fmv.d.x f17, x8
li x8, 0xd1579d595b5ce260
fmv.d.x f18, x8
li x8, 0x90c328e26167f7ff
fmv.d.x f19, x8
li x8, 0xcbc226a34c6463b9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd3d436a99ec8b72e
sd x10, 0(x9)
li x10, 0x54036f16173c30da
sd x10, 8(x9)
li x10, 0xc80fb44088fbd582
sd x10, 16(x9)
li x10, 0x4b7b32ace84fb9fc
sd x10, 24(x9)
li x10, 0x183b7476151ea71e
sd x10, 32(x9)
li x10, 0xbbf1aed572be21bf
sd x10, 40(x9)
li x10, 0xdd723f5963ce70ee
sd x10, 48(x9)
li x10, 0x365ae17b1e0fe21d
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
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fnmsub.s f19, f20, f20, f14, dyn
csrrs x15, fflags, x0
c.addi16sp sp, 16
remu x17, x19, x17
fli.s f16, 0x1.0p-15
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f14, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fnmsub.s f17, f15, f19, f13, rmm
csrrs x14, fflags, x0
fence.i
fence.i
c.slli x14, 60
feq.d x17, f15, f17
csrrs x18, fflags, x0
fcvt.l.d x16, f15, rtz
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x20
fclass.s x18, f15
csrrs x18, fflags, x0
li x12, 2415919034
lhu x20, 7(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919061
c.lw x15, 8(x9)
mulw x13, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.s x20, f14, dyn
csrrs x18, fflags, x0
fltq.d x14, f16, f16
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 8(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x15, x19
fle.s x14, f14, f14
csrrs x17, fflags, x0
csrrsi x15, mscratch, 7
mulh x14, x13, x18
fnmadd.s f19, f13, f16, f14, dyn
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x14
remuw x14, x18, x14
sra x14, x20, x20
fcvt.d.s f20, f18
csrrs x16, fflags, x0
fence.i
fcvt.lu.d x15, f13, rup
csrrs x13, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
fmaxm.s f17, f18, f13
csrrs x16, fflags, x0
c.nop
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
csrrsi x17, dcsr, 15
li x14, 7
csrrc x16, mcause, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f19, f14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x14, 0xffff8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f17, f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x18, x20, x18
li x10, 2415919046
lh x13, 0(x10)
fence.i
and x20, x15, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
slti x19, x18, -978
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 15(x11)
csrrs x17, fflags, x0
addi x14, x13, -2003
fcvt.s.lu f13, x20, rmm
csrrs x19, fflags, x0
li x15, 30
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x13, fcsr, x15
flt.s x17, f14, f14
csrrs x13, fflags, x0
fltq.d x15, f20, f14
csrrs x16, fflags, x0
c.andi x15, -22
fence.i
fcvt.lu.s x14, f18, dyn
csrrs x13, fflags, x0
fsub.d f13, f15, f17, dyn
csrrs x18, fflags, x0
flt.d x19, f15, f14
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f14, f19, f15
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
fcvt.s.w f20, x18, rne
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x18
csrrwi x18, mscratch, 16
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 14(x11)
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x14, x16
fleq.d x14, f20, f13
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x20, x14, -1676
csrrsi x13, time, 3
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.s x16, f14, f14
csrrs x20, fflags, x0
mulh x15, x14, x18
remw x18, x18, x16
fence.i
fadd.d f19, f18, f18, rne
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x17
sltu x14, x20, x15
li x10, 2415919036
sb x13, 8(x10)
li x10, 2415919063
fld f18, 16(x10)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7162430805323060947 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2157285212836281992 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919043
sd x19, 3(x9)
fcvt.s.lu f13, x19, rup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x16, -30
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x2, 2415919042
c.sdsp x19, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919070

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
