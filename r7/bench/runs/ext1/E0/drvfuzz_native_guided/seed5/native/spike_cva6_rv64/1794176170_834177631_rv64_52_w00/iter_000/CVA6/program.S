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
li x13, 0xbf0c19a4bdd78253
li x14, 0x98dbab7d77c8c682
li x15, 0xec3eb8d3375f3b2d
li x16, 0xd0b00039c3fe723d
li x17, 0x55aeba39b7c384ce
li x18, 0x56ac867435cfefff
li x19, 0xda25dea207e7fb31
li x20, 0x2c321bcb23616167
li x8, 0x4b1363b9bf01cb6e
fmv.d.x f13, x8
li x8, 0xc9e392d0b0786ff4
fmv.d.x f14, x8
li x8, 0x598af8a39a45bd53
fmv.d.x f15, x8
li x8, 0x5ec3b5cb56dca874
fmv.d.x f16, x8
li x8, 0xafac35d0b66d63ae
fmv.d.x f17, x8
li x8, 0x81efac6f9b6d5add
fmv.d.x f18, x8
li x8, 0xd6fec9f656d59d1d
fmv.d.x f19, x8
li x8, 0x93b0a0da535b83ff
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef71ae889fe623ed
sd x10, 0(x9)
li x10, 0x9f60be4b9d6ecf80
sd x10, 8(x9)
li x10, 0x71666cd04fc657ae
sd x10, 16(x9)
li x10, 0x5fc46dc2b1983d67
sd x10, 24(x9)
li x10, 0xa1953a2d5a7ccb1f
sd x10, 32(x9)
li x10, 0x3cbb7b82e5358668
sd x10, 40(x9)
li x10, 0xc4f8257b90506595
sd x10, 48(x9)
li x10, 0xf1abe1ebdff782f4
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
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fence ior, io
remw x15, x16, x15
sltiu x18, x17, -1866
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addw x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f17, f15, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x16, x16, -336
c.ebreak
fmadd.d f13, f16, f19, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x10)
fmaxm.d f19, f16, f13
csrrs x13, fflags, x0
fsqrt.d f16, f13, rdn
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x15, x17, x18
c.lui x18, 0xffff7
c.srai x13, 29
fence.i
fdiv.s f20, f17, f17, rmm
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.slli x17, 18
li x9, 2415919057
lw x18, 15(x9)
fnmsub.d f13, f15, f18, f14, dyn
csrrs x17, fflags, x0
fence.i
mulw x15, x14, x17
fence.i
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x19
c.subw x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 12
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x19, dyn
csrrs x20, fflags, x0
fsub.s f18, f17, f16, dyn
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x19
li x12, 2415919070
sw x19, 3(x12)
divu x19, x14, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x20, x17, x16
fltq.s x14, f20, f18
csrrs x20, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f20, x16
csrrs x20, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x20
divu x16, x20, x18
ori x19, x18, 124
fdiv.s f14, f15, f17, rup
csrrs x13, fflags, x0
fcvt.d.l f20, x19, rup
csrrs x20, fflags, x0
fminm.s f19, f13, f13
csrrs x19, fflags, x0
lui x15, 1036288
slliw x20, x13, 31
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, rne
csrrs x15, fflags, x0
fround.s f16, f19, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x8)
li x9, 2415919053
lw x15, 11(x9)
fence.i
fence.i
c.addw x14, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x15, x17, x20
li x19, 5099095680393893141
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x12)
fmaxm.s f15, f15, f19
csrrs x20, fflags, x0
fround.d f19, f20, rdn
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x16
fmaxm.d f14, f15, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x19, f19, f19
csrrs x14, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 16(x12)
csrrs x13, fflags, x0
csrrci x20, fflags, 18
or x15, x20, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 27
fence.i
c.li x19, -1
fence.i
fence.i
remw x19, x13, x14
srliw x14, x20, 21
addi x19, x13, -201
fsqrt.s f20, f17, rup
csrrs x14, fflags, x0
mulh x18, x15, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x20
fmaxm.d f14, f14, f14
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x18
c.lui x17, 0xfffe9
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x15
feq.s x13, f18, f17
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.l f19, x16, rne
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fmsub.s f20, f13, f17, f14, rmm
csrrs x17, fflags, x0
fle.d x16, f20, f13
csrrs x19, fflags, x0
fminm.s f14, f18, f20
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 63
fence.i
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 15(x8)
csrrs x16, fflags, x0
fround.d f20, f20, rdn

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
