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
li x13, 0xa9a66e60cd1d3589
li x14, 0x6929aed60f6039fc
li x15, 0xa3f1d9e8d92d94b
li x16, 0xd347180eafa3c356
li x17, 0x92813877f6d37afa
li x18, 0x38e2dcf9625b27f5
li x19, 0x961179b897ab9c04
li x20, 0xd1b6e27f163a7149
li x8, 0x9cf193d5c6f3d9af
fmv.d.x f13, x8
li x8, 0x946357b37c696ae1
fmv.d.x f14, x8
li x8, 0x342908a8170df9e0
fmv.d.x f15, x8
li x8, 0x2d536da6427bba83
fmv.d.x f16, x8
li x8, 0x554038cb0fa48593
fmv.d.x f17, x8
li x8, 0x5d382bf344606c32
fmv.d.x f18, x8
li x8, 0xf9375cb421941521
fmv.d.x f19, x8
li x8, 0xd1295d5f639373fb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1bea9218d7824ba3
sd x10, 0(x9)
li x10, 0x8e6c55776e3a863c
sd x10, 8(x9)
li x10, 0x6a242e903d3a36d6
sd x10, 16(x9)
li x10, 0x42259d824ba3ba4c
sd x10, 24(x9)
li x10, 0x56da9d91b80903c9
sd x10, 32(x9)
li x10, 0xc110cad885428e95
sd x10, 40(x9)
li x10, 0xd0c9b4633855a3bc
sd x10, 48(x9)
li x10, 0x3d132c47a9e4cd6c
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
fcvt.d.wu f16, x19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x18, -1424439471605000376
csrrw x20, dscratch0, x18
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 15(x12)
csrrs x18, fflags, x0
csrrsi x20, fcsr, 23
c.srai x14, 36
fminm.d f13, f13, f13
csrrs x18, fflags, x0
srl x19, x19, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -1002780706796860233 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x13, x15, x18
fence.i
c.lui x14, 0xfffea
fence.i
mulw x18, x15, x17
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 15(x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, rne
csrrs x16, fflags, x0
fence.i
c.xor x15, x14
c.or x13, x14
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 6(x11)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x11)
fcvt.wu.s x17, f16, rne
csrrs x13, fflags, x0
ori x16, x14, -751
fle.d x14, f14, f16
csrrs x16, fflags, x0
fsgnjx.s f16, f19, f16
csrrs x16, fflags, x0
sra x13, x17, x16
li x9, 2415919035
fsw f15, 13(x9)
csrrs x15, fflags, x0
froundnx.s f17, f14, rne
csrrs x18, fflags, x0
c.subw x15, x15
srai x16, x19, 57
fsqrt.d f17, f16, rne
csrrs x16, fflags, x0
fcvt.d.w f18, x14
csrrs x17, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, rtz
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x19, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 5
fcvt.s.lu f14, x17, dyn
csrrs x14, fflags, x0
c.or x14, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, rne
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x18
divw x14, x19, x13
fmax.s f19, f20, f17
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x15
fsqrt.d f20, f14, rmm
csrrs x19, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 2(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fcvt.lu.d x15, f14, rmm
csrrs x20, fflags, x0
c.and x13, x15
sub x16, x14, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srl x13, x16, x15
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x16, x13
c.srai x14, 40
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
feq.d x20, f17, f16
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f16, f14, f13, f13, rdn
csrrs x20, fflags, x0
fmax.d f14, f13, f13
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x18
li x9, 2415919043
sw x15, 13(x9)
fence.i
li x12, 2415919067
lbu x20, 10(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.s f18, f18, dyn
csrrs x18, fflags, x0
c.and x13, x13
fmax.s f19, f17, f14
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f17, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919039
fsd f16, 16(x9)
csrrs x20, fflags, x0
fmax.d f15, f18, f15
csrrs x17, fflags, x0
divu x20, x17, x20
fleq.d x16, f14, f17
csrrs x15, fflags, x0
li x8, 2415919032
lwu x18, 0(x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x13, x19
fence.i
sraw x17, x17, x18
csrrci x19, dscratch0, 24
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x13, 25
fsqrt.s f16, f17, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1287272659606657240 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -3025987785156561364 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x18, x18
fsgnjn.s f17, f18, f18
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x18, x19, -1513
c.nop
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x15, x20, 10
csrrsi x20, cycle, 30
subw x18, x15, x18
remuw x17, x20, x16
fcvt.d.l f13, x16, dyn
csrrs x16, fflags, x0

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
