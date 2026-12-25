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
li x13, 0x7a82621ec10e25f9
li x14, 0x558c799ad8a6ccf9
li x15, 0x6e9bf01ae92c2303
li x16, 0x3e8774a29c5f418a
li x17, 0x93ab2b8299866f99
li x18, 0xf3f4dc70a11c446e
li x19, 0x17aa85ae6f292d73
li x20, 0x29f10276f977d322
li x8, 0xf4196b78b84c210f
fmv.d.x f13, x8
li x8, 0xc4e108af50cc7733
fmv.d.x f14, x8
li x8, 0x7b7e4b6a8a71bc18
fmv.d.x f15, x8
li x8, 0xb388e5f76aa6b8fe
fmv.d.x f16, x8
li x8, 0x8133bf0ac0ee56f2
fmv.d.x f17, x8
li x8, 0xf02883ae196d6c6
fmv.d.x f18, x8
li x8, 0x4400dd8dcccab5e0
fmv.d.x f19, x8
li x8, 0x85cd068181d858b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4db15ba7a0a4b280
sd x10, 0(x9)
li x10, 0xd21e2f7b56a9191f
sd x10, 8(x9)
li x10, 0x35217f36ea7b1029
sd x10, 16(x9)
li x10, 0xa9e9cf9a6cb880be
sd x10, 24(x9)
li x10, 0x8fe846a62768fad9
sd x10, 32(x9)
li x10, 0x137cfce06b30251f
sd x10, 40(x9)
li x10, 0xa1cc205dab4b895d
sd x10, 48(x9)
li x10, 0x8b293cebf9e54333
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
fltq.s x13, f14, f19
csrrs x16, fflags, x0
fcvt.d.l f19, x15, dyn
csrrs x16, fflags, x0
froundnx.d f13, f17, dyn
csrrs x13, fflags, x0
c.addi16sp sp, 16
div x15, x13, x17
c.xor x13, x15
flt.s x17, f18, f18
csrrs x19, fflags, x0
feq.d x15, f14, f17
csrrs x16, fflags, x0
froundnx.s f15, f14, rdn
csrrs x18, fflags, x0
fsgnjn.s f18, f18, f19
csrrs x15, fflags, x0
li x19, 4
csrrw x19, frm, x19
divuw x16, x18, x13
csrrci x15, time, 9
fround.d f20, f15, dyn
csrrs x19, fflags, x0
fmax.d f16, f20, f17
csrrs x16, fflags, x0
c.addi16sp sp, 16
c.lui x17, 0x1e
fence.tso
fminm.d f19, f18, f15
csrrs x14, fflags, x0
fcvt.lu.d x20, f14, rup
csrrs x16, fflags, x0
c.andi x13, 10
mulh x13, x15, x17
c.srai x14, 61
fence.i
fence.i
li x9, 2415919035
sb x20, 14(x9)
fsqrt.d f13, f14, dyn
csrrs x15, fflags, x0
fmin.d f14, f16, f19
csrrs x14, fflags, x0
fnmadd.d f16, f14, f17, f14, dyn
csrrs x16, fflags, x0
fcvt.wu.d x17, f19, dyn
csrrs x18, fflags, x0
mulh x13, x18, x19
fence io, iow
xor x19, x16, x18
fmsub.d f19, f13, f15, f16, rdn
csrrs x14, fflags, x0
c.or x15, x13
fence.i
fcvt.w.s x20, f13, rdn
csrrs x15, fflags, x0
fmv.x.d x19, f16
csrrs x14, fflags, x0
li x11, 2415919057
lbu x18, 13(x11)
fcvt.d.lu f16, x20, dyn
csrrs x17, fflags, x0
fcvt.l.s x18, f15, dyn
csrrs x13, fflags, x0
c.ebreak
fle.s x18, f18, f14
csrrs x13, fflags, x0
fence.i
addiw x18, x16, -871
fmaxm.d f20, f16, f13
csrrs x14, fflags, x0
sllw x17, x19, x20
fsgnj.d f18, f17, f18
csrrs x14, fflags, x0
fdiv.s f14, f16, f18, rne
csrrs x13, fflags, x0
li x11, 2415919072
flw f16, 12(x11)
csrrs x18, fflags, x0
mulw x16, x19, x20
froundnx.s f14, f19, dyn
csrrs x18, fflags, x0
fmv.x.d x14, f18
csrrs x20, fflags, x0
c.addiw x13, -28
fence.tso
fcvt.w.s x14, f18, rmm
csrrs x14, fflags, x0
fence.i
div x15, x14, x14
divuw x19, x20, x18
fcvt.s.w f19, x17, dyn
csrrs x19, fflags, x0
csrrci x13, dscratch1, 3
li x9, 2415919060
fsw f19, 0(x9)
csrrs x17, fflags, x0
li x2, 2415919042
c.swsp x20, 12(sp)
fadd.s f19, f20, f16, dyn
csrrs x13, fflags, x0
srli x19, x20, 52
fcvt.lu.d x20, f18, rdn
csrrs x18, fflags, x0
divu x14, x13, x19
fence o, iorw
fence.i
fence.tso
fclass.d x14, f19
csrrs x14, fflags, x0
li x9, 2415919053
c.sd x15, 8(x9)
mulhu x13, x20, x19
fcvt.d.l f18, x16, dyn
csrrs x14, fflags, x0
div x16, x18, x20
ori x17, x15, 68
remuw x20, x15, x16
fadd.s f20, f15, f13, dyn
csrrs x20, fflags, x0
froundnx.s f17, f18, rup
csrrs x19, fflags, x0
c.srli x13, 31
fmadd.s f20, f15, f20, f13, rmm
csrrs x18, fflags, x0
c.li x13, -16
li x8, 2415919032
sd x20, 4(x8)
fcvt.wu.s x13, f13, rdn
csrrs x19, fflags, x0
c.slli x18, 4
fence.i
fence.i
li x9, 2415919065
c.lw x14, 4(x9)
divw x14, x16, x17
xori x20, x13, -588
li x14, -8781754608749426628
csrrs x15, dpc, x14
fmv.x.w x18, f14
csrrs x15, fflags, x0
addi x17, x19, 1196
fdiv.s f15, f15, f15, rup
csrrs x20, fflags, x0
mulw x14, x13, x14
fence.i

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
