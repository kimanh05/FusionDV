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
li x13, 0x88b7fd5c225f5003
li x14, 0x14849b4964fba5d
li x15, 0x5a2fa9f63adeb28
li x16, 0x10332fd64aeb1af2
li x17, 0x4d7e2f686c9c513f
li x18, 0x8cb46f48b504d4dc
li x19, 0x95bee9a93720b904
li x20, 0xde53d0511099f9af
li x8, 0x8c42805e666fb78
fmv.d.x f13, x8
li x8, 0xb78d498f34776a43
fmv.d.x f14, x8
li x8, 0x505b794231b78f37
fmv.d.x f15, x8
li x8, 0xdba74f0c10bbc8eb
fmv.d.x f16, x8
li x8, 0xe8c4225171c0b880
fmv.d.x f17, x8
li x8, 0xbd86f93549045bba
fmv.d.x f18, x8
li x8, 0xb154b476c8a91dee
fmv.d.x f19, x8
li x8, 0x3b6ad8f1fa8a9afb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x312fcff4125a8a14
sd x10, 0(x9)
li x10, 0x393ab901c97fe68
sd x10, 8(x9)
li x10, 0xbb1a5a7a96ddc787
sd x10, 16(x9)
li x10, 0xb711c7eac1d71e8a
sd x10, 24(x9)
li x10, 0x8b165bf2522b5705
sd x10, 32(x9)
li x10, 0x161090518fb0d6ca
sd x10, 40(x9)
li x10, 0x56361b6b2b5fbf03
sd x10, 48(x9)
li x10, 0x459297face904416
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
fli.d f17, 16.0
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
slt x14, x18, x14
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x16, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fcvt.d.s f17, f16
csrrs x13, fflags, x0
fmv.d.x f16, x14
csrrs x18, fflags, x0
remuw x14, x15, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.d x14, f14, rne
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
fence.i
fnmadd.d f19, f17, f20, f20, rne
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -8
mulw x19, x13, x20
fmax.s f17, f17, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f19, f19, f17, f20, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f19, f15, f19
csrrs x18, fflags, x0
slliw x19, x15, 27
fmsub.d f15, f18, f13, f14, rup
csrrs x15, fflags, x0
fcvt.d.lu f16, x18, rtz
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -25
c.add x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2184792424 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2478017951 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f15, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.s f18, f13
csrrs x19, fflags, x0
divu x20, x19, x19
mulhsu x15, x14, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 6
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x14
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
fence.i
mulw x19, x16, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
fdiv.d f19, f16, f14, rdn
csrrs x20, fflags, x0
li x10, 2415919059
c.lw x15, 0(x10)
fmv.x.d x15, f14
csrrs x14, fflags, x0
fsub.s f14, f16, f17, rdn
csrrs x14, fflags, x0
fence.i
li x11, 2415919069
lw x13, 14(x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x19, x18
fminm.d f19, f16, f17
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, dyn
csrrs x19, fflags, x0
slti x13, x15, -1443
li x2, 2415919066
c.lwsp x14, 16(sp)
fence.i
remw x19, x13, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -8
fdiv.s f16, f13, f13, dyn
csrrs x15, fflags, x0
fence.i
fdiv.s f17, f19, f13, rne
csrrs x15, fflags, x0
lui x16, 610304
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x19, x19, x16
fltq.s x15, f18, f17
csrrs x19, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x17, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x18
fmin.s f17, f14, f19
csrrs x16, fflags, x0
mulw x14, x17, x20
fadd.s f15, f15, f18, dyn
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f13, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
ori x20, x19, 1227
fsqrt.s f14, f17, dyn
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 5
mulhsu x14, x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x16, 6
fmsub.s f19, f19, f15, f19, dyn
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f16, f14, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
srl x17, x14, x13
c.lui x18, 0xfffed
and x13, x14, x18
li x2, 2415919045
c.sdsp x17, 0(sp)
fmv.x.d x20, f15
csrrs x13, fflags, x0
li x9, 2415919066
sb x15, 6(x9)
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x14, x13
c.addi16sp sp, 16
fsgnjx.s f18, f19, f13
csrrs x18, fflags, x0
li x14, 7152541539324548144
csrrw x19, dpc, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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
