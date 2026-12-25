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
li x13, 0xbecf95d17a4628cf
li x14, 0x6bf406793986f201
li x15, 0xb798d04be0b532ff
li x16, 0x98e698c0fae4b20e
li x17, 0x57161c1cc04e6c91
li x18, 0x442517c4510da93a
li x19, 0x92faec983e4353e1
li x20, 0x5e749cd1240d46c9
li x8, 0xf5106491bfafeab9
fmv.d.x f13, x8
li x8, 0xd699ba4e8b157cd3
fmv.d.x f14, x8
li x8, 0xea283cd3f635652e
fmv.d.x f15, x8
li x8, 0x48070d5b70e598a6
fmv.d.x f16, x8
li x8, 0xc73935edd15dc93
fmv.d.x f17, x8
li x8, 0xdbe1aff076ce827f
fmv.d.x f18, x8
li x8, 0x13cbd01d2044847
fmv.d.x f19, x8
li x8, 0x32089924fd49f5f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd620d61034e8b693
sd x10, 0(x9)
li x10, 0xd562f25d075eff7e
sd x10, 8(x9)
li x10, 0x1534c7fc45639dca
sd x10, 16(x9)
li x10, 0x22b0f2bdc3dac94e
sd x10, 24(x9)
li x10, 0xbee48e8531384fdd
sd x10, 32(x9)
li x10, 0x60d2a71d48d9fe7b
sd x10, 40(x9)
li x10, 0x1f256b554032158d
sd x10, 48(x9)
li x10, 0xa7f774ed3eead19c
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
fcvt.d.l f20, x20, dyn
csrrs x19, fflags, x0
li x10, 2415919066
lhu x14, 15(x10)
fence.tso
fcvtmod.w.d x15, f20, rtz
csrrs x14, fflags, x0
fdiv.d f17, f16, f14, rdn
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fmsub.s f18, f17, f18, f15, dyn
csrrs x16, fflags, x0
c.xor x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f16, f19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x17
mul x20, x18, x14
fence.tso
remw x13, x15, x17
fmv.w.x f14, x16
csrrs x13, fflags, x0
li x9, 2415919032
lbu x16, 9(x9)
c.lui x16, 0xb
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f16, f19, f14, f15, dyn
csrrs x20, fflags, x0
fence.i
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x14
fcvt.s.lu f17, x17, dyn
csrrs x18, fflags, x0
fsub.d f14, f14, f13, rdn
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 3
fmaxm.s f14, f18, f15
csrrs x19, fflags, x0
csrrci x14, cycle, 23
fcvt.l.d x16, f13, dyn
csrrs x20, fflags, x0
sll x19, x13, x14
fcvt.d.wu f16, x20
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 5(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -685
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f17, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1140991836
csrrc x20, dcsr, x13
remu x18, x16, x16
slti x15, x16, 1806
li x9, 2415919057
c.ld x14, 8(x9)
fsqrt.d f19, f15, rup
csrrs x17, fflags, x0
fdiv.s f19, f20, f19, rtz
csrrs x15, fflags, x0
srliw x13, x15, 28
fmaxm.d f20, f20, f13
csrrs x20, fflags, x0
fence.i
remuw x20, x16, x16
li x17, 1290049519284250717
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrw x16, cycle, x17
mulw x18, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x19, x17
mulhsu x14, x13, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 0(x11)
li x18, -3280701563653525598
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x17, mtval, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2895330600339573067 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4349528803450624199 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f17, f15, f20
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 8(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x19, f14, dyn
csrrs x18, fflags, x0
c.or x15, x14
li x12, 2415919054
fsw f20, 8(x12)
csrrs x19, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 13(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.and x15, x13
li x10, 2415919048
c.lw x15, 0(x10)
remw x17, x18, x16
or x18, x18, x14
fsgnjx.s f18, f20, f15
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 41
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x16, f17, f15
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 8(x12)
csrrs x13, fflags, x0
feq.d x18, f16, f14
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x14, x17, x16
li x12, 2415919067
fld f16, 8(x12)
csrrs x13, fflags, x0
c.ebreak
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x16
fli.s f17, 0x1.0p-4
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
mulhsu x14, x15, x13
fsgnjn.s f19, f17, f20
csrrs x16, fflags, x0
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
