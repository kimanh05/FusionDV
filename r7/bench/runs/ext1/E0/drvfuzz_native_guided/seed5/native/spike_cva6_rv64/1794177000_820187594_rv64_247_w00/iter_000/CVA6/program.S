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
li x13, 0x7a8512205f2756e2
li x14, 0x8eb8588fa8d7e146
li x15, 0xc39019f9a42a72fe
li x16, 0xd48c63fed54320e0
li x17, 0x1d018965ba98e836
li x18, 0x1e9af4da536f252d
li x19, 0xdcceb0dd19122892
li x20, 0x356102dac7409be6
li x8, 0x790abfe3f26b3250
fmv.d.x f13, x8
li x8, 0x7cf8528e337d92d5
fmv.d.x f14, x8
li x8, 0xe7e42b75b4f2e256
fmv.d.x f15, x8
li x8, 0x3131ba8b1cd6f672
fmv.d.x f16, x8
li x8, 0xc9f2acf9f18afbaf
fmv.d.x f17, x8
li x8, 0xc60922669852f9da
fmv.d.x f18, x8
li x8, 0xf40d5c6d8a84cf12
fmv.d.x f19, x8
li x8, 0xf89979f887572660
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc63e23eae462b275
sd x10, 0(x9)
li x10, 0xc4b5dbab12c8d4a4
sd x10, 8(x9)
li x10, 0xcfba8594f2fb1ed9
sd x10, 16(x9)
li x10, 0xd98252b3b4dcdc7c
sd x10, 24(x9)
li x10, 0x743bd3c896ce1c43
sd x10, 32(x9)
li x10, 0x866413db910e3855
sd x10, 40(x9)
li x10, 0xe44e3ac62b2008d7
sd x10, 48(x9)
li x10, 0x75f300c232f3a5a3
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.s f16, f14, rup
csrrs x20, fflags, x0
c.slli x19, 58
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x13, x14
li x15, 3
csrrw x18, frm, x15
c.li x15, 23
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
xor x15, x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x17, f15, f15
csrrs x19, fflags, x0
fence.i
addiw x15, x13, 1392
li x8, 2415919056
fld f17, 15(x8)
csrrs x16, fflags, x0
fmadd.d f13, f13, f15, f18, dyn
csrrs x18, fflags, x0
fence.i
fcvt.l.d x16, f17, dyn
csrrs x17, fflags, x0
fence.i
fence.i
fcvt.s.l f14, x20, rmm
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 27
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
flt.s x15, f18, f17
csrrs x14, fflags, x0
addiw x18, x13, 117
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f13, f20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.s f15, f14
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 24
divw x20, x20, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x17, x15
fminm.s f14, f15, f20
csrrs x19, fflags, x0
c.and x14, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 0(x8)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 3(x9)
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x16, -1875
csrrwi x17, mtval2, 7
c.or x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x14, x16, x16
mulhsu x20, x14, x16
fmsub.s f14, f13, f13, f19, rne
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 3(x12)
csrrs x13, fflags, x0
fence.i
li x12, 2415919065
sd x20, 14(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
xor x15, x19, x13
xor x18, x20, x15
fsgnjn.s f14, f18, f15
csrrs x19, fflags, x0
fcvt.s.lu f18, x19, rmm
csrrs x17, fflags, x0
fmv.x.w x15, f19
csrrs x16, fflags, x0
fminm.s f14, f18, f18
csrrs x17, fflags, x0
fmv.x.d x16, f17
csrrs x15, fflags, x0
fsqrt.d f14, f18, dyn
csrrs x15, fflags, x0
fleq.d x17, f16, f18
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x9)
fminm.s f17, f14, f17
csrrs x20, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x14
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x16
c.subw x13, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x16, x18
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 165826851 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3376629445 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919038
c.sw x15, 0(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 36
fmin.s f17, f17, f15
csrrs x13, fflags, x0
c.addiw x14, 30
fence.i
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x13
csrrs x20, fflags, x0
li x14, -6862615376689973152
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x18, dpc, x14
c.addiw x16, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 3(x10)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 9(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, rdn
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, -1166
li x8, 2415919048
fsd f17, 8(x8)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
remu x16, x19, x13
li x2, 2415919064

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
