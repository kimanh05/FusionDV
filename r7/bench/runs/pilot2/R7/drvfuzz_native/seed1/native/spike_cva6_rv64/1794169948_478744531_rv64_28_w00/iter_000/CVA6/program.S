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
li x13, 0x77f769906d957bd9
li x14, 0x30e3580b2f090f6c
li x15, 0xbc46d5c52c823e4e
li x16, 0x969bc76ea28b86
li x17, 0x4121fa3ad6d55ac7
li x18, 0xabff2933f830bab1
li x19, 0x9f698b93c2121c1
li x20, 0x4a1b649e0db7878f
li x8, 0x9f401bdf9c53c1b2
fmv.d.x f13, x8
li x8, 0x3db6060eeb467f88
fmv.d.x f14, x8
li x8, 0xd206e66b105863d8
fmv.d.x f15, x8
li x8, 0x9a0afd8e2428592a
fmv.d.x f16, x8
li x8, 0x2996bef1adcb0baf
fmv.d.x f17, x8
li x8, 0x4a4a8f375e884c34
fmv.d.x f18, x8
li x8, 0x59b9118004b1046d
fmv.d.x f19, x8
li x8, 0x91f556364d6fc848
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x22d3883ed04be972
sd x10, 0(x9)
li x10, 0x8339dd4c1edb9610
sd x10, 8(x9)
li x10, 0x359152854ae60939
sd x10, 16(x9)
li x10, 0x7dda5e3ef1684210
sd x10, 24(x9)
li x10, 0x51c1ff3954ae5726
sd x10, 32(x9)
li x10, 0x41df958328124f0d
sd x10, 40(x9)
li x10, 0x7835f9593643bd2b
sd x10, 48(x9)
li x10, 0xa07f9de72771d2c5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
csrrci x13, mtval, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x20, x13, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x14, -4
sllw x17, x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.d.x f16, x20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f17, f20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.mv x16, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
xori x13, x16, 338
fcvt.d.w f18, x17
csrrs x17, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 10
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x13, x15, x18
fleq.s x16, f17, f17
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x18, dyn
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1115370141702608314 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1679494369656887887 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f15, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
fence.i
fcvt.s.wu f15, x14, dyn
csrrs x19, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919051
ld x16, 2(x9)
flt.d x19, f16, f14
csrrs x13, fflags, x0
fcvt.d.w f20, x19
csrrs x16, fflags, x0
c.slli x16, 20
fmaxm.d f16, f16, f17
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, -669
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.s x13, f14
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x19, x19
fmsub.d f15, f14, f13, f15, dyn
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x18, x18
fminm.d f13, f16, f20
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x9)
fcvt.s.w f16, x14, rup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919067
c.lwsp x18, 12(sp)
mul x15, x17, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x16, x13, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
fmax.d f13, f19, f14
csrrs x16, fflags, x0
fsub.d f14, f20, f20, rne
csrrs x17, fflags, x0
fleq.s x17, f15, f20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
slti x20, x16, -304
li x11, 2415919034
c.sw x13, 0(x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 14
fmax.d f17, f15, f16
csrrs x19, fflags, x0
div x14, x20, x20
fmaxm.d f20, f19, f18
csrrs x20, fflags, x0
c.li x19, -22
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x18
froundnx.s f20, f13, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.s f14, f18, rdn
csrrs x14, fflags, x0
li x10, 2415919055
c.sd x15, 0(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x17, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x13
fadd.d f17, f18, f13, rne
csrrs x19, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x10)
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x14
fmaxm.s f13, f17, f15
csrrs x13, fflags, x0
fli.s f17, 8.0
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x20
and x18, x16, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x12, 2415919064
lhu x16, 8(x12)
fence.i
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x11)
c.subw x15, x13
fltq.d x16, f13, f15
csrrs x14, fflags, x0
fdiv.d f20, f17, f15, rmm
csrrs x14, fflags, x0
fence.i
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 8(x12)
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x18, x19
mulhsu x17, x14, x19
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f14, f20, f20, dyn
csrrs x13, fflags, x0
fmadd.s f18, f14, f14, f14, dyn
csrrs x13, fflags, x0
fltq.s x13, f14, f19
csrrs x19, fflags, x0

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
