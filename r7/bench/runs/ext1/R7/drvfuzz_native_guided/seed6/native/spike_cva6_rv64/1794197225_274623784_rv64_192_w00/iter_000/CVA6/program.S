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
li x13, 0x33a7111c3788237a
li x14, 0x83d2d914dff599e7
li x15, 0x2dfae32d86aecc94
li x16, 0xdab7606cb145b658
li x17, 0xfb2b6140ca177ae5
li x18, 0x9b2f2c1e6387ea0e
li x19, 0xd76a7f7f85a50c26
li x20, 0xcec5f643c7dd79f4
li x8, 0x5d1150c1eb4a91d
fmv.d.x f13, x8
li x8, 0x52d0ecffc9a13ad3
fmv.d.x f14, x8
li x8, 0xf03f97367856370c
fmv.d.x f15, x8
li x8, 0x1b50eb97bcd07126
fmv.d.x f16, x8
li x8, 0x215dfce77251fb9b
fmv.d.x f17, x8
li x8, 0xb788e36d995753c3
fmv.d.x f18, x8
li x8, 0xd2234f794b048c17
fmv.d.x f19, x8
li x8, 0x1178f301ace3c305
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb134aa57740ef97c
sd x10, 0(x9)
li x10, 0x602ef1a9db621758
sd x10, 8(x9)
li x10, 0x8241290ee60342a7
sd x10, 16(x9)
li x10, 0x704c94060140a70f
sd x10, 24(x9)
li x10, 0xb87a565b7bc1f173
sd x10, 32(x9)
li x10, 0xc62f7bed05291db8
sd x10, 40(x9)
li x10, 0xb88cb75fad98de4c
sd x10, 48(x9)
li x10, 0x9b8eb092813a3c08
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
sltiu x15, x18, 786
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, rne
csrrs x17, fflags, x0
fsgnj.d f16, f18, f13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi x19, 15
fcvt.d.lu f16, x17, rtz
csrrs x17, fflags, x0
mulw x13, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 2(x11)
csrrs x13, fflags, x0
c.add x13, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.or x13, x13
li x10, 2415919055
c.ld x15, 0(x10)
addw x16, x19, x14
fence.i
c.ebreak
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x14, x13, x18
li x2, 2415919036
c.swsp x19, 0(sp)
fminm.d f18, f19, f17
csrrs x16, fflags, x0
fltq.s x16, f20, f19
csrrs x20, fflags, x0
divu x17, x13, x17
fcvt.lu.s x16, f20, dyn
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 21
fcvt.wu.s x14, f13, dyn
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
div x19, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
fence.i
li x14, 5218079641964774218
csrrw x14, mscratch, x14
fmaxm.s f15, f18, f15
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, 4
feq.d x15, f13, f17
csrrs x13, fflags, x0
li x11, 2415919040
lb x15, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x16, x18, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 22
fsqrt.d f20, f19, rtz
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x17, x13
fround.s f20, f17, dyn
csrrs x16, fflags, x0
c.li x20, -32
rem x17, x20, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x16, x17, x18
fence.i
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 8(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x15, x19, x18
csrrsi x16, dcsr, 17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x17, x20
fsgnjn.s f14, f14, f14
csrrs x18, fflags, x0
fence.i
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f16, x19, rup
csrrs x14, fflags, x0
c.nop
slliw x19, x17, 4
mulw x14, x14, x15
c.addi16sp sp, 16
fsub.s f16, f15, f20, rdn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fmaxm.s f20, f20, f16
csrrs x13, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x11)
fcvt.wu.s x16, f13, rne
csrrs x13, fflags, x0
sub x20, x14, x19
fmin.s f14, f19, f14
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x11, 2415919043
fld f14, 6(x11)
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f20, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 5(x9)
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, dyn
csrrs x15, fflags, x0
csrrsi x14, instret, 19
fence w, ior
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sllw x19, x15, x18
fmaxm.s f18, f15, f14
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x18, x16, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x19
csrrsi x15, cycle, 6
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x17, x13, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x16, f17, f15
csrrs x15, fflags, x0
remw x17, x14, x20
mulh x15, x18, x16
fle.d x18, f20, f16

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
