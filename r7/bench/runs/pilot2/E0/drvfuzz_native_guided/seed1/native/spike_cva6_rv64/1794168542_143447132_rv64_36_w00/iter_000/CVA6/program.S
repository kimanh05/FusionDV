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
li x13, 0x111bd701144ecc4e
li x14, 0x4112f6ea2ce83095
li x15, 0xbf59cec3f2c2362a
li x16, 0x7c95c794bfad03d4
li x17, 0x1a0f1b4355a01c67
li x18, 0x3a1b3acb9523932e
li x19, 0x3e5ee3a7caf2a591
li x20, 0x8dda055168990c64
li x8, 0x935912812283190e
fmv.d.x f13, x8
li x8, 0x91115dee11788b99
fmv.d.x f14, x8
li x8, 0x3a61534f21144d19
fmv.d.x f15, x8
li x8, 0x21b9e19e8dfb1539
fmv.d.x f16, x8
li x8, 0x60e894eb0d79d8a8
fmv.d.x f17, x8
li x8, 0x4ba580457938f48
fmv.d.x f18, x8
li x8, 0xa774dd38b4cc6c86
fmv.d.x f19, x8
li x8, 0x8b8dc81f7e0a1987
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7625cf15e1d4f256
sd x10, 0(x9)
li x10, 0x7cdb6fcd0c382460
sd x10, 8(x9)
li x10, 0x34d96eef79006bb3
sd x10, 16(x9)
li x10, 0x4e2380bf641f354f
sd x10, 24(x9)
li x10, 0xeb46d36bcb015a89
sd x10, 32(x9)
li x10, 0x2eabbd25e228882f
sd x10, 40(x9)
li x10, 0x68ea647dd76b2bc7
sd x10, 48(x9)
li x10, 0x899b66603ef2432c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x8, 2415919069
flw f19, 4(x8)
csrrs x16, fflags, x0
csrrsi x17, cycle, 14
fence.i
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
and x16, x16, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x20
fnmsub.s f16, f19, f15, f16, dyn
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
fclass.d x20, f17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x15, frm, 1
c.slli x18, 60
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f13, f17, f19, dyn
csrrs x13, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 12(x8)
c.lui x19, 0x16
c.srli x15, 23
mulhsu x16, x18, x18
fmv.x.w x14, f14
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, rdn
csrrs x17, fflags, x0
fmul.d f20, f19, f19, dyn
csrrs x16, fflags, x0
fmadd.s f15, f16, f19, f13, rup
csrrs x14, fflags, x0
li x9, 2415919065
c.sd x14, 8(x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x14
fmv.d.x f19, x15
csrrs x16, fflags, x0
fence.i
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 1(x11)
csrrs x17, fflags, x0
remuw x17, x18, x13
fmaxm.s f15, f13, f16
csrrs x17, fflags, x0
mulw x20, x13, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x18, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x17, x16
fsqrt.d f13, f13, dyn
csrrs x20, fflags, x0
fence.i
mulhu x14, x14, x16
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x12)
fcvt.s.l f14, x13, dyn
csrrs x15, fflags, x0
fence.i
li x9, 2415919055
fsd f13, 4(x9)
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 16(x11)
fclass.d x14, f20
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, -15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -29
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 7(x10)
csrrs x13, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x18, x14
remu x14, x15, x14
fsub.s f13, f19, f18, rup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
sra x19, x20, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
andi x14, x20, 465
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x19, fflags, x0
li x11, 2415919053
c.ld x14, 8(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f19, f18, f14, f15, rtz
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x13
fcvt.s.wu f16, x18, dyn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x15, x18
mul x17, x18, x15
fcvt.w.s x16, f14, rdn
csrrs x15, fflags, x0
flt.s x19, f18, f17
csrrs x18, fflags, x0
fence.i
xori x17, x16, 72
c.lui x13, 0x1a
fmv.d.x f18, x19
csrrs x15, fflags, x0
fsgnj.d f17, f15, f19
csrrs x14, fflags, x0
fence.i
xori x19, x18, -779
fmv.x.d x18, f17
csrrs x20, fflags, x0
fsgnj.d f16, f20, f13
csrrs x16, fflags, x0
sllw x13, x18, x15
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x15, x18
fclass.d x18, f18
csrrs x18, fflags, x0
fnmsub.s f16, f13, f17, f17, rdn
csrrs x18, fflags, x0
li x20, 1
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, fcsr, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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
