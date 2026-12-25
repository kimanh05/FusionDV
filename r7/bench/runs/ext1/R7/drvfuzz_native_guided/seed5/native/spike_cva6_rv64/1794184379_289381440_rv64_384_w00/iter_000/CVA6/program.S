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
li x13, 0xbe8d5ebbf80e49f
li x14, 0x1093a398b66c2205
li x15, 0xbd15d0222e39e565
li x16, 0x63c863ff83248913
li x17, 0xba4ec720eec7c069
li x18, 0x13a240ba79d5c00f
li x19, 0x5ae195c8745b0968
li x20, 0xe69c03a40ea4bebb
li x8, 0x980e93d7f553dac1
fmv.d.x f13, x8
li x8, 0x212a2cbeed2ba156
fmv.d.x f14, x8
li x8, 0x402a8c47c12d121b
fmv.d.x f15, x8
li x8, 0x3c661941ea9724a2
fmv.d.x f16, x8
li x8, 0xe900e4da6a00a775
fmv.d.x f17, x8
li x8, 0xae3c491228ed0977
fmv.d.x f18, x8
li x8, 0x5fe0226beeb10332
fmv.d.x f19, x8
li x8, 0x9f1c567877bf6693
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x73e70415b357ad7e
sd x10, 0(x9)
li x10, 0xe3ccacfd07237abe
sd x10, 8(x9)
li x10, 0xb5bbf57af0480645
sd x10, 16(x9)
li x10, 0x5303b04ffd924164
sd x10, 24(x9)
li x10, 0x90680b406b945b09
sd x10, 32(x9)
li x10, 0x2a947a002035f7f
sd x10, 40(x9)
li x10, 0x2c371d76604f7cf4
sd x10, 48(x9)
li x10, 0x4b87ea5fcc3fcea3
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919059
c.ldsp x16, 8(sp)
slti x16, x15, 270
c.or x14, x15
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 11(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvtmod.w.d x14, f14, rtz
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
subw x15, x19, x13
fmaxm.d f16, f14, f15
csrrs x15, fflags, x0
csrrwi x17, fcsr, 28
div x18, x15, x18
c.srli x15, 46
li x13, -3239831878072210017
csrrs x17, mscratch, x13
fcvt.d.s f16, f15
csrrs x20, fflags, x0
fltq.d x19, f17, f20
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x19, x19, x15
li x2, 2415919037
c.lwsp x16, 16(sp)
fmax.d f13, f16, f19
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2123251271378342774 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2075608541647920993 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 11(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x18, x17, x17
fdiv.d f19, f20, f20, rmm
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 1542
fence.i
fmin.s f13, f17, f16
csrrs x17, fflags, x0
fsqrt.d f17, f18, dyn
csrrs x15, fflags, x0
li x11, 2415919039
sb x17, 14(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x15
fsub.s f16, f16, f19, rne
csrrs x14, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 10(x9)
c.srai x13, 51
fence.i
csrrsi x18, fflags, 2
li x10, 2415919052
lhu x16, 3(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f16, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.s f20, f19, f17
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.subw x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
slti x19, x20, 1675
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
mulh x19, x20, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x15, x14
fsgnjn.d f17, f18, f19
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x17, x20
fence.i
sltiu x14, x13, -13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x20, x16
mulhu x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fsub.s f14, f17, f20, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.s x20, f13, dyn
csrrs x15, fflags, x0
lui x13, 352256
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 0(x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x20, x15
fsqrt.s f16, f15, rup
csrrs x20, fflags, x0
fence.i
fence.i
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
remw x14, x19, x16
mulh x13, x17, x17
fence.i
fsgnjn.d f19, f17, f15
csrrs x19, fflags, x0
mulh x16, x15, x16
addw x14, x15, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x13
fltq.s x18, f16, f20
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 16(x9)
csrrs x20, fflags, x0
fmv.x.d x17, f18
csrrs x16, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
fence.i
c.srli x14, 35
fnmadd.s f15, f20, f16, f13, dyn
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand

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
