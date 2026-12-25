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
li x13, 0xe1ab40048a8b2999
li x14, 0x1c74eb194521659e
li x15, 0x87fe95b47d32d001
li x16, 0xe0b43594b76bbe7b
li x17, 0x9bcf2af66858a377
li x18, 0x9bc08733eef17c85
li x19, 0xa03c5c5fcbe2ee52
li x20, 0x120beb26411abd5f
li x8, 0x7cdb6b1dfd9ef99d
fmv.d.x f13, x8
li x8, 0x817e3914aa52a191
fmv.d.x f14, x8
li x8, 0x33c93b62fa2add8
fmv.d.x f15, x8
li x8, 0xc72c149289e8bc6a
fmv.d.x f16, x8
li x8, 0x21d96eb1c046db5a
fmv.d.x f17, x8
li x8, 0x73552556a33880e4
fmv.d.x f18, x8
li x8, 0xdd4a6cfc4fc7c447
fmv.d.x f19, x8
li x8, 0x97fd77b890955f36
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x79ab923a7909b111
sd x10, 0(x9)
li x10, 0xfdfaee68edbf5501
sd x10, 8(x9)
li x10, 0x57512af4be6e19dc
sd x10, 16(x9)
li x10, 0x5506c314cb89ce47
sd x10, 24(x9)
li x10, 0x520d54a38de1f3d2
sd x10, 32(x9)
li x10, 0x7ac5633b31f13753
sd x10, 40(x9)
li x10, 0x79f43c2454f4c2fd
sd x10, 48(x9)
li x10, 0x1a846d2b786cb6ad
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, 1810
fadd.d f17, f13, f13, rup
csrrs x16, fflags, x0
fence.i
fcvt.s.lu f20, x20, rne
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x16, x14
c.subw x14, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x13
li x11, 2415919062
lw x13, 7(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli x14, x17, 28
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fadd.d f20, f14, f16, dyn
csrrs x15, fflags, x0
srliw x17, x16, 21
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x14
li x12, 2415919057
lw x20, 16(x12)
li x8, 2415919039
fsd f20, 9(x8)
csrrs x13, fflags, x0
fence.i
fmaxm.s f15, f19, f20
csrrs x17, fflags, x0
fence.tso
fence.i
c.or x14, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -3
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 16(x10)
fcvt.s.l f18, x16, rup
csrrs x18, fflags, x0
fmv.d.x f19, x20
csrrs x20, fflags, x0
c.srai x14, 11
divuw x13, x20, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x17, x14, x19
c.srai x13, 6
li x13, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x17
fsgnjn.d f14, f14, f18
csrrs x16, fflags, x0
fcvt.s.l f15, x18, dyn
csrrs x13, fflags, x0
c.nop
fence.i
froundnx.s f15, f13, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
remuw x15, x13, x20
fmv.w.x f13, x14
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srai x19, x20, 38
c.mv x14, x18
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
csrrwi x17, mtval, 12
fmsub.s f15, f15, f17, f17, rne
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x18, 1880
li x11, 2415919063
sb x19, 9(x11)
lui x14, 958464
fmv.d.x f17, x13
csrrs x17, fflags, x0
csrrwi x18, mtval2, 8
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x17, x14
srliw x15, x18, 16
fcvt.l.d x15, f13, dyn
csrrs x16, fflags, x0
csrrsi x14, mscratch, 29
fsgnjn.d f18, f16, f13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x14, 0xfffed
csrrsi x16, time, 25
fence.i
c.sub x13, x15
csrrci x13, dpc, 2
li x2, 2415919034
c.ldsp x14, 0(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x16, fflags, x0
fmul.d f19, f16, f20, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f16, f13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.s.lu f14, x20, dyn
csrrs x17, fflags, x0
c.or x14, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 8(x8)
csrrs x17, fflags, x0
mulhu x14, x14, x13
divw x15, x18, x19
li x15, -4137781910669101727
csrrw x17, mscratch, x15
c.xor x13, x14
fli.s f20, 8.0
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f14, f20, f16
csrrs x13, fflags, x0
fcvt.d.wu f13, x17
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 7(x9)
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x14
remw x16, x19, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x17, x19, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addi x20, 13
fltq.d x20, f19, f13
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand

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
