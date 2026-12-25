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
li x13, 0x1d99a49fee1ac6b6
li x14, 0x117005194aa14722
li x15, 0xce4dae31f2c97e
li x16, 0xf655e21563649b1c
li x17, 0x1ee6c3c56d963ec2
li x18, 0x3368d42d2fe74817
li x19, 0x1c4e9004b1b23e56
li x20, 0xfe5071369795201e
li x8, 0xb98c1a8906258a3c
fmv.d.x f13, x8
li x8, 0x530024be16fc6b74
fmv.d.x f14, x8
li x8, 0xb8502de70ebe6c09
fmv.d.x f15, x8
li x8, 0x56d44baefd9ee09d
fmv.d.x f16, x8
li x8, 0x65a646ebef7b5dba
fmv.d.x f17, x8
li x8, 0xa59d0772868286bf
fmv.d.x f18, x8
li x8, 0x18e34a109ffb8c64
fmv.d.x f19, x8
li x8, 0x8551d8283abf7326
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8639c4651de9d8d5
sd x10, 0(x9)
li x10, 0xd66f8fdf1c1e3f38
sd x10, 8(x9)
li x10, 0x248443cf516149ab
sd x10, 16(x9)
li x10, 0xa94959b203cf225a
sd x10, 24(x9)
li x10, 0x7b49e44110718a7
sd x10, 32(x9)
li x10, 0x9de8ec6c48a968eb
sd x10, 40(x9)
li x10, 0x556bcfc4900ede09
sd x10, 48(x9)
li x10, 0xef7c358af8c15f01
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x8, 2415919048
fsd f17, 10(x8)
csrrs x18, fflags, x0
fence.i
fsgnjx.d f17, f18, f14
csrrs x20, fflags, x0
li x14, 8
csrrs x17, mcause, x14
fle.d x15, f19, f14
csrrs x16, fflags, x0
c.and x13, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f18, f13, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
froundnx.d f20, f16, rtz
csrrs x18, fflags, x0
mulw x15, x19, x16
fsgnjn.s f16, f17, f19
csrrs x17, fflags, x0
fround.s f20, f17, rdn
csrrs x14, fflags, x0
c.li x13, -26
fence.i
fmadd.d f19, f16, f18, f16, dyn
csrrs x14, fflags, x0
fmul.s f14, f16, f14, rdn
csrrs x14, fflags, x0
li x8, 2415919066
sb x14, 15(x8)
c.li x20, -14
sra x19, x17, x16
fleq.d x19, f14, f13
csrrs x16, fflags, x0
fmul.d f17, f18, f17, dyn
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
c.add x17, x13
fence.i
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x17
sraw x20, x13, x15
fence.i
fmsub.s f13, f18, f17, f19, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8191148931568790416 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2001550418062570991 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f20, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x13, 31
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f19, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.s f20, f20, f18, dyn
csrrs x20, fflags, x0
csrrwi x15, dscratch1, 16
fence.i
fcvt.l.s x20, f14, rup
csrrs x17, fflags, x0
fround.d f13, f16, rmm
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 9(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f20, f17, f18
csrrs x20, fflags, x0
fence.i
fence.i
li x13, 10
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrw x13, mcause, x13
fnmsub.s f13, f18, f18, f18, rdn
csrrs x17, fflags, x0
fdiv.s f15, f15, f18, rdn
csrrs x18, fflags, x0
fmv.x.w x13, f15
csrrs x13, fflags, x0
csrrwi x18, mtval2, 15
c.nop
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x17
c.srai x15, 11
sra x17, x14, x20
fleq.s x19, f14, f16
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
fsub.d f19, f18, f18, dyn
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 4(x8)
csrrs x19, fflags, x0
fle.s x14, f15, f15
csrrs x17, fflags, x0
c.andi x13, 8
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 3(x8)
csrrs x15, fflags, x0
div x16, x18, x18
fmax.d f18, f17, f16
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 50
fli.s f19, nan
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x16, x20, -47
csrrsi x15, dscratch1, 21
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f14, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
c.mv x20, x17
c.and x15, x14
fence.i
li x10, 2415919045
sd x15, 6(x10)
fsub.s f18, f19, f14, rdn
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x17, x18
mulhu x17, x15, x20
divu x19, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x20
li x12, 2415919072
fld f18, 12(x12)
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x14, x19
remu x13, x14, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, dyn
csrrs x19, fflags, x0
c.addi x17, -26
srl x13, x17, x16
fcvt.wu.d x17, f16, rdn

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
