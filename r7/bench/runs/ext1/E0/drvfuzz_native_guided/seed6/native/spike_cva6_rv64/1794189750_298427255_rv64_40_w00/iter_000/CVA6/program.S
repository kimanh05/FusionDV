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
li x13, 0x8de3ade545e64536
li x14, 0x51c53fd74daa5764
li x15, 0x5571c916ba502bf
li x16, 0x903c680dcf15f89b
li x17, 0x318cb592f7531d42
li x18, 0xfead6d1a0b47bb72
li x19, 0x3149b1227b554411
li x20, 0xbfe21c5a7a7beea9
li x8, 0xc2140ef7163f710
fmv.d.x f13, x8
li x8, 0x90392550abdcb5ea
fmv.d.x f14, x8
li x8, 0x7bdb7a71470a1577
fmv.d.x f15, x8
li x8, 0x54f118f6a6f48517
fmv.d.x f16, x8
li x8, 0x6d2c27405b33f3c7
fmv.d.x f17, x8
li x8, 0xefda9fe551e82d0f
fmv.d.x f18, x8
li x8, 0x4a70a7ba3dfdee7
fmv.d.x f19, x8
li x8, 0x50d0059504b2c6db
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa587a30a92c768c9
sd x10, 0(x9)
li x10, 0x7c23c7c1aa3994be
sd x10, 8(x9)
li x10, 0x45b273c0e72e5733
sd x10, 16(x9)
li x10, 0xe91a3145be2bada9
sd x10, 24(x9)
li x10, 0xebdc753c0c3fc023
sd x10, 32(x9)
li x10, 0x832a46621729e2c7
sd x10, 40(x9)
li x10, 0xa04994d0bbad479c
sd x10, 48(x9)
li x10, 0x58eee8dc2b751c74
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
fcvt.w.d x15, f14, rdn
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, 687
divuw x20, x19, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 25
fence iw, iw
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x10)
mulhsu x13, x20, x16
fmin.s f17, f19, f16
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x19, x13, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 30
fence.i
csrrwi x18, time, 0
c.and x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x12)
c.srli x13, 9
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1466374319 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1529560088 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x13, fflags, x0
fsub.d f17, f20, f18, rdn
csrrs x16, fflags, x0
li x17, 1205748947558098575
csrrc x14, dscratch0, x17
mulw x14, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x20
fadd.d f13, f17, f13, rmm
csrrs x15, fflags, x0
fround.d f17, f14, rdn
csrrs x14, fflags, x0
andi x18, x13, -1143
fmul.d f14, f14, f14, rne
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x14, fflags, x0
fdiv.s f16, f14, f15, dyn
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.s x15, f17, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraw x14, x15, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x16, x20, x13
c.ebreak
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919039
c.sdsp x15, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x19, x15
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f18, f13, dyn
csrrs x18, fflags, x0
fmin.s f18, f19, f16
csrrs x14, fflags, x0
fltq.s x15, f19, f18
csrrs x19, fflags, x0
c.ebreak
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1786204947 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4025720883 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919071
c.sw x15, 16(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x16, x13, x13
fence.i
fsgnj.s f19, f15, f19
csrrs x15, fflags, x0
div x16, x16, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x15
fltq.d x19, f14, f13
csrrs x20, fflags, x0
feq.s x13, f15, f15
csrrs x17, fflags, x0
fmsub.s f15, f14, f18, f20, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 299829610294942859 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -8772200510694998572 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x14, -31
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x15, 57
srl x20, x18, x17
fence.i
fmax.s f17, f15, f15
csrrs x15, fflags, x0
fence.i
slti x15, x20, 511
fmaxm.d f13, f14, f17
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.d x18, f20, f20
csrrs x16, fflags, x0
fsqrt.s f13, f16, dyn
csrrs x14, fflags, x0
c.or x15, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
add x17, x13, x14
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x19, x19
c.li x14, -19
fence.i
mul x17, x17, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x13, x14, -1832
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, dyn
csrrs x20, fflags, x0
fsgnjx.s f17, f19, f19
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x16, x16, 14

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
