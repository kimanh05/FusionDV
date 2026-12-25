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
li x13, 0xd3ec2d57beb225f2
li x14, 0x23275debc902f6c
li x15, 0x932b3f525369f592
li x16, 0x2e24a9b1bbda3b6e
li x17, 0xbfb0e529386dabb
li x18, 0x6fb8511d1e35e220
li x19, 0x6c772cfb820c63b3
li x20, 0x288868eea4b781
li x8, 0x2d790afead5fb1f6
fmv.d.x f13, x8
li x8, 0xec0901c83da264f6
fmv.d.x f14, x8
li x8, 0x38f4db601c956385
fmv.d.x f15, x8
li x8, 0xdcc7db4820e60405
fmv.d.x f16, x8
li x8, 0x5de337f1b1398627
fmv.d.x f17, x8
li x8, 0xd30aff2abcfaa9d4
fmv.d.x f18, x8
li x8, 0xfb1531686010c4d
fmv.d.x f19, x8
li x8, 0x2d21f2d5add87619
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95606d1b56c21f09
sd x10, 0(x9)
li x10, 0x15bf5c5e288367df
sd x10, 8(x9)
li x10, 0x2a6d4866ce2ab3c1
sd x10, 16(x9)
li x10, 0xcc5d831eace76db1
sd x10, 24(x9)
li x10, 0x2ad4b45867196d37
sd x10, 32(x9)
li x10, 0x2838de8807ef16f0
sd x10, 40(x9)
li x10, 0xe6ef50178f3e3e4e
sd x10, 48(x9)
li x10, 0x9163adc44eceac50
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
li x17, 8696914447239613745
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval2, x17
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 13(x11)
fence.i
li x20, 8595556329766669020
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x20
fence.i
fcvt.s.l f20, x17, rmm
csrrs x14, fflags, x0
slliw x18, x14, 16
fltq.s x13, f13, f16
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -28
c.xor x15, x15
mulhu x17, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919048
fsd f19, 16(x10)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x20
mulw x14, x20, x19
li x9, 2415919039
sd x13, 8(x9)
li x9, 2415919065
fsd f18, 2(x9)
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 25
fence.i
fcvt.d.lu f17, x18, dyn
csrrs x14, fflags, x0
and x16, x14, x19
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x17
sra x18, x17, x13
fdiv.d f15, f14, f20, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.d x13, f19, dyn
csrrs x18, fflags, x0
fle.d x18, f18, f14
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -6260264985779577416 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 7073872811180842204 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f14, x20, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x13, x17, -1577
fmin.s f20, f18, f20
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.w.x f16, x20
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fle.s x16, f17, f20
csrrs x19, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 11(x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x18
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x10)
fmaxm.d f13, f13, f13
csrrs x17, fflags, x0
fcvt.l.d x14, f16, rne
csrrs x18, fflags, x0
fsgnjn.s f14, f20, f17
csrrs x19, fflags, x0
addiw x20, x20, -1422
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 16(sp)
fence.i
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x19, x20
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 15(x8)
csrrs x19, fflags, x0
divuw x20, x19, x16
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x14, x18
fminm.d f17, f14, f20
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x20, 8
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 5(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
mul x19, x13, x19
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x19, x18, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x16, x18
li x8, 2415919056
lb x16, 8(x8)
li x2, 2415919043
c.ldsp x14, 16(sp)
sub x16, x13, x14
froundnx.d f19, f18, dyn
csrrs x15, fflags, x0
fnmsub.s f18, f17, f18, f18, dyn
csrrs x15, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 14(x11)
csrrs x18, fflags, x0
c.and x15, x13
fltq.s x19, f13, f16
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x19, x15, x17
c.subw x14, x14
fsqrt.s f17, f14, dyn
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
c.ebreak
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 2(x12)
c.srai x13, 57
csrrwi x17, fflags, 30
fround.s f16, f19, dyn
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2026131317 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3457649157 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 8(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrci x20, mscratch, 0
fence.i
divu x14, x20, x14
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup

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
