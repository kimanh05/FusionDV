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
li x13, 0x751ceb10af182e36
li x14, 0x483b1d10c83d42bd
li x15, 0x28802b30d7599f56
li x16, 0x9d3efee5cb53dfb1
li x17, 0xf1df3e605576a1f0
li x18, 0x42c7b0a8f5fa346f
li x19, 0x8bd8d8c2776789e3
li x20, 0xe5b83d8b23ec2617
li x8, 0x97c772ab38169c08
fmv.d.x f13, x8
li x8, 0xf7042edda8b9058c
fmv.d.x f14, x8
li x8, 0x9224ee2afd3b14c6
fmv.d.x f15, x8
li x8, 0x20f2cd7be5754b79
fmv.d.x f16, x8
li x8, 0xdcf636e095abbb3
fmv.d.x f17, x8
li x8, 0x74dd1a256ebccc64
fmv.d.x f18, x8
li x8, 0x6d614498b4b2695a
fmv.d.x f19, x8
li x8, 0x8db1891779131ca2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xde4eab919f1f1181
sd x10, 0(x9)
li x10, 0x5804dacc8003cd92
sd x10, 8(x9)
li x10, 0xe9f5ebc2f78c59f0
sd x10, 16(x9)
li x10, 0xdb57a7bc2c4aeb7d
sd x10, 24(x9)
li x10, 0x783306458dddc865
sd x10, 32(x9)
li x10, 0x5f102389f33433af
sd x10, 40(x9)
li x10, 0x1b552a833e494a08
sd x10, 48(x9)
li x10, 0xe731ccbf29ce4b73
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
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
addiw x15, x15, 103
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1185386843 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1759863944 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x17, dcsr, 24
csrrwi x17, fflags, 28
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, 23
divw x19, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x18
fsgnj.d f20, f19, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, -8042591642588944775
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval2, x15
c.srli x15, 38
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x18, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x12)
fcvt.d.wu f20, x18
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x13, fflags, x0
fcvt.d.wu f15, x17
csrrs x16, fflags, x0
fcvt.w.d x15, f13, dyn
csrrs x18, fflags, x0
div x19, x20, x14
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x12)
fence.i
remu x20, x18, x14
andi x14, x13, -1595
fsgnj.d f20, f19, f13
csrrs x14, fflags, x0
fle.d x15, f19, f15
csrrs x17, fflags, x0
fnmadd.s f14, f19, f13, f19, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f16, f16, f13
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x14, x14, x16
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, 29
fcvt.d.lu f19, x13, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x19, x15
li x12, 2415919039
flw f14, 0(x12)
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x15, -11
fltq.s x19, f18, f18
csrrs x19, fflags, x0
srli x13, x18, 44
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x15, x19, 34
fcvt.d.lu f18, x15, rup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x19
fmadd.s f16, f19, f19, f20, rtz
csrrs x15, fflags, x0
li x9, 2415919068
c.lw x14, 0(x9)
fence.i
fcvt.w.s x20, f14, rdn
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x14, x15
fli.d f18, 0.625
csrrs x20, fflags, x0
rem x15, x16, x17
slli x19, x14, 45
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x15
divuw x19, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f16, f17, dyn
csrrs x18, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
srlw x13, x18, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
xor x19, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sllw x19, x14, x14
fcvt.w.s x17, f17, rmm
csrrs x17, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x10)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 14(x9)
c.sub x13, x15
froundnx.s f19, f18, rup
csrrs x17, fflags, x0
mulh x15, x20, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fltq.s x14, f16, f18
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
c.addi16sp sp, 16
remw x17, x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6256790120941860311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9069877311618433299 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f15, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.addw x15, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x14
c.and x15, x13
fsgnjx.s f18, f16, f14
csrrs x15, fflags, x0
fcvt.w.s x16, f17, rup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x16, fflags, x0
fleq.s x16, f20, f20
csrrs x20, fflags, x0
sub x16, x18, x13
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x20, x15
fli.s f20, 32768.0
csrrs x20, fflags, x0
sraiw x16, x20, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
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
