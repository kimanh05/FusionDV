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
li x13, 0x95b94b394f0d1af0
li x14, 0x6333378d10983834
li x15, 0x4d44e98c48b832ab
li x16, 0x4b2ba3135007ccd3
li x17, 0xb439390caa69b520
li x18, 0xc4b795f868bb9e0e
li x19, 0xc15c4e2712418cd2
li x20, 0x414b813bd964c6dc
li x8, 0x9c1ba2a80ee562af
fmv.d.x f13, x8
li x8, 0x659458c91677a029
fmv.d.x f14, x8
li x8, 0xf608120afb736a53
fmv.d.x f15, x8
li x8, 0x7adc51fc9cb2b849
fmv.d.x f16, x8
li x8, 0x66dae4760ff8c67
fmv.d.x f17, x8
li x8, 0x229064159c44e22c
fmv.d.x f18, x8
li x8, 0x56688f5358e87742
fmv.d.x f19, x8
li x8, 0x1fa7e4b8e9c0d97
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x73adcb39f17934f6
sd x10, 0(x9)
li x10, 0xf30cf8c09b5a99c9
sd x10, 8(x9)
li x10, 0x9ab4b0ccc143fc2f
sd x10, 16(x9)
li x10, 0x44f318f35e9081e4
sd x10, 24(x9)
li x10, 0x45511947c1425276
sd x10, 32(x9)
li x10, 0x4a0dde061067b67f
sd x10, 40(x9)
li x10, 0x2d71bc7aef5034c4
sd x10, 48(x9)
li x10, 0x3ec9d2c7bee17d1d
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
fadd.d f15, f19, f19, dyn
csrrs x19, fflags, x0
fcvt.s.w f14, x17, rup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fclass.s x19, f16
csrrs x14, fflags, x0
fadd.s f20, f20, f19, rdn
csrrs x18, fflags, x0
addw x15, x18, x19
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 1(x11)
csrrs x13, fflags, x0
c.ebreak
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, rdn
csrrs x19, fflags, x0
fence.i
fcvt.d.w f18, x13
csrrs x19, fflags, x0
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 16(x8)
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919042
c.lwsp x15, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrci x19, dcsr, 19
fmaxm.s f16, f18, f15
csrrs x20, fflags, x0
fmv.x.w x19, f20
csrrs x16, fflags, x0
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x10)
mulw x17, x13, x17
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmul.d f19, f18, f18, rdn
csrrs x19, fflags, x0
fnmsub.s f19, f16, f18, f19, rne
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fli.d f18, nan
csrrs x13, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 15(x9)
csrrs x14, fflags, x0
srl x19, x16, x17
flt.d x17, f13, f20
csrrs x17, fflags, x0
c.lui x19, 0xc
sub x15, x17, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xori x17, x14, -389
sraiw x13, x16, 11
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x16, x19
flt.d x13, f15, f13
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x18, x20
sll x15, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x18, x18, x15
li x10, 2415919036
sd x18, 11(x10)
fli.s f18, min
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x17, x17, x13
c.xor x15, x13
fcvt.s.lu f15, x15, rdn
csrrs x13, fflags, x0
fleq.d x15, f14, f13
csrrs x20, fflags, x0
fmax.s f20, f19, f18
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 4(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x18
remw x15, x16, x18
li x2, 2415919045
c.lwsp x15, 16(sp)
fcvt.s.wu f14, x18, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fsgnjx.s f18, f16, f16
csrrs x17, fflags, x0
mulw x17, x20, x15
fsub.s f18, f16, f19, dyn
csrrs x20, fflags, x0
fdiv.d f14, f19, f17, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -248733755858907708 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6497365481630222126 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f20, f18, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x15, x17, 432
li x20, 4
csrrw x15, frm, x20
csrrsi x17, mscratch, 13
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 6(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x20, x14, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 11
fsgnjx.s f17, f20, f20
csrrs x17, fflags, x0
li x19, 440019446929565843
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x20, mtval, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x16, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
sll x13, x20, x14
divw x17, x17, x13
c.subw x14, x14
fence.i
c.slli x15, 22
mulhu x19, x18, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 30
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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
