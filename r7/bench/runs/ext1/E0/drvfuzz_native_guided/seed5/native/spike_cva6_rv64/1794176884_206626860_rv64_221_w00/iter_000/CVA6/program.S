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
li x13, 0x55c28600e66561d3
li x14, 0xb4a53d02d253dc9a
li x15, 0xc181edeb48a480f8
li x16, 0xdda04e2efba1bb69
li x17, 0x2a7e32afab7513a8
li x18, 0x1898a6f7e6b824a7
li x19, 0x9df99a100675016f
li x20, 0xbe0a843c4b0ce75a
li x8, 0xf3b6d8d4d31dd0d2
fmv.d.x f13, x8
li x8, 0xca94181066427e0
fmv.d.x f14, x8
li x8, 0xcea50610dce5d633
fmv.d.x f15, x8
li x8, 0xc12434970e7b0906
fmv.d.x f16, x8
li x8, 0xd0d95d8532e1ca91
fmv.d.x f17, x8
li x8, 0xbeab6bc14b2c4058
fmv.d.x f18, x8
li x8, 0x217a63933aecdefb
fmv.d.x f19, x8
li x8, 0xb4bfe385a14bdb8e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a71cd179197d0cf
sd x10, 0(x9)
li x10, 0x48c10ca64ac2989c
sd x10, 8(x9)
li x10, 0xb23e09b9da888cac
sd x10, 16(x9)
li x10, 0x3c93e236a82742fc
sd x10, 24(x9)
li x10, 0xfc2097681e2fc694
sd x10, 32(x9)
li x10, 0x512802c732f46d81
sd x10, 40(x9)
li x10, 0xa45996dceaa8e13f
sd x10, 48(x9)
li x10, 0xe810253156136df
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 4(x8)
csrrs x15, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x19, fflags, x0
c.nop
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
remu x19, x16, x17
divw x14, x15, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x18, fflags, x0
fence.i
fence.i
sltu x15, x18, x14
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f14, f20, f19, dyn
csrrs x15, fflags, x0
sll x20, x16, x19
fclass.d x13, f13
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 43
c.subw x15, x15
c.mv x19, x17
fence.i
div x14, x19, x15
li x11, 2415919062
lh x16, 4(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x18, x13, x20
fence.i
csrrsi x17, dscratch0, 8
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 8(x9)
csrrs x19, fflags, x0
fence.i
fsgnjn.s f13, f18, f20
csrrs x15, fflags, x0
mulhsu x19, x15, x15
fsgnjn.s f20, f13, f19
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x20, x14, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x17, x13, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x18, fflags, x0
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rmm
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
fleq.d x20, f13, f17
csrrs x15, fflags, x0
fence.i
fli.s f19, 0.625
csrrs x16, fflags, x0
csrrsi x19, fcsr, 8
fmin.d f14, f14, f17
csrrs x13, fflags, x0
li x9, 2415919052
c.lw x15, 4(x9)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xori x13, x14, -1943
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x16, x13, 58
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x19, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919051
lhu x16, 3(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 3
fsgnjn.s f13, f15, f20
csrrs x15, fflags, x0
fmv.x.d x13, f14
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f16, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.w.s x16, f15, dyn
csrrs x18, fflags, x0
fcvt.s.lu f18, x14, rdn
csrrs x15, fflags, x0
fsqrt.d f18, f16, rne
csrrs x20, fflags, x0
fle.s x15, f16, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919055
lbu x15, 8(x9)
flt.d x15, f14, f14
csrrs x20, fflags, x0
rem x13, x13, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 3(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, 2
fsgnjn.s f19, f20, f14
csrrs x20, fflags, x0
li x16, 457582371505742154
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x20, cycle, x16
or x20, x18, x17
remuw x18, x15, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, dyn
csrrs x15, fflags, x0
fsgnjx.d f14, f14, f17
csrrs x17, fflags, x0
c.or x15, x14
c.andi x15, 16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 845
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 8(x11)
fle.d x20, f20, f18
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x13
c.li x19, 9
fminm.s f13, f18, f16
csrrs x20, fflags, x0
fcvt.d.lu f19, x15, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x18
fence.i
slti x14, x20, 312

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
