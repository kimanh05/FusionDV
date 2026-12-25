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
li x13, 0x5a056997db94c19
li x14, 0x7f2afb1f0bd25ac8
li x15, 0x66206b711744e7a5
li x16, 0x2c7f9c2e5a363823
li x17, 0x9ec8b30318bdd34
li x18, 0xbd8f8946f660aa35
li x19, 0x1302aaeb9729f7a7
li x20, 0x4ff533665eaa524b
li x8, 0x171b3b6d84633962
fmv.d.x f13, x8
li x8, 0xf1a76cbd46210b4c
fmv.d.x f14, x8
li x8, 0x1db6c7c6a2007b0b
fmv.d.x f15, x8
li x8, 0xac31b6ba74e1b3e5
fmv.d.x f16, x8
li x8, 0xdea57158adeca257
fmv.d.x f17, x8
li x8, 0xa638186586745206
fmv.d.x f18, x8
li x8, 0x4670fe2a0db6ea64
fmv.d.x f19, x8
li x8, 0x2d7cd4073e0ad0a4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3cb8abb4bcc663e6
sd x10, 0(x9)
li x10, 0x4bd51df4d5f869ed
sd x10, 8(x9)
li x10, 0x8522ab3dfd55e703
sd x10, 16(x9)
li x10, 0xef13e08af515078f
sd x10, 24(x9)
li x10, 0x6fd02ba5e0b948dc
sd x10, 32(x9)
li x10, 0x359159cd4f945f83
sd x10, 40(x9)
li x10, 0x4e8a690735d80afe
sd x10, 48(x9)
li x10, 0xb03ce5e58d44822e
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
fence.i
fence.i
fcvt.l.d x18, f20, rmm
csrrs x19, fflags, x0
fmsub.d f16, f14, f20, f20, rup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x16, x16
li x11, 2415919045
fld f16, 3(x11)
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f16, f14, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x11, 2415919044
sh x20, 13(x11)
fcvt.w.s x16, f20, rtz
csrrs x20, fflags, x0
mulh x14, x18, x20
fsgnjx.s f13, f13, f14
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, 13
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x15
fence.i
fsgnj.s f20, f18, f13
csrrs x18, fflags, x0
c.nop
fence.i
fleq.s x20, f14, f13
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 10(x10)
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x14, x14
li x8, 2415919071
c.sd x14, 8(x8)
li x11, 2415919052
c.sw x15, 16(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.mv x14, x18
divuw x15, x18, x18
c.li x19, 3
fltq.d x19, f19, f18
csrrs x20, fflags, x0
li x10, 2415919065
c.ld x15, 0(x10)
csrrci x20, dscratch0, 8
li x12, 2415919070
c.ld x14, 0(x12)
slliw x14, x17, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f13, f16, f17
csrrs x13, fflags, x0
fence.i
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x15, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3208057189 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 862676016 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f14, f17, rdn
csrrs x19, fflags, x0
mulhu x15, x13, x14
fle.s x20, f14, f16
csrrs x19, fflags, x0
li x8, 2415919054
lwu x13, 2(x8)
fmsub.d f20, f19, f14, f15, rup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
mul x14, x16, x20
fclass.d x20, f19
csrrs x14, fflags, x0
li x10, 2415919052
lw x19, 1(x10)
fmin.d f14, f20, f16
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x14
fence rw, iorw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x16, dscratch0, 18
fsgnj.d f14, f17, f15
csrrs x17, fflags, x0
fle.s x16, f15, f13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f17, f19, f20
csrrs x16, fflags, x0
divuw x15, x20, x18
fnmsub.s f15, f15, f14, f15, rne
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x16, x18, 17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
froundnx.d f20, f20, dyn
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 8(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8564715623611992893 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -5820235029962669059 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919070
c.ldsp x17, 16(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 0(x12)
csrrs x18, fflags, x0
fence.i
fnmadd.d f18, f17, f18, f13, rdn
csrrs x13, fflags, x0
fadd.s f19, f17, f19, rmm
csrrs x18, fflags, x0
fli.s f15, 0.375
csrrs x17, fflags, x0
fadd.s f13, f16, f20, dyn
csrrs x19, fflags, x0
fence.i
fsqrt.d f20, f17, rdn
csrrs x15, fflags, x0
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
