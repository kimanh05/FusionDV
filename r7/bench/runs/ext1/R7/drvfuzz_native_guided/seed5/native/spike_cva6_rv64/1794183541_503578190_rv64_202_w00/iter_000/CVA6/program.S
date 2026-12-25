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
li x13, 0xfda20ac4590cab72
li x14, 0x89b05dda791f7986
li x15, 0xc2319f8cceb6b8c2
li x16, 0xd645e4ec43060047
li x17, 0xc9e6e6d83fb2354f
li x18, 0x7aec1d406a664d30
li x19, 0xc467cfd4e94c5336
li x20, 0x663e5e8db44bdd78
li x8, 0xc5f01bea4fa515d
fmv.d.x f13, x8
li x8, 0xd45ebfc883554189
fmv.d.x f14, x8
li x8, 0x2b99b4e678d6b16f
fmv.d.x f15, x8
li x8, 0x459f671f67ffe5b6
fmv.d.x f16, x8
li x8, 0xb354b4c3887be05b
fmv.d.x f17, x8
li x8, 0xc824a3439ad5132b
fmv.d.x f18, x8
li x8, 0xc5063d7ecaa45c13
fmv.d.x f19, x8
li x8, 0xee4a8281e5b91cc3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a9a1d7df3ac9d4a
sd x10, 0(x9)
li x10, 0x1bf9685c26fa8509
sd x10, 8(x9)
li x10, 0x445a9ed7a824a5e3
sd x10, 16(x9)
li x10, 0x77dcb37f1248e7dc
sd x10, 24(x9)
li x10, 0x1cddb3ad73fe72a4
sd x10, 32(x9)
li x10, 0x180175f3c809d777
sd x10, 40(x9)
li x10, 0xb49c352cd31a85b2
sd x10, 48(x9)
li x10, 0x111cba0d73fdc493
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
c.andi x13, -11
fnmsub.d f16, f15, f17, f20, dyn
csrrs x19, fflags, x0
fcvt.d.lu f13, x19, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.s f13, f20, f16
csrrs x16, fflags, x0
fmv.x.w x14, f13
csrrs x13, fflags, x0
c.li x17, -28
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x18, -20
div x13, x19, x13
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x14
fsub.s f14, f15, f17, rup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fmin.d f14, f14, f19
csrrs x20, fflags, x0
fence.i
c.nop
fmv.d.x f15, x17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f13, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4180371025 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 555338059 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x15, x15, x16
fence w, r
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.d f15, f15, f15
csrrs x15, fflags, x0
div x17, x13, x13
li x12, 2415919064
lw x17, 9(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.s f15, f15
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1
csrrc x16, frm, x16
li x8, 2415919059
lb x18, 15(x8)
fsgnjx.s f17, f20, f18
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x14, 872
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x20
divuw x17, x13, x14
fltq.d x19, f15, f13
csrrs x13, fflags, x0
li x8, 2415919071
sw x20, 11(x8)
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
or x15, x15, x16
li x8, 2415919049
c.sw x14, 16(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
froundnx.d f20, f13, dyn
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x18, x16
remuw x15, x15, x13
fround.s f13, f20, rup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x20, f15
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 598380258 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 262263568 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srli x16, x17, 3
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x17, x17
remu x19, x18, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x16, x20, 303
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x13, x20
divuw x16, x15, x13
fmax.d f20, f20, f14
csrrs x16, fflags, x0
fclass.s x20, f15
csrrs x15, fflags, x0
c.xor x14, x14
fence.i
fence.i
li x12, 2415919063
c.sw x15, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sub x14, x16, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.slli x14, 23
fmul.s f18, f15, f18, dyn
csrrs x14, fflags, x0
sltiu x20, x14, 1334
li x11, 2415919036
c.ld x13, 8(x11)
fsgnjx.d f17, f13, f15
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x16, -1958
fcvt.d.lu f13, x13, rne
csrrs x13, fflags, x0
fsgnj.s f17, f17, f14
csrrs x16, fflags, x0
fence.i
fcvt.w.s x15, f14, rdn
csrrs x15, fflags, x0
fcvt.d.w f18, x16
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x13, x16, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x19, x19, 11
fence.i
fmv.x.w x13, f18
csrrs x16, fflags, x0
fence.i
li x12, 2415919035
c.ld x14, 8(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f20, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x18, x16, x15
c.addi x20, 1
fmv.x.w x20, f14
csrrs x17, fflags, x0
li x14, 2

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
