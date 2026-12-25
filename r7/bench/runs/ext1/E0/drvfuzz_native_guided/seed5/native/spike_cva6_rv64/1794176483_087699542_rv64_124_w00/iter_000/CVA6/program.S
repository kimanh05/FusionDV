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
li x13, 0x1b3ff52e1fe80862
li x14, 0xf9e5647771daea0f
li x15, 0x786dc81ada6b5a76
li x16, 0xdc0b71d8355e0238
li x17, 0x6be9c74b775ef159
li x18, 0x86b6b06a59932224
li x19, 0x980515be1eb716fb
li x20, 0x777bf503d9d78317
li x8, 0x1b3b37e20010f403
fmv.d.x f13, x8
li x8, 0x16d7779079b043d6
fmv.d.x f14, x8
li x8, 0x7c7ebedb71744381
fmv.d.x f15, x8
li x8, 0xf1a5e5bb63be642c
fmv.d.x f16, x8
li x8, 0x4261cf992f7b0219
fmv.d.x f17, x8
li x8, 0x534657cbdbae3eac
fmv.d.x f18, x8
li x8, 0xdc3c9242445e769f
fmv.d.x f19, x8
li x8, 0x5a1e8d0745dcd591
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa9a116ee796c01d0
sd x10, 0(x9)
li x10, 0xaff63da0b513991c
sd x10, 8(x9)
li x10, 0x761f4b9621bf3616
sd x10, 16(x9)
li x10, 0xae84b214a0affdfa
sd x10, 24(x9)
li x10, 0x6a8ae28b9e201a7d
sd x10, 32(x9)
li x10, 0xf347a3330c6d9358
sd x10, 40(x9)
li x10, 0xda3ff59030b2728f
sd x10, 48(x9)
li x10, 0xf9d9c0515a9c898a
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
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x20
fminm.s f18, f20, f19
csrrs x15, fflags, x0
fnmadd.d f13, f19, f15, f16, dyn
csrrs x14, fflags, x0
fcvt.wu.d x13, f20, dyn
csrrs x14, fflags, x0
sll x15, x18, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x14, x16
li x2, 2415919069
c.lwsp x15, 0(sp)
fcvt.s.d f16, f19, rup
csrrs x18, fflags, x0
c.li x14, 18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x16, x15
fround.d f20, f14, rdn
csrrs x16, fflags, x0
mul x19, x14, x14
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 3(x9)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
c.li x16, -13
fcvt.d.lu f13, x16, rmm
csrrs x19, fflags, x0
li x20, 8251596087173699580
csrrc x14, cycle, x20
fmin.s f13, f15, f15
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2863674450818415161 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f15, f16, f15, f15, rmm
csrrs x20, fflags, x0
fcvt.s.wu f13, x20, rmm
csrrs x17, fflags, x0
fence.i
fence.i
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x18, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
slliw x15, x18, 27
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 16(x12)
li x10, 2415919048
lwu x20, 6(x10)
fnmadd.d f19, f19, f19, f17, dyn
csrrs x15, fflags, x0
fltq.s x16, f18, f17
csrrs x20, fflags, x0
fcvt.s.wu f14, x17, rne
csrrs x18, fflags, x0
csrrci x17, fflags, 16
li x10, 2415919069
c.lw x15, 8(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x15
srlw x19, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x17, mtval, 0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x15, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x20
fmul.s f13, f18, f19, dyn
csrrs x16, fflags, x0
c.sub x14, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x14, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 12(x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x17
csrrwi x19, mscratch, 8
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x19, x20
fminm.d f18, f20, f15
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 8(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
fence.i
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 6(x10)
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f15, f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x18, x20, x14
fcvt.d.wu f18, x20
csrrs x14, fflags, x0
fleq.d x18, f20, f13
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x15, x14
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fence.i
fleq.s x17, f15, f16
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 27
fence.i
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 11(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
addi x15, x16, -1510
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x20, x13
c.andi x15, -12
fsgnjx.d f13, f14, f20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fli.s f13, 256.0
csrrs x18, fflags, x0
fence.i
div x17, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, rdn
csrrs x13, fflags, x0
fclass.d x16, f15
csrrs x13, fflags, x0
fence.i
fnmadd.d f17, f19, f19, f15, rup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slliw x14, x18, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1042330041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 135558414 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x17, 15
c.andi x13, -8
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x20, fflags, x0
csrrwi x16, fcsr, 4
fmadd.s f19, f16, f13, f16, dyn
csrrs x17, fflags, x0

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
