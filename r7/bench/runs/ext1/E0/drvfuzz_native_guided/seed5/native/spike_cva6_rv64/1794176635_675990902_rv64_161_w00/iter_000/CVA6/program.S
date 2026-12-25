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
li x13, 0xb0bec1a1d1a9a0c1
li x14, 0x7f9c149d5cd6d31f
li x15, 0x86c412a4f26673e2
li x16, 0x6511a8dd44f3f7d0
li x17, 0xb0d771bdf1cdd0d8
li x18, 0x3bdadb4e4724567e
li x19, 0x56a6aaa12613f03d
li x20, 0x1b64fa88819cbbf9
li x8, 0xc20517b3a94d3ceb
fmv.d.x f13, x8
li x8, 0x256782d0095a7810
fmv.d.x f14, x8
li x8, 0x3002f31b5b0c89e3
fmv.d.x f15, x8
li x8, 0x7bfe88ff41c5187e
fmv.d.x f16, x8
li x8, 0x52692ed8f8da640
fmv.d.x f17, x8
li x8, 0xc34e939518fe9556
fmv.d.x f18, x8
li x8, 0x25377022ffbc0f48
fmv.d.x f19, x8
li x8, 0x50ebb6f2f83379d7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9f7fe4b1be70c435
sd x10, 0(x9)
li x10, 0xe9c4233e6c73f04
sd x10, 8(x9)
li x10, 0x243a48a34102b7
sd x10, 16(x9)
li x10, 0xa32413847c83867a
sd x10, 24(x9)
li x10, 0x535d3968db8e6cda
sd x10, 32(x9)
li x10, 0x7197f3c5789dc389
sd x10, 40(x9)
li x10, 0xa2dfcaaedf615f64
sd x10, 48(x9)
li x10, 0x26cdc5359dd40da0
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
mulw x16, x16, x14
fmul.s f13, f13, f15, rup
csrrs x13, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 3(x11)
mul x18, x14, x18
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 3(x11)
li x12, 2415919033
fsw f14, 8(x12)
csrrs x15, fflags, x0
li x19, 5154372270701719360
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch1, x19
fence.i
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fleq.d x19, f16, f14
csrrs x16, fflags, x0
fmadd.d f13, f14, f14, f19, dyn
csrrs x14, fflags, x0
fcvt.lu.s x17, f15, rmm
csrrs x18, fflags, x0
c.srli x13, 43
fence.i
fence.i
fcvt.d.l f19, x14, rdn
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x20
csrrs x16, fflags, x0
fadd.d f16, f16, f13, dyn
csrrs x17, fflags, x0
li x15, -1188683466806373918
csrrw x20, dscratch1, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x14, x13, x20
fcvt.l.s x19, f13, dyn
csrrs x20, fflags, x0
fmadd.d f15, f15, f19, f19, rup
csrrs x13, fflags, x0
remw x14, x16, x17
fcvt.l.s x20, f17, dyn
csrrs x14, fflags, x0
fadd.d f19, f15, f19, dyn
csrrs x17, fflags, x0
li x12, 2415919042
fsw f16, 4(x12)
csrrs x15, fflags, x0
mulh x19, x17, x19
fence.i
flt.s x16, f14, f20
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 21
fcvt.w.s x16, f15, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fminm.d f14, f16, f15
csrrs x14, fflags, x0
mulhsu x20, x20, x15
c.lui x20, 0xfffe4
sllw x15, x16, x18
csrrwi x20, cycle, 27
fence.tso
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
slliw x18, x13, 1
fle.d x17, f13, f17
csrrs x16, fflags, x0
c.addi16sp sp, 16
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 10(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -5837971219446464755 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9197580500857064101 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.wu.s x13, f17, dyn
csrrs x18, fflags, x0
fmaxm.d f20, f17, f16
csrrs x13, fflags, x0
li x11, 2415919062
c.sw x13, 8(x11)
subw x14, x15, x19
c.add x15, x15
fleq.s x17, f18, f14
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 14
csrrsi x17, mcause, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.w.x f19, x16
csrrs x16, fflags, x0
xor x16, x20, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x16, x18, x19
sltiu x19, x15, 766
li x2, 2415919036
c.lwsp x18, 4(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 15
sraiw x14, x18, 31
fmv.d.x f16, x13
csrrs x14, fflags, x0
fence.i
addw x19, x15, x17
li x12, 2415919054
sb x18, 12(x12)
li x11, 2415919055
c.lw x13, 4(x11)
fence.i
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x9)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 3(x12)
csrrs x15, fflags, x0
c.or x15, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
fnmadd.s f14, f17, f20, f19, rne
csrrs x19, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x13
mulw x16, x18, x18
fsgnjn.s f18, f17, f17
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032
c.swsp x14, 4(sp)
fmv.w.x f19, x18
csrrs x20, fflags, x0
fcvt.s.wu f17, x20, rne
csrrs x16, fflags, x0
flt.d x15, f17, f16
csrrs x17, fflags, x0
fence.i
fround.s f14, f18, rtz
csrrs x19, fflags, x0
sub x17, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f19 # Post data-sensitive cleanup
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
