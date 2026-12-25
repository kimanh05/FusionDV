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
li x13, 0x6d3ce58401fdba64
li x14, 0x5d01fe9b8f92dff6
li x15, 0x4ba95506f0cb1e23
li x16, 0xf4043e40b52e9b98
li x17, 0xe60c90807d5cede0
li x18, 0x4ed934e3bdf322e7
li x19, 0xbb12f6db93d060c3
li x20, 0x30ede11e4af27ecd
li x8, 0x9fb2de193c530e5c
fmv.d.x f13, x8
li x8, 0xa2692aed614cf464
fmv.d.x f14, x8
li x8, 0x5641800144092e56
fmv.d.x f15, x8
li x8, 0x4a4d1fe78f5aa333
fmv.d.x f16, x8
li x8, 0x4738c20bc76b3a2e
fmv.d.x f17, x8
li x8, 0x5af0811c4b8fee58
fmv.d.x f18, x8
li x8, 0x65492b63cb1eed2c
fmv.d.x f19, x8
li x8, 0x98a4f667840c3523
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xebd58ed39e637c21
sd x10, 0(x9)
li x10, 0x827cc1550b12b09c
sd x10, 8(x9)
li x10, 0x6b1d07589960b408
sd x10, 16(x9)
li x10, 0xe0ecb58edfeb4fcf
sd x10, 24(x9)
li x10, 0x4fdc3506877a0d15
sd x10, 32(x9)
li x10, 0x7e680c5da12df03b
sd x10, 40(x9)
li x10, 0x287634eb4a148b29
sd x10, 48(x9)
li x10, 0xd068429ee9639908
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
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x20, 62
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 12(x9)
fadd.s f15, f20, f16, rmm
csrrs x19, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 11(x11)
froundnx.s f19, f20, rdn
csrrs x16, fflags, x0
fminm.s f13, f20, f18
csrrs x15, fflags, x0
froundnx.s f16, f17, dyn
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x14, x15
fence.i
c.ebreak
li x12, 2415919056
fsw f18, 15(x12)
csrrs x16, fflags, x0
li x8, 2415919050
sw x13, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f16, f17, f19, rtz
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x14, x13, x16
fsqrt.d f18, f16, rdn
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x20, x13
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x16, x17
fdiv.d f16, f13, f13, dyn
csrrs x16, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
feq.d x15, f13, f18
csrrs x20, fflags, x0
fltq.s x14, f20, f19
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x14
li x10, 2415919065
lwu x16, 4(x10)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x15
fmul.d f20, f19, f13, rup
csrrs x16, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x20, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x20, x16
or x13, x17, x13
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x8)
fence.i
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919034
lhu x15, 15(x8)
addi x13, x17, 162
li x10, 2415919072
fsd f19, 16(x10)
csrrs x15, fflags, x0
fence.i
csrrci x15, fflags, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
divw x18, x15, x15
csrrsi x16, fflags, 17
fleq.s x13, f19, f17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x17, mtval, 25
c.xor x14, x13
remu x16, x19, x14
csrrwi x18, mtval, 29
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addiw x14, -15
add x16, x13, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
c.ebreak
divw x19, x14, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rtz
csrrs x13, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x14, 586
fmadd.d f13, f14, f20, f13, dyn
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x14, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x16
fmul.s f18, f18, f20, rne
csrrs x19, fflags, x0
fence.i
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 2(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 28
fence.i
divuw x20, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.s x15, f14, dyn
csrrs x18, fflags, x0
fmaxm.d f17, f19, f14
csrrs x18, fflags, x0
fmaxm.s f13, f14, f14
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x19, 47
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fleq.s x19, f14, f17
csrrs x14, fflags, x0
sltu x20, x18, x14
fsgnjx.d f16, f14, f15
csrrs x15, fflags, x0
fminm.s f13, f18, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919045
c.lwsp x15, 4(sp)
fence.i
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x17
fnmadd.d f18, f16, f17, f19, rdn
csrrs x19, fflags, x0
fence.i
fsqrt.d f20, f16, rmm
csrrs x15, fflags, x0
slli x13, x18, 51
fcvt.l.s x13, f20, rdn
csrrs x15, fflags, x0
feq.s x17, f15, f17
csrrs x18, fflags, x0
flt.s x18, f17, f20
csrrs x19, fflags, x0
li x8, 2415919042
fsd f13, 9(x8)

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
