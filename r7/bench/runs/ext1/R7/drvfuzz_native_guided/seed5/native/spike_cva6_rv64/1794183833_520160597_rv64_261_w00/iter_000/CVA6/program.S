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
li x13, 0xc83784af4fcd86b2
li x14, 0x3706ec70fe79bea2
li x15, 0x7fdfb8e9eb1cd86
li x16, 0xf21c100d17d87f92
li x17, 0x90f0fbb9659180
li x18, 0x2e9dee2dc42ae7af
li x19, 0x23b98cb62131bf5e
li x20, 0xdd7585ed2c3cebcc
li x8, 0xeaa6752e4bca30a1
fmv.d.x f13, x8
li x8, 0xeb5249ae9019070d
fmv.d.x f14, x8
li x8, 0x3486ee40bf91c930
fmv.d.x f15, x8
li x8, 0x5ebfbcf7d7be29f8
fmv.d.x f16, x8
li x8, 0xe43c16bf796e1477
fmv.d.x f17, x8
li x8, 0x2d961d203a67861
fmv.d.x f18, x8
li x8, 0x16656cb425bba707
fmv.d.x f19, x8
li x8, 0xb30b0d86ae298356
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5cb165a8007b4a71
sd x10, 0(x9)
li x10, 0x91838cfe848e1a4c
sd x10, 8(x9)
li x10, 0x1dee2a09ef3e737f
sd x10, 16(x9)
li x10, 0x340b6db65d0947ce
sd x10, 24(x9)
li x10, 0xd8f41aa836588133
sd x10, 32(x9)
li x10, 0xaef56755d83af26b
sd x10, 40(x9)
li x10, 0x17e0c09244b27b55
sd x10, 48(x9)
li x10, 0xa2be940fdbe97f61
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
fcvt.wu.d x17, f20, rmm
csrrs x17, fflags, x0
remuw x14, x19, x18
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x20, x18
c.addw x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 854965554 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3408892855 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f20, f20, f16
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 5(x9)
csrrs x18, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 5(x12)
fmsub.s f19, f17, f14, f17, rup
csrrs x16, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 6(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, rmm
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 7
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x19
c.srai x14, 59
remuw x17, x13, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rup
csrrs x14, fflags, x0
fcvt.lu.s x15, f20, rmm
csrrs x15, fflags, x0
remw x18, x19, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
fmv.w.x f18, x17
csrrs x15, fflags, x0
fmv.d.x f17, x17
csrrs x15, fflags, x0
fcvt.s.d f17, f16, rtz
csrrs x17, fflags, x0
fence.i
li x20, -9223372036854775780
csrrw x16, mcause, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x16, -837
csrrsi x13, fflags, 6
fadd.s f14, f19, f13, dyn
csrrs x20, fflags, x0
fleq.s x20, f18, f15
csrrs x16, fflags, x0
csrrsi x17, cycle, 31
fence.i
li x11, 2415919071
lw x18, 1(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x19, x20
csrrsi x13, dpc, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi x19, -11
li x15, -1 # SDModel boundary_value: integer boundary operand
slti x14, x15, -739
c.li x13, 19
fminm.d f15, f20, f18
csrrs x14, fflags, x0
fcvt.l.s x17, f16, dyn
csrrs x15, fflags, x0
fdiv.s f20, f15, f20, rdn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f20, f15, dyn
csrrs x17, fflags, x0
fmin.s f14, f14, f14
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x18, x14
fcvt.l.d x20, f15, dyn
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
mulhsu x20, x15, x14
rem x20, x19, x16
andi x15, x18, 1513
fcvt.w.d x18, f14, dyn
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x16, x18
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 12(x8)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.s f19, f14, f13, rup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3867727154334092209 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -3673747261440194440 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
sltiu x15, x18, -1410
li x11, 2415919068
sh x18, 8(x11)
fltq.s x20, f18, f15
csrrs x15, fflags, x0
fcvt.d.l f19, x17, rup
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rtz
csrrs x20, fflags, x0
fcvt.w.s x16, f13, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x15, x15
li x2, 2415919067
c.ldsp x18, 16(sp)
div x17, x15, x13
fence.i
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x16, x16, x14
csrrci x17, frm, 8
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x14, -619
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x16, fflags, x0
c.andi x15, -17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 4
c.ebreak
fence.i
fence.i
csrrwi x14, fflags, 10
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f20, f14, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x17, 868352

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
