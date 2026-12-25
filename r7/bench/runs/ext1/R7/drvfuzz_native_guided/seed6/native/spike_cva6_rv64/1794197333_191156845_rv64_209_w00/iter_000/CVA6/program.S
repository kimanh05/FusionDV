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
li x13, 0xbe84e33bb67368e3
li x14, 0xeee28a270e7cd270
li x15, 0xd827f86ba6e8b621
li x16, 0x1108f29ebf8680f6
li x17, 0x3240528e4bdaf529
li x18, 0xf7f20c7c864df546
li x19, 0xdf3302b232c4aa3d
li x20, 0x1b4d7bb7cbb86161
li x8, 0xfa21321f2a6bdbf0
fmv.d.x f13, x8
li x8, 0xf7d1953d374b29a2
fmv.d.x f14, x8
li x8, 0x72113d27a8643b9
fmv.d.x f15, x8
li x8, 0x65da26dedc98a01a
fmv.d.x f16, x8
li x8, 0x6e081306e2b50458
fmv.d.x f17, x8
li x8, 0xba7e3d92734ae0be
fmv.d.x f18, x8
li x8, 0x3fb269352f1c63ef
fmv.d.x f19, x8
li x8, 0x4a3b91f495271193
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd6d73752be3557b5
sd x10, 0(x9)
li x10, 0xf59aac72077fc5d6
sd x10, 8(x9)
li x10, 0x36c2fe6677e95bcb
sd x10, 16(x9)
li x10, 0x1d00f1a4c8f0e31
sd x10, 24(x9)
li x10, 0x7a02185958423752
sd x10, 32(x9)
li x10, 0xa785b631330cb42a
sd x10, 40(x9)
li x10, 0x73f59109b92e5b87
sd x10, 48(x9)
li x10, 0x162725db0fa3fe7f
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
li x9, 2415919055
ld x15, 15(x9)
mulh x18, x14, x20
c.slli x16, 57
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f19, f13, f13, f20, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x18, 1
li x11, 2415919051
lb x19, 12(x11)
fsgnjx.s f19, f20, f15
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x15, x14
fmin.d f14, f17, f18
csrrs x16, fflags, x0
li x2, 2415919046
c.swsp x19, 12(sp)
flt.s x14, f14, f15
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
addi x16, x18, -1743
li x20, 1 # SDModel boundary_value: integer boundary operand
slli x13, x20, 53
fence.i
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x17
fminm.d f17, f14, f19
csrrs x19, fflags, x0
li x11, 2415919047
c.sw x13, 12(x11)
c.and x15, x15
fadd.d f16, f17, f17, rdn
csrrs x19, fflags, x0
c.addw x15, x14
fleq.d x17, f18, f16
csrrs x19, fflags, x0
fmaxm.d f15, f14, f13
csrrs x13, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 3(x10)
fle.s x15, f17, f19
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x20, 86016
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
and x18, x18, x14
li x10, 2415919032
fld f17, 15(x10)
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 52
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 140
csrrc x17, fcsr, x20
fence.i
fadd.s f17, f14, f19, rmm
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rtz
csrrs x17, fflags, x0
div x13, x17, x18
c.slli x18, 31
mulh x13, x20, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x19, x13, -145
c.addi16sp sp, 16
fli.s f19, 0.875
csrrs x18, fflags, x0
fsgnj.d f20, f18, f18
csrrs x18, fflags, x0
fmaxm.d f13, f18, f17
csrrs x20, fflags, x0
fli.s f19, 0x1.0p-15
csrrs x20, fflags, x0
li x20, 19
csrrs x15, fflags, x20
fcvt.d.l f19, x15, dyn
csrrs x19, fflags, x0
fmaxm.d f16, f20, f20
csrrs x13, fflags, x0
li x9, 2415919032
sh x20, 9(x9)
sraiw x13, x13, 30
li x12, 2415919057
fsw f15, 14(x12)
csrrs x17, fflags, x0
sll x16, x14, x15
c.li x19, -17
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x18, dyn
csrrs x19, fflags, x0
fle.d x15, f16, f19
csrrs x17, fflags, x0
fence.i
c.lui x16, 0x2
li x2, 2415919035
c.lwsp x17, 4(sp)
fltq.s x14, f13, f14
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x20
li x9, 2415919065
c.sw x13, 0(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 23
sll x16, x17, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -7
remuw x19, x20, x18
fmadd.s f18, f13, f20, f14, dyn
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x20
fence.i
fminm.d f14, f16, f20
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x13, f16, dyn
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x17, 58
fence.i
csrrci x20, mscratch, 27
fcvt.d.wu f19, x17
csrrs x16, fflags, x0
mulw x20, x19, x17
fcvt.s.l f16, x19, rup
csrrs x13, fflags, x0
mulh x17, x20, x18
li x18, 0 # SDModel boundary_value: integer boundary operand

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
