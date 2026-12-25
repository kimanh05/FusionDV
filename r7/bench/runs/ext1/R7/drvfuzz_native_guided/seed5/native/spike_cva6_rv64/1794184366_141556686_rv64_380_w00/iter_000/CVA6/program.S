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
li x13, 0xf56378f7257d33f7
li x14, 0x771a1196d4f77035
li x15, 0x56d439ef64b4aebd
li x16, 0xe935819c0e556e2f
li x17, 0x44e1e529574d37d3
li x18, 0xe1c0df7ba0a59776
li x19, 0x3c870c2d2340a3f7
li x20, 0x9475ac34807b59e5
li x8, 0x5e11fa08b1ffcaa1
fmv.d.x f13, x8
li x8, 0x9333b13868cf223f
fmv.d.x f14, x8
li x8, 0x78ff73c72a32ede3
fmv.d.x f15, x8
li x8, 0x3cad6a2a238ef197
fmv.d.x f16, x8
li x8, 0x884fb151c8e97715
fmv.d.x f17, x8
li x8, 0xaec1a3e0a3a58b45
fmv.d.x f18, x8
li x8, 0xdd4aaed811ace15f
fmv.d.x f19, x8
li x8, 0x31e0e0ebfcde0150
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3eefc18956c004a3
sd x10, 0(x9)
li x10, 0xa02a4562ca3263f2
sd x10, 8(x9)
li x10, 0x60f7581e506486b1
sd x10, 16(x9)
li x10, 0x61531a8c116d46af
sd x10, 24(x9)
li x10, 0x6312a45ac3c0d034
sd x10, 32(x9)
li x10, 0x5a55b76eb4709896
sd x10, 40(x9)
li x10, 0x27625d1c59f9005e
sd x10, 48(x9)
li x10, 0x92257f331c491260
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
li x2, 2415919053
c.sdsp x19, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srliw x20, x19, 23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.d x20, f19, rdn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sll x15, x15, x13
fence.i
fence.i
fence.i
fcvt.l.s x16, f17, rne
csrrs x18, fflags, x0
froundnx.s f13, f14, dyn
csrrs x15, fflags, x0
fmsub.s f13, f15, f13, f18, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f13, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.s x15, f20, rdn
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
remw x13, x13, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 2012
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x17, x20, -503
sltiu x19, x15, -1750
fnmadd.s f15, f14, f18, f20, rne
csrrs x15, fflags, x0
fence o, o
c.xor x13, x14
remw x19, x16, x16
fence.i
mulw x14, x15, x13
c.addi16sp sp, 16
fclass.d x16, f15
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fround.s f19, f20, dyn
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x12)
mulw x15, x17, x15
fmin.s f19, f18, f18
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
ori x18, x15, 1528
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x13, x13, 1
c.lui x14, 0x1a
li x14, 1 # SDModel boundary_value: integer boundary operand
ori x15, x14, -524
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x19, 1162432052634432695
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch1, x19
divuw x14, x13, x13
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x18
c.li x18, 28
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
li x2, 2415919044
c.swsp x14, 0(sp)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 12(x8)
c.or x14, x14
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x12)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x18, fflags, 6
fle.s x19, f17, f16
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x13, f14, f13
csrrs x20, fflags, x0
fmaxm.d f19, f20, f18
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fleq.s x14, f15, f18
csrrs x15, fflags, x0
add x17, x15, x17
csrrci x20, cycle, 22
li x11, 2415919038
flw f20, 4(x11)
csrrs x13, fflags, x0
fcvt.s.w f20, x16, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x17, x15, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, 23
fmaxm.s f14, f13, f14
csrrs x20, fflags, x0
li x10, 2415919065
ld x14, 1(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, dyn
csrrs x14, fflags, x0
fence.i
divw x15, x15, x15
c.srai x15, 10
fcvt.wu.d x16, f13, rne
csrrs x17, fflags, x0
fsqrt.d f19, f16, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f15, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x20, x18, x16
fence.i
divw x18, x14, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fmin.s f18, f16, f14
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 10
fcvt.wu.d x13, f19, dyn
csrrs x20, fflags, x0
mulw x14, x16, x16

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
