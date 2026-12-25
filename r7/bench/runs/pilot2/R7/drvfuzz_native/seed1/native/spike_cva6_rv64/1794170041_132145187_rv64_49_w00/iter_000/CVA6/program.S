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
li x13, 0x6be2590e4d544399
li x14, 0xc1c6e97170d00c24
li x15, 0xd62034f6ccee4485
li x16, 0x70691241b000e958
li x17, 0x28930e9a510128ff
li x18, 0x188ce84b49da1068
li x19, 0xa6e38b193e0f7b81
li x20, 0x3710fa4fdb1e8676
li x8, 0x6d5cac88d76610ab
fmv.d.x f13, x8
li x8, 0xe93745f9329f6c59
fmv.d.x f14, x8
li x8, 0xd0b773bb5a35a2ae
fmv.d.x f15, x8
li x8, 0x3668da5c133a0cb2
fmv.d.x f16, x8
li x8, 0x2cfa962fa7e80bbe
fmv.d.x f17, x8
li x8, 0x422128f75692dd52
fmv.d.x f18, x8
li x8, 0xd7bbbb8905587040
fmv.d.x f19, x8
li x8, 0x23fb024900a3c016
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x224ba99fd4338b26
sd x10, 0(x9)
li x10, 0xf12f8c6d6692aca1
sd x10, 8(x9)
li x10, 0x4241eccf218c10d1
sd x10, 16(x9)
li x10, 0x3ac473c2ab890dea
sd x10, 24(x9)
li x10, 0x81c172971230c00b
sd x10, 32(x9)
li x10, 0xda1ff04a390d2301
sd x10, 40(x9)
li x10, 0xc2510a0f248d15e7
sd x10, 48(x9)
li x10, 0xfa002a913cd48a12
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x17
c.or x13, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x16
li x2, 2415919061
c.swsp x19, 0(sp)
li x2, 2415919053
c.swsp x13, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3486883707 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4080221170 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x13, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.l f14, x15, dyn
csrrs x18, fflags, x0
fcvt.d.s f15, f17
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x17, x18
sraiw x15, x16, 24
fence.i
mulw x17, x17, x19
li x12, 2415919061
lhu x19, 12(x12)
fence.i
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 2(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x16, 1266
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add x15, x20, x18
sra x15, x14, x20
c.or x14, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x14
addw x18, x19, x18
li x2, 2415919050
c.ldsp x20, 0(sp)
li x9, 2415919066
fsw f13, 13(x9)
csrrs x19, fflags, x0
fence.i
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f14, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.add x20, x16
fence.i
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 9(x12)
csrrs x17, fflags, x0
sra x14, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f20, f14, f16, f13, rup
csrrs x17, fflags, x0
li x10, 2415919066
c.ld x15, 16(x10)
fmadd.d f19, f20, f20, f20, rtz
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slli x15, x15, 60
c.and x14, x14
ori x18, x13, -238
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x14, x13
fcvt.w.s x18, f19, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2776632347014299788 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9009566114528226261 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1005751830724571300
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x15, mtval, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x16, f20, f17
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 8(x8)
csrrs x17, fflags, x0
fmax.d f17, f13, f19
csrrs x17, fflags, x0
fnmadd.d f19, f14, f13, f14, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 1(x9)
fence.i
fcvt.d.s f16, f14
csrrs x20, fflags, x0
feq.s x19, f13, f19
csrrs x19, fflags, x0
div x19, x15, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 5(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrci x20, dscratch0, 15
c.ebreak
fleq.d x19, f20, f19
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x19
c.xor x14, x13
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 12(x8)
fnmsub.s f15, f17, f18, f15, rne
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addi x13, x13, -1521
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x20, x17
fence.i
fcvt.s.wu f20, x14, rup
csrrs x14, fflags, x0
fcvt.s.d f19, f16, rne
csrrs x17, fflags, x0
c.ebreak
fltq.d x15, f13, f20
csrrs x14, fflags, x0
fround.s f16, f14, dyn
csrrs x15, fflags, x0
li x12, 2415919067
c.lw x14, 0(x12)
fmax.d f15, f20, f20
csrrs x15, fflags, x0
li x12, 2415919055
lb x13, 7(x12)
fence.i
addi x20, x19, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, dyn
csrrs x17, fflags, x0
sub x18, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x14, x13
mulhu x14, x18, x18
fcvtmod.w.d x17, f15, rtz
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x17, fflags, x0
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f18, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x14, x18
divuw x18, x15, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x16, f17, f20
csrrs x13, fflags, x0
addw x16, x20, x18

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
