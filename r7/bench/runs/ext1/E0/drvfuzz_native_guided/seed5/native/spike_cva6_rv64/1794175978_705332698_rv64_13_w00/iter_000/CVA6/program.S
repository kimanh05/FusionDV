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
li x13, 0x77c2193f8e2e1a0c
li x14, 0x3c17e70e937dd985
li x15, 0xe0c693319eeb81ff
li x16, 0x780d22d8d8525173
li x17, 0xd69663cdcc130e45
li x18, 0xf1545f28927e455e
li x19, 0x416fbd1e49d05106
li x20, 0x38bba0de0e00dadb
li x8, 0x2a8ac0b75528d7e3
fmv.d.x f13, x8
li x8, 0x7a4622ea1a3b426f
fmv.d.x f14, x8
li x8, 0x23312a5600dd771e
fmv.d.x f15, x8
li x8, 0xe73e58ef7c4a8a5e
fmv.d.x f16, x8
li x8, 0x70472c3a902734f0
fmv.d.x f17, x8
li x8, 0xc314de5e5db9707a
fmv.d.x f18, x8
li x8, 0x7256a6db7492c003
fmv.d.x f19, x8
li x8, 0x1f6ed6b05845b3a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd46809c59211c4ee
sd x10, 0(x9)
li x10, 0xbe1ac66354f0c8bf
sd x10, 8(x9)
li x10, 0x3cdf80cb32f6e181
sd x10, 16(x9)
li x10, 0x581e7f996932839
sd x10, 24(x9)
li x10, 0x8dee8aaf2acee498
sd x10, 32(x9)
li x10, 0xbac1c1c64d4ffc5d
sd x10, 40(x9)
li x10, 0x39e1fa1a5894e453
sd x10, 48(x9)
li x10, 0xcec26662b2172457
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
add x13, x16, x19
fleq.s x18, f18, f17
csrrs x14, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x14, x13
divuw x16, x18, x14
fltq.s x13, f14, f19
csrrs x18, fflags, x0
li x2, 2415919057
c.swsp x16, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f19, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x17, f14, f17
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fadd.d f18, f17, f19, rup
csrrs x17, fflags, x0
mulhu x20, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
addi x13, x19, -538
fminm.s f19, f16, f13
csrrs x20, fflags, x0
fsqrt.d f17, f16, dyn
csrrs x18, fflags, x0
fmaxm.d f16, f16, f19
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fcvt.d.w f16, x18
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srl x18, x15, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x20, 1290
fmax.s f19, f13, f17
csrrs x20, fflags, x0
li x9, 2415919050
lb x13, 1(x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x16, x16
fltq.d x17, f13, f19
csrrs x20, fflags, x0
fence.i
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 9(x9)
fmax.s f15, f18, f18
csrrs x15, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 13(x10)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 6(x9)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x15
fence.i
mul x19, x18, x16
fmax.s f20, f17, f14
csrrs x19, fflags, x0
c.li x15, -17
fmax.s f13, f15, f15
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x13
li x8, 2415919057
flw f16, 4(x8)
csrrs x14, fflags, x0
c.srli x15, 17
fence.i
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x8)
fsgnjn.d f17, f17, f20
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
fence.i
fltq.d x20, f18, f20
csrrs x20, fflags, x0
fmax.s f20, f19, f15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919044
c.lw x13, 0(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x20, x16, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, rtz
csrrs x19, fflags, x0
andi x13, x14, 1196
feq.s x20, f13, f13
csrrs x19, fflags, x0
fmadd.s f17, f20, f20, f20, dyn
csrrs x17, fflags, x0
fminm.d f15, f14, f14
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x15, x14, -1584
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3223492003 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f14, f19, f17
csrrs x18, fflags, x0
mulh x20, x19, x17
c.li x13, 13
fence.i
csrrwi x20, cycle, 25
remu x18, x19, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x15, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x18, 36
c.mv x14, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9203534888219175789 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8535346008597770100 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x14, x14, x20
sraiw x14, x19, 1
li x12, 2415919068
c.lw x14, 8(x12)
rem x13, x16, x17
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x13, x15
c.mv x20, x18
slliw x17, x14, 2
mulhu x15, x16, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.s f13, f15, rne
csrrs x19, fflags, x0
c.addw x14, x13
li x8, 2415919043
sb x13, 15(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.s f13, f13, f16, f16, rdn
csrrs x15, fflags, x0
fmv.d.x f17, x18
csrrs x19, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x18, -404
fence.i
fcvt.l.d x17, f16, rup
csrrs x20, fflags, x0
fli.d f17, nan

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
