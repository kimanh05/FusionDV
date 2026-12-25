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
li x13, 0x1126b328c7882957
li x14, 0xb5e0bb24f1110ca
li x15, 0x83661c2737b4b982
li x16, 0x12e4427dce01daf8
li x17, 0x60840ce16d78c109
li x18, 0xd56f97b01f2822c1
li x19, 0xb1d56747ab7f8629
li x20, 0xda27102425c4e174
li x8, 0x218f8a99b3aca7b3
fmv.d.x f13, x8
li x8, 0x6b736b85276021cd
fmv.d.x f14, x8
li x8, 0x3b527291b9183407
fmv.d.x f15, x8
li x8, 0xe036786ad91637f1
fmv.d.x f16, x8
li x8, 0x2066db29a107d47a
fmv.d.x f17, x8
li x8, 0xae5086675d3392b0
fmv.d.x f18, x8
li x8, 0x5a484adbdd876330
fmv.d.x f19, x8
li x8, 0x9343f7e40b30ebdd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xad043bee862eb673
sd x10, 0(x9)
li x10, 0x9cd341ced5dee4ab
sd x10, 8(x9)
li x10, 0x2983ff66f0a4a95a
sd x10, 16(x9)
li x10, 0xe0345c3bcc422c23
sd x10, 24(x9)
li x10, 0x42e1def915350855
sd x10, 32(x9)
li x10, 0x6694e4ce90d4976b
sd x10, 40(x9)
li x10, 0xa8773e56bf588993
sd x10, 48(x9)
li x10, 0x226b418ba1d2530a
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
li x2, 2415919041
c.swsp x15, 0(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x17, 50
fsgnjx.s f14, f20, f20
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rne
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
fence.i
divw x13, x15, x17
c.srai x14, 18
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x13, x14
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x16, x13, x18
fence.i
fmax.d f18, f18, f15
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
c.addiw x15, -14
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x11)
fmul.d f17, f13, f20, rtz
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.add x17, x15
fround.d f19, f13, rup
csrrs x16, fflags, x0
c.and x14, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, dyn
csrrs x17, fflags, x0
fclass.s x14, f14
csrrs x14, fflags, x0
fcvt.s.w f18, x18, dyn
csrrs x16, fflags, x0
c.nop
fence.i
li x12, 2415919056
sb x18, 14(x12)
csrrci x13, dcsr, 12
csrrci x17, instret, 10
remu x16, x19, x17
c.srli x13, 30
fltq.s x20, f13, f16
csrrs x17, fflags, x0
li x11, 2415919061
flw f19, 5(x11)
csrrs x17, fflags, x0
fcvt.d.wu f14, x16
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sraiw x16, x15, 4
csrrci x19, dcsr, 17
li x9, 2415919043
flw f20, 8(x9)
csrrs x15, fflags, x0
fence.i
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 13(x12)
fsgnjn.d f13, f16, f17
csrrs x15, fflags, x0
fmul.s f13, f18, f18, dyn
csrrs x17, fflags, x0
fltq.d x20, f18, f15
csrrs x18, fflags, x0
mulhsu x18, x14, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fsub.d f20, f14, f18, dyn
csrrs x15, fflags, x0
fmin.d f14, f20, f13
csrrs x14, fflags, x0
divw x17, x20, x18
fcvt.d.s f19, f18
csrrs x18, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 16(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x13
fence.i
fence.i
or x14, x19, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x16, fflags, x0
fcvt.l.s x18, f15, dyn
csrrs x15, fflags, x0
fence.i
fmaxm.d f14, f16, f19
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x13
csrrs x18, fflags, x0
and x16, x14, x19
flt.d x18, f19, f18
csrrs x17, fflags, x0
flt.s x17, f13, f16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x15, x18, x19
mul x15, x16, x16
li x2, 2415919061
c.lwsp x20, 4(sp)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 2(x10)
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x19, x20
fadd.s f15, f14, f15, dyn
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 4(x10)
mul x13, x16, x13
li x9, 2415919067
lwu x14, 0(x9)
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 4(x8)
csrrs x18, fflags, x0
remw x18, x20, x18
fnmadd.d f19, f16, f16, f16, dyn
csrrs x16, fflags, x0
csrrci x19, cycle, 12
xor x15, x13, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x8)
remw x17, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f13, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f17, 0.625
csrrs x20, fflags, x0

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
