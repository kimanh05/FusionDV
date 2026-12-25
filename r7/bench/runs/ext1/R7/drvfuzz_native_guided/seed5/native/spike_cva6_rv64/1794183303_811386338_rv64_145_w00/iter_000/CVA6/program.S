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
li x13, 0xb59c94d20014985
li x14, 0x7348c9fa7c78444b
li x15, 0xdcb3abf3c89c2506
li x16, 0xbaac0738673b5775
li x17, 0x321fec04b79d038e
li x18, 0xf19583c3a72c51e2
li x19, 0x46bac3a22063afb9
li x20, 0x1d86e9b40c57d3d5
li x8, 0x585fae928a49ee6e
fmv.d.x f13, x8
li x8, 0xcc4c9c8ace05785f
fmv.d.x f14, x8
li x8, 0x5609647b379ecb9f
fmv.d.x f15, x8
li x8, 0xa6257db87d893612
fmv.d.x f16, x8
li x8, 0x3e4c2085b8b4967
fmv.d.x f17, x8
li x8, 0xbc3a8bbd0b101ead
fmv.d.x f18, x8
li x8, 0xca90e630192822e7
fmv.d.x f19, x8
li x8, 0x6ec76b36dcf78bee
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x36a363f602546173
sd x10, 0(x9)
li x10, 0x9f4e9d91a09fdd45
sd x10, 8(x9)
li x10, 0x502db887545e2ea0
sd x10, 16(x9)
li x10, 0x77206fa2d63e3f0f
sd x10, 24(x9)
li x10, 0x7c9217d5d6717ccc
sd x10, 32(x9)
li x10, 0x22acfda3696dfb93
sd x10, 40(x9)
li x10, 0x8dca979a657012b5
sd x10, 48(x9)
li x10, 0x1eed97baf5ddea73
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
li x14, 17
li x14, 1 # SDModel boundary_value: integer boundary operand
csrrw x18, fflags, x14
fence.i
li x14, -178485550982156588
csrrs x13, instret, x14
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 3(x10)
c.and x14, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 8
fence.i
c.subw x14, x15
c.nop
fmul.s f13, f16, f17, rne
csrrs x14, fflags, x0
fence.i
fmax.d f19, f15, f17
csrrs x18, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 10(x9)
csrrs x20, fflags, x0
c.srli x13, 6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x17, x20, x14
li x17, 5922813981994275832
csrrc x20, dscratch1, x17
fmsub.d f18, f15, f19, f16, dyn
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
sll x20, x17, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x13, x17
fcvt.s.l f13, x17, rtz
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x18, x14, x17
feq.s x18, f17, f14
csrrs x16, fflags, x0
li x2, 2415919069
c.lwsp x20, 4(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, rne
csrrs x14, fflags, x0
fmaxm.s f14, f13, f16
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x13, x19, x13
fence.i
fli.s f17, 0x1.0p-16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x16, f19, f13
csrrs x14, fflags, x0
fleq.d x17, f13, f13
csrrs x17, fflags, x0
c.addi16sp sp, 16
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x9)
c.sub x14, x13
c.li x18, 26
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, 157
fcvt.lu.d x17, f14, rtz
csrrs x17, fflags, x0
c.lui x16, 0xffff6
fsub.d f19, f17, f13, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x14, x18, x16
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x15
add x16, x17, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x19, x19, x19
fence.i
fmsub.d f16, f17, f14, f16, dyn
csrrs x13, fflags, x0
rem x14, x17, x20
li x12, 2415919061
c.lw x14, 12(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x13, dscratch1, 3
li x10, 2415919053
flw f13, 4(x10)
csrrs x14, fflags, x0
fence.i
fmsub.d f16, f14, f19, f19, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x17
fcvt.s.w f19, x15, rne
csrrs x20, fflags, x0
fltq.d x16, f20, f17
csrrs x17, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 5(x10)
fsub.s f18, f14, f13, rmm
csrrs x17, fflags, x0
fmsub.s f14, f19, f19, f14, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1055176224525462780
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x14, mtval, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x14, 19
fcvt.wu.d x16, f14, rup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x13
fsgnj.s f19, f16, f16
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, 8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, 1420
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x13
fsgnj.d f17, f15, f14
csrrs x14, fflags, x0
slli x15, x20, 40
srliw x17, x15, 5
fsgnjn.s f18, f13, f13
csrrs x15, fflags, x0
fence.i
fsgnjx.d f14, f17, f20
csrrs x13, fflags, x0
fence.i
divu x19, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.d f19, f18, f18
csrrs x18, fflags, x0
fence iw, i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x15, x15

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
