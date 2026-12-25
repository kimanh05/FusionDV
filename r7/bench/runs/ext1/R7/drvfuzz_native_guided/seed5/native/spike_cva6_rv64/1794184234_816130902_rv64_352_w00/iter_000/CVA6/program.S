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
li x13, 0x265714d087f5226b
li x14, 0xe314d1ab1705dd58
li x15, 0xa8d669bc6704983e
li x16, 0x5009d1c2bb2ef087
li x17, 0x1381733ad0842c61
li x18, 0x81af6e434bf18362
li x19, 0x8cd76134225c6ed3
li x20, 0xa97770bf5a8e2bba
li x8, 0xd384f384148e5fbd
fmv.d.x f13, x8
li x8, 0xa4cdaf88177f76ef
fmv.d.x f14, x8
li x8, 0x5ff1eca565d22dd1
fmv.d.x f15, x8
li x8, 0xa7142fe91819cc88
fmv.d.x f16, x8
li x8, 0x2cc37a25fb86f9d8
fmv.d.x f17, x8
li x8, 0x21724bd65d67b255
fmv.d.x f18, x8
li x8, 0xb691b8b054500874
fmv.d.x f19, x8
li x8, 0x47ece59f1f0428c0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6989647af5a0c6c5
sd x10, 0(x9)
li x10, 0xfe124ac2609b5447
sd x10, 8(x9)
li x10, 0x2bacd2a149e6556f
sd x10, 16(x9)
li x10, 0x4f67fcc9fc88378d
sd x10, 24(x9)
li x10, 0x40bf3e978fa1ef9
sd x10, 32(x9)
li x10, 0xc92aa3d6f42c8d02
sd x10, 40(x9)
li x10, 0xca9569f621029594
sd x10, 48(x9)
li x10, 0x16dbb4f25ab07f26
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
fcvt.w.s x19, f15, rmm
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x14, x14
remuw x15, x13, x20
sltu x19, x18, x18
li x9, 2415919044
c.lw x15, 0(x9)
fnmsub.s f17, f15, f13, f16, rdn
csrrs x14, fflags, x0
mulhu x20, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.or x13, x13
c.subw x13, x14
feq.s x19, f14, f13
csrrs x20, fflags, x0
fcvt.lu.d x16, f15, rmm
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
subw x20, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x15, f15, rtz
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, 8
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x15, x17, x14
fence io, iw
remuw x15, x16, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775795
csrrc x19, mcause, x15
fsub.d f18, f20, f19, dyn
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x15, x17, x20
fence.i
fround.s f18, f15, rmm
csrrs x16, fflags, x0
div x17, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f15, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence or, irw
fcvt.s.l f16, x18, rup
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
c.lui x20, 0xb
fence.i
mulhsu x20, x18, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, rup
csrrs x15, fflags, x0
mulw x15, x16, x17
c.lui x14, 0x10
fence.i
fence.i
c.addi16sp sp, 16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.w f17, x15
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, dyn
csrrs x13, fflags, x0
mul x19, x17, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f13, f19, f20, f20, rmm
csrrs x16, fflags, x0
fcvt.w.d x15, f16, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
div x17, x14, x16
sra x20, x17, x20
add x13, x19, x14
c.xor x13, x14
fcvt.d.l f15, x18, dyn
csrrs x20, fflags, x0
li x2, 2415919046
c.sdsp x17, 16(sp)
froundnx.d f13, f20, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3633382327 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 501351224 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f18, f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
div x18, x14, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, rup
csrrs x20, fflags, x0
fle.s x19, f20, f14
csrrs x17, fflags, x0
c.and x15, x14
csrrci x17, dscratch1, 20
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 8(x11)
li x12, 2415919056
lbu x16, 12(x12)
csrrci x20, frm, 10
fence.i
c.addi16sp sp, 16
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 7(x10)
addi x18, x19, -1883
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.and x15, x14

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
