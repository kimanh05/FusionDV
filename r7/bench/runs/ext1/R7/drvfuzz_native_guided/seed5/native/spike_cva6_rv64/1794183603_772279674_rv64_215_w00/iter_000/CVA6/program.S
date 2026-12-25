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
li x13, 0xc8a07912dfeb833f
li x14, 0x91232631c6d61ea9
li x15, 0x166da7a2170a0d15
li x16, 0xfdcad82c8e3f79a2
li x17, 0xdb0f17d8bb4fda53
li x18, 0x7fce6e047236254
li x19, 0x26d84b278747b705
li x20, 0xc7036111adfc0454
li x8, 0xfefd64d96d4a22e6
fmv.d.x f13, x8
li x8, 0x2f35f7fdefb8d036
fmv.d.x f14, x8
li x8, 0xaeed3ebf86176f88
fmv.d.x f15, x8
li x8, 0x641f1e0253ef86a
fmv.d.x f16, x8
li x8, 0x91f05b6136e0a9e8
fmv.d.x f17, x8
li x8, 0x32ec80bad535876f
fmv.d.x f18, x8
li x8, 0xa975e49bf0999e37
fmv.d.x f19, x8
li x8, 0xfeb53fda16b953f1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95713e68e4b90292
sd x10, 0(x9)
li x10, 0x6dd84845b9d140d2
sd x10, 8(x9)
li x10, 0x1ab59453709f1389
sd x10, 16(x9)
li x10, 0xdb8db936bd490129
sd x10, 24(x9)
li x10, 0x14546213e7ccef14
sd x10, 32(x9)
li x10, 0x5614cbbfeea0ddcd
sd x10, 40(x9)
li x10, 0x71d334a798a2d2ff
sd x10, 48(x9)
li x10, 0xffc130108be32693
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
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x14, 13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
fltq.s x17, f17, f20
csrrs x13, fflags, x0
fence.i
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fsgnjx.d f17, f15, f19
csrrs x18, fflags, x0
mulhu x18, x18, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x16, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x13, 9
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x13
fsgnjx.s f15, f16, f16
csrrs x18, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, dyn
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x14, x13
lui x19, 925696
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.subw x13, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
or x14, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x14, dscratch1, 9
li x18, 6901363451568611041
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x17, dscratch0, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x19, x18
fmv.w.x f19, x15
csrrs x14, fflags, x0
fence.i
fence.i
li x2, 2415919051
c.swsp x15, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f20, f20, f14
csrrs x14, fflags, x0
fcvt.l.s x18, f13, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x14, dscratch1, 3
srlw x17, x18, x19
fnmadd.d f17, f20, f16, f16, rne
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x16
fsub.s f18, f20, f18, rmm
csrrs x15, fflags, x0
c.lui x18, 0xffff8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919063
fsw f17, 2(x8)
csrrs x15, fflags, x0
fcvt.wu.s x19, f16, dyn
csrrs x16, fflags, x0
fmv.d.x f18, x15
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sllw x19, x16, x17
li x19, 1140864968
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x19, dcsr, x19
li x11, 2415919037
c.sd x15, 0(x11)
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x18, x14
csrrsi x20, frm, 5
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 2(x12)
c.and x14, x15
sra x17, x17, x14
remu x16, x16, x19
fleq.d x13, f20, f16
csrrs x14, fflags, x0
fsgnj.d f18, f15, f19
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x14, x19, x17
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x15, x20
c.ebreak
fltq.s x20, f19, f19
csrrs x19, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x16, x17
fence.i
fence.i
li x8, 2415919072
fsd f13, 1(x8)
csrrs x17, fflags, x0
fence.i
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 1(x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, 24
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, rne
csrrs x13, fflags, x0
fsgnj.s f13, f16, f20
csrrs x16, fflags, x0
li x9, 2415919040
sw x15, 11(x9)
csrrsi x20, fflags, 0
fence.i
fnmadd.s f20, f17, f20, f18, rtz
csrrs x20, fflags, x0
fcvt.wu.d x18, f15, rdn
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x18, rmm
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 8(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x18, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x18, x13, -152
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f16, f20, f18, rmm
csrrs x15, fflags, x0
c.and x15, x15
c.addi16sp sp, 16
c.addi x14, 9
fsqrt.s f16, f13, dyn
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
