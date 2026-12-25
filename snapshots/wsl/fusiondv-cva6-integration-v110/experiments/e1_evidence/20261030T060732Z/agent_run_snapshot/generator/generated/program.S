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
li x13, 0x2e62ca6ee4fcfde8
li x14, 0x8bd927c86442df1a
li x15, 0xa1d19ab9d379ee7a
li x16, 0x326e2468ab09b741
li x17, 0x97127403a4e13bdd
li x18, 0xa7ee04b2e607d5c3
li x19, 0xe21c9dc789bec29e
li x20, 0x220eb84dc221b040
li x8, 0x8b558cd04e7ace39
fmv.d.x f13, x8
li x8, 0x2962bcaadcd8908d
fmv.d.x f14, x8
li x8, 0xc8011dfcf4655e36
fmv.d.x f15, x8
li x8, 0x1f9a8b52c4ac9a78
fmv.d.x f16, x8
li x8, 0xde3df1953c2927f3
fmv.d.x f17, x8
li x8, 0xd1a099475f2e18b2
fmv.d.x f18, x8
li x8, 0xd3f5828325587c94
fmv.d.x f19, x8
li x8, 0xf2b878c628df7e9f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd1df903c96ea41d5
sd x10, 0(x9)
li x10, 0xed11e9ceee1bba02
sd x10, 8(x9)
li x10, 0x3cc0ad51a2619dcd
sd x10, 16(x9)
li x10, 0x9742636b508452e
sd x10, 24(x9)
li x10, 0x8a6dfd74170b00ea
sd x10, 32(x9)
li x10, 0xc9c8583bafe95e4b
sd x10, 40(x9)
li x10, 0x1dc5d8eb548c442f
sd x10, 48(x9)
li x10, 0x53d672c333b8f1c5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919038
sw x19, 8(x8)
fcvt.l.d x13, f16, rtz
csrrs x15, fflags, x0
fnmsub.d f16, f17, f13, f17, rmm
csrrs x13, fflags, x0
slliw x20, x13, 30
c.srli x15, 25
fence.i
li x10, 2415919062
c.sd x15, 0(x10)
fminm.s f15, f14, f16
csrrs x16, fflags, x0
fmsub.s f16, f20, f15, f14, dyn
csrrs x16, fflags, x0
slti x16, x20, -1979
fcvt.s.w f20, x14, rtz
csrrs x14, fflags, x0
fence.i
fcvt.wu.s x18, f15, rup
csrrs x20, fflags, x0
fcvt.s.l f17, x17, rne
csrrs x20, fflags, x0
fsgnjx.d f17, f20, f19
csrrs x16, fflags, x0
fence.i
li x8, 2415919042
c.sd x15, 8(x8)
fadd.s f18, f20, f18, dyn
csrrs x14, fflags, x0
fle.s x17, f15, f14
csrrs x19, fflags, x0
fcvt.d.lu f18, x15, rtz
csrrs x14, fflags, x0
c.addi16sp sp, 16
li x12, 2415919057
ld x14, 0(x12)
fcvt.s.wu f19, x18, rmm
csrrs x16, fflags, x0
fmv.d.x f15, x14
csrrs x15, fflags, x0
fmsub.s f13, f16, f18, f16, rtz
csrrs x20, fflags, x0
c.and x15, x15
li x12, 2415919071
lw x19, 1(x12)
xor x18, x14, x19
c.addiw x19, -19
mul x19, x15, x18
li x12, 2415919035
c.ld x14, 0(x12)
flt.s x20, f13, f17
csrrs x19, fflags, x0
remu x17, x17, x20
subw x14, x19, x17
li x10, 2415919062
c.ld x14, 0(x10)
c.srli x14, 56
sub x15, x14, x15
remw x15, x17, x17
fence.i
li x2, 2415919039
c.ldsp x15, 8(sp)
fcvt.w.s x19, f19, dyn
csrrs x20, fflags, x0
fcvt.wu.d x16, f13, dyn
csrrs x18, fflags, x0
flt.d x18, f15, f19
csrrs x13, fflags, x0
csrrsi x18, dcsr, 22
fcvt.wu.s x17, f13, rtz
csrrs x15, fflags, x0
c.sub x13, x15
fcvt.s.d f13, f17, rup
csrrs x15, fflags, x0
fnmadd.d f16, f13, f15, f17, rtz
csrrs x15, fflags, x0
fmsub.d f15, f16, f16, f18, dyn
csrrs x17, fflags, x0
c.li x19, 9
li x11, 2415919062
c.ld x13, 0(x11)
fmv.d.x f18, x16
csrrs x17, fflags, x0
fmv.w.x f14, x17
csrrs x15, fflags, x0
li x10, 2415919049
fld f17, 5(x10)
csrrs x14, fflags, x0
fmv.x.d x13, f16
csrrs x19, fflags, x0
rem x15, x18, x13
fcvt.l.s x13, f14, rmm
csrrs x16, fflags, x0
fcvt.l.d x18, f13, rmm
csrrs x20, fflags, x0
c.srai x15, 1
csrrsi x16, dpc, 22
mulw x18, x20, x20
fcvt.s.d f19, f14, rdn
csrrs x18, fflags, x0
fmadd.s f14, f15, f19, f18, rne
csrrs x17, fflags, x0
fcvt.d.w f15, x18
csrrs x19, fflags, x0
fleq.s x16, f19, f14
csrrs x17, fflags, x0
mulh x16, x15, x16
fmin.s f20, f19, f17
csrrs x20, fflags, x0
li x16, 8263024395632762880
csrrw x18, mscratch, x16
fence.i
mulhu x15, x17, x18
fence.i
c.lui x19, 0x9
rem x19, x17, x16
fadd.d f14, f13, f13, dyn
csrrs x17, fflags, x0
lui x20, 430080
li x2, 2415919063
c.swsp x19, 4(sp)
fence.i
fadd.s f13, f20, f13, dyn
csrrs x16, fflags, x0
fence.i
remw x18, x19, x17
c.addiw x14, 26
mulh x17, x17, x16
mulhu x15, x17, x18
c.mv x14, x13
csrrci x14, fflags, 4
fence.i
feq.s x18, f20, f19
csrrs x19, fflags, x0
rem x17, x17, x19
c.ebreak
fence.tso
li x9, 2415919062
fsw f17, 14(x9)
csrrs x13, fflags, x0
fcvt.d.lu f18, x16, rne
csrrs x18, fflags, x0
fence.i
li x9, 2415919044
sw x18, 8(x9)
mulh x18, x17, x17
fmul.d f19, f19, f15, dyn
csrrs x19, fflags, x0
fmul.d f18, f13, f18, rtz
csrrs x18, fflags, x0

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
