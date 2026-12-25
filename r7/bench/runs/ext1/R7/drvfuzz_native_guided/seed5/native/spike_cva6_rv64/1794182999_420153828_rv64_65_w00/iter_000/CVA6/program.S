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
li x13, 0xd15a002638d6d954
li x14, 0x6dd6e4072247ac41
li x15, 0x7395a7be28885246
li x16, 0x6f10e1d0ae2b12f
li x17, 0x5246336ccd384ec8
li x18, 0x46e3f38f12ff2516
li x19, 0x22b62a90fcb392ac
li x20, 0xb6eaad68ff160762
li x8, 0xfabde771367d6ec9
fmv.d.x f13, x8
li x8, 0xe36661d85ee2c6b2
fmv.d.x f14, x8
li x8, 0x379ed15c92036e0f
fmv.d.x f15, x8
li x8, 0x19008654b338f109
fmv.d.x f16, x8
li x8, 0xccb9b9ab5e33984a
fmv.d.x f17, x8
li x8, 0x762501872d7ae3da
fmv.d.x f18, x8
li x8, 0x2451410710048b05
fmv.d.x f19, x8
li x8, 0xa324dcfc5d77873e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe9477b2d34c41b60
sd x10, 0(x9)
li x10, 0xf37259a6dca92850
sd x10, 8(x9)
li x10, 0xf5ceec7a6c96345c
sd x10, 16(x9)
li x10, 0x7428f511dc3139ea
sd x10, 24(x9)
li x10, 0xae676d9fac67efc0
sd x10, 32(x9)
li x10, 0x3006b8dd09cc6f3b
sd x10, 40(x9)
li x10, 0x2360ec4769b6100f
sd x10, 48(x9)
li x10, 0x8793ad96c6c78506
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
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x14
li x8, 2415919064
lh x20, 3(x8)
fence.tso
c.srli x13, 52
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 4
fminm.d f16, f15, f19
csrrs x17, fflags, x0
fence.i
csrrwi x13, mtval, 25
fence.i
divu x20, x17, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x18, 1359
addiw x17, x20, -538
froundnx.d f18, f17, dyn
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
li x10, 2415919052
ld x18, 2(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919066
c.ld x15, 8(x9)
fltq.d x15, f14, f20
csrrs x20, fflags, x0
fmadd.s f15, f17, f17, f19, dyn
csrrs x18, fflags, x0
fadd.d f15, f17, f19, rmm
csrrs x16, fflags, x0
c.nop
ori x18, x14, 239
fence.i
fmv.x.d x13, f19
csrrs x17, fflags, x0
fcvt.wu.s x17, f20, rup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2814622985106350665 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3323824616794226673 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x15
fmax.s f18, f16, f16
csrrs x18, fflags, x0
fleq.s x16, f17, f20
csrrs x19, fflags, x0
li x19, -9223372036854775785
csrrc x15, mcause, x19
fadd.s f19, f17, f14, rdn
csrrs x16, fflags, x0
fence.i
c.andi x14, 0
c.li x14, 6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x14, fcsr, 26
fence.i
mulw x18, x17, x17
fcvt.l.d x19, f15, rdn
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x17, x16
fmsub.d f13, f17, f13, f18, dyn
csrrs x18, fflags, x0
fcvt.d.l f18, x18, dyn
csrrs x20, fflags, x0
feq.d x16, f20, f17
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x13, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 11(x9)
c.addi16sp sp, 16
fence.i
divuw x18, x14, x15
c.addi16sp sp, 16
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x13
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
remw x15, x19, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rup
csrrs x18, fflags, x0
li x9, 2415919037
lb x18, 11(x9)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.d.wu f20, x14
csrrs x18, fflags, x0
sllw x16, x19, x20
fcvt.lu.s x13, f17, dyn
csrrs x20, fflags, x0
mulhsu x14, x20, x16
c.lui x19, 0xfffef
fence.i
fmul.s f18, f13, f13, rmm
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
sltiu x17, x14, 815
fmaxm.s f18, f20, f17
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f16, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
slti x15, x13, 1714
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 14(x11)
li x11, 2415919055
c.lw x13, 12(x11)
fmsub.s f15, f13, f13, f13, rmm
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x15, fflags, x0
li x9, 2415919059
flw f15, 16(x9)
csrrs x17, fflags, x0
fence.i
rem x17, x18, x20
fltq.d x20, f20, f14
csrrs x16, fflags, x0
fsub.d f17, f16, f20, rup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, rne
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x14
fmv.x.d x20, f14
csrrs x20, fflags, x0
fence.tso
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsub.s f17, f18, f16, rup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup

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
