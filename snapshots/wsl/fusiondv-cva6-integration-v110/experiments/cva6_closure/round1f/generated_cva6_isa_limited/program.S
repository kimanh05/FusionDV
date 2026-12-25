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
li x13, 0x798603e043dd4c4f
li x14, 0x5cfc6632eca10282
li x15, 0xf73a7f32e6304bd1
li x16, 0x60478dc4c28ea51e
li x17, 0x9516d2f0e2a9d669
li x18, 0x5c835526873ab1b
li x19, 0x489089304e9e4563
li x20, 0x570630eee1265376
li x8, 0xc41edf6b7757a5f4
fmv.d.x f13, x8
li x8, 0x327c67af20cbbfe0
fmv.d.x f14, x8
li x8, 0x8aa4560571498c5c
fmv.d.x f15, x8
li x8, 0xe5f471d21af87f02
fmv.d.x f16, x8
li x8, 0x362677ac7ea5adb2
fmv.d.x f17, x8
li x8, 0x9fbb1888240eeec4
fmv.d.x f18, x8
li x8, 0x25353914479c93df
fmv.d.x f19, x8
li x8, 0xd93b22fa910c124c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd1ac648fb11bb3a7
sd x10, 0(x9)
li x10, 0xd2d8f4ff77b0c92a
sd x10, 8(x9)
li x10, 0x9ba25724f2b8241f
sd x10, 16(x9)
li x10, 0xf66beb5a027cc1f1
sd x10, 24(x9)
li x10, 0x7b429d28feafdbc8
sd x10, 32(x9)
li x10, 0xcfcd98943ef66c94
sd x10, 40(x9)
li x10, 0x3174c6fddb92a3ee
sd x10, 48(x9)
li x10, 0xb62894283a108357
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f14, f19, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x9)
csrrwi x16, fcsr, 24
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x19, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x14, x20, 60
fence.i
fcvt.s.w f14, x17, dyn
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f19, f20, f14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x15, f15, f15
csrrs x17, fflags, x0
mulhsu x18, x18, x19
fmv.w.x f18, x20
csrrs x19, fflags, x0
fsgnjn.s f15, f19, f14
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rdn
csrrs x17, fflags, x0
sltiu x20, x19, -936
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x16, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
addi x16, x14, -1604
rem x13, x15, x17
xori x15, x17, 661
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x18, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x20, -27
fcvt.s.l f20, x20, dyn
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, rtz
csrrs x16, fflags, x0
remu x16, x14, x14
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x17, x13
fmsub.s f18, f20, f14, f14, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
addiw x16, x14, -287
fsgnjn.d f17, f15, f17
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
fence.i
csrrci x13, mtval, 12
fence.i
fle.s x20, f14, f19
csrrs x18, fflags, x0
fence.i
mulhsu x15, x18, x16
li x11, 2415919051
c.sd x14, 0(x11)
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 11(x11)
froundnx.s f14, f13, dyn
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f19, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x15, f15, f19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f13, f18, f20
csrrs x19, fflags, x0
fmaxm.d f18, f13, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 10(x8)
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
add x20, x17, x18
slli x15, x17, 59
froundnx.d f16, f13, rmm
csrrs x19, fflags, x0
fence.i
c.lui x17, 0xfffe8
fadd.d f14, f18, f20, rne
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x17, fflags, x0
c.srai x14, 22
fmin.s f16, f18, f18
csrrs x16, fflags, x0
fmv.x.d x19, f15
csrrs x13, fflags, x0
fmul.d f18, f13, f13, rdn
csrrs x16, fflags, x0
fadd.s f17, f16, f17, rdn
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraw x17, x20, x13
li x2, 2415919047
c.ldsp x15, 0(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x20, x14
mulhu x20, x16, x13
csrrci x14, mcause, 20
li x14, 5004814053467077663
csrrs x18, time, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.d x16, f16
csrrs x16, fflags, x0
fence.i
froundnx.d f20, f20, dyn
csrrs x13, fflags, x0
csrrwi x14, dscratch1, 12
fcvt.d.s f13, f15
csrrs x20, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 5(x11)
csrrs x13, fflags, x0
mulhsu x15, x20, x18
mulw x14, x16, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 2
feq.d x13, f15, f19
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x13, 1748
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x19, x17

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
