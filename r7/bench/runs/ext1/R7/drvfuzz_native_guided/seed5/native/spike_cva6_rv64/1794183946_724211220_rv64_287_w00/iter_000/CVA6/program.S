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
li x13, 0xb98989c519871e2b
li x14, 0x8768bbc0915b5d78
li x15, 0xfc6fe3fca816637a
li x16, 0xc4c49352cab6e6dc
li x17, 0x48aefc6b48bc7163
li x18, 0x463380974e89aeac
li x19, 0x98c407f2e62a5cb5
li x20, 0x6171835820d579c2
li x8, 0x4aaca4a9682b4f24
fmv.d.x f13, x8
li x8, 0x79b822f72307b646
fmv.d.x f14, x8
li x8, 0x4048f2376c092f9d
fmv.d.x f15, x8
li x8, 0xd10ec5e66028ac2e
fmv.d.x f16, x8
li x8, 0xdf72645e6ec868db
fmv.d.x f17, x8
li x8, 0xeba025c4495dafa7
fmv.d.x f18, x8
li x8, 0x21c30f9e709867b6
fmv.d.x f19, x8
li x8, 0xd4010acac99ddf2f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe9bdee4f89c02456
sd x10, 0(x9)
li x10, 0x2b1f8d7a5a695781
sd x10, 8(x9)
li x10, 0xeef2d44f59e2ff09
sd x10, 16(x9)
li x10, 0xf5f682bc289573bc
sd x10, 24(x9)
li x10, 0x2cf159a9aca28e91
sd x10, 32(x9)
li x10, 0xab0148fae396399d
sd x10, 40(x9)
li x10, 0xe0e1617a98366acb
sd x10, 48(x9)
li x10, 0x864615d5c60a00e5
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
lui x18, 364544
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, -4
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x15
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 12(x8)
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x20, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x14, x17, 15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x15, f18, f13
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f17, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.d x16, f18, dyn
csrrs x20, fflags, x0
fmax.d f15, f19, f18
csrrs x16, fflags, x0
li x2, 2415919043
c.swsp x19, 4(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f16, f16, f20
csrrs x20, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6845948655196102507
csrrc x20, dscratch0, x13
fli.s f13, 2.5
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x20, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x18, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919046
lhu x16, 3(x12)
c.lui x17, 0xffff6
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 4
fence.i
addw x16, x17, x17
c.slli x19, 28
fmul.s f13, f14, f14, rmm
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x19
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
feq.d x18, f13, f13
csrrs x20, fflags, x0
fmv.x.w x14, f16
csrrs x13, fflags, x0
and x17, x16, x18
andi x17, x16, 1555
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x16, x18, 1020
fadd.d f18, f16, f16, rtz
csrrs x19, fflags, x0
csrrsi x16, mcause, 22
mul x18, x15, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x18
li x20, 1107887244
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, dcsr, x20
remw x17, x19, x14
fcvt.s.lu f16, x20, rup
csrrs x17, fflags, x0
fsgnj.s f14, f14, f16
csrrs x13, fflags, x0
fnmsub.d f19, f19, f15, f17, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x16, fflags, x0
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
feq.s x16, f18, f20
csrrs x13, fflags, x0
fmadd.d f13, f15, f20, f18, rup
csrrs x18, fflags, x0
csrrsi x14, instret, 22
li x2, 2415919033
c.sdsp x16, 8(sp)
fnmsub.d f17, f15, f20, f17, dyn
csrrs x16, fflags, x0
c.xor x14, x15
fmin.d f17, f18, f16
csrrs x17, fflags, x0
remu x14, x18, x19
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x10)
sraiw x14, x20, 20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x15, x14
li x10, 2415919050
fsw f16, 4(x10)
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f20, f19, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f15, f18, f17
csrrs x16, fflags, x0
c.andi x13, 26
sraw x14, x13, x20
remuw x20, x20, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x13
csrrwi x14, mcause, 6
c.andi x14, -31
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 11(x10)
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, rne # Post data-sensitive cleanup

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
