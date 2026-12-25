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
li x13, 0xd49603c6bfbd826
li x14, 0xef407d0e679e5c23
li x15, 0x58bb58de95027ce9
li x16, 0xaa97c17fb8800c0
li x17, 0x97f32596bed725b2
li x18, 0x70f47222ff7f2ea
li x19, 0xc76737645f8c6d59
li x20, 0x37c6872490ff98c4
li x8, 0x7566dc36b57582aa
fmv.d.x f13, x8
li x8, 0xfb439855e5751805
fmv.d.x f14, x8
li x8, 0x675d56dffb6bdb68
fmv.d.x f15, x8
li x8, 0x50d941155ddf593b
fmv.d.x f16, x8
li x8, 0x7a5fc1d7f2f15fc7
fmv.d.x f17, x8
li x8, 0x15ecac5c9a722bd
fmv.d.x f18, x8
li x8, 0x2c5dda2ddd0a0c50
fmv.d.x f19, x8
li x8, 0xb33128742f22b1e1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf20ee1ce3ecb1c58
sd x10, 0(x9)
li x10, 0xbafba92606a8818b
sd x10, 8(x9)
li x10, 0x339a9e8b735ecdd4
sd x10, 16(x9)
li x10, 0x8b6522c9ad6db07b
sd x10, 24(x9)
li x10, 0x974eb90bc850e06
sd x10, 32(x9)
li x10, 0xb0401f910a46ef7f
sd x10, 40(x9)
li x10, 0x12705d06f725d5a6
sd x10, 48(x9)
li x10, 0xba4da8d450893685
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
c.xor x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f15, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x18, 1274
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 9(x10)
mulh x19, x16, x14
fltq.s x19, f18, f13
csrrs x13, fflags, x0
li x17, 0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x15, frm, x17
fence.i
divuw x20, x13, x19
fcvt.d.lu f16, x18, dyn
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 481786526215219400 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3414568473237042231 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.d x19, f16
csrrs x18, fflags, x0
li x8, 2415919039
fld f13, 15(x8)
csrrs x14, fflags, x0
fminm.s f20, f16, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x17, 1
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 11(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x20, x13
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 9(x10)
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f20, f16, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x14
froundnx.s f14, f14, rne
csrrs x18, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x13
divw x17, x14, x20
fmaxm.s f14, f14, f17
csrrs x13, fflags, x0
fcvt.d.s f13, f15
csrrs x17, fflags, x0
fence.i
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 14(x12)
li x9, 2415919050
c.sw x13, 12(x9)
srli x17, x19, 33
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x18, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
and x19, x18, x19
fli.s f14, 0.25
csrrs x15, fflags, x0
fmax.d f14, f17, f18
csrrs x16, fflags, x0
fdiv.s f18, f19, f20, rdn
csrrs x15, fflags, x0
sltiu x18, x19, -1384
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rdn
csrrs x16, fflags, x0
c.ebreak
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 14(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 818694425 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3768579936 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.l f14, x16, rmm
csrrs x19, fflags, x0
fence.i
fmaxm.s f13, f20, f16
csrrs x14, fflags, x0
fcvt.s.d f19, f16, rtz
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x17, x13, 1305
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 13(x9)
fcvt.s.lu f18, x14, dyn
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, -44
fadd.s f18, f14, f16, rne
csrrs x18, fflags, x0
fmax.d f14, f19, f13
csrrs x13, fflags, x0
fsqrt.d f14, f15, rtz
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 0(sp)
fround.d f16, f13, rtz
csrrs x15, fflags, x0
feq.d x14, f17, f14
csrrs x15, fflags, x0
fnmadd.d f18, f17, f17, f13, dyn
csrrs x17, fflags, x0
c.sub x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2552530754778573376 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2325775493589491338 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
add x18, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x13, -1527
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x18, x18
li x10, 2415919054
fsw f14, 10(x10)
csrrs x13, fflags, x0
mulhu x19, x15, x15
fmsub.s f20, f16, f16, f20, dyn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 31
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x17, 5
csrrsi x18, cycle, 15
fence.i
c.addi x20, -21
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
srliw x18, x17, 4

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
