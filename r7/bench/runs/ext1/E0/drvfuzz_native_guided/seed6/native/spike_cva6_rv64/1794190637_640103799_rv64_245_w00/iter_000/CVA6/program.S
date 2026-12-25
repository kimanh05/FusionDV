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
li x13, 0xcdeaa42e3dbf0aa
li x14, 0xed32f129205200d5
li x15, 0x7a9371b146582464
li x16, 0xb416f2f89fbac8d
li x17, 0x6d3ac04a6fe2566b
li x18, 0xf4943646d9fbaa06
li x19, 0x2698d2ee184633c
li x20, 0xcf78468a32bed6a7
li x8, 0xb84a05f569cb71f8
fmv.d.x f13, x8
li x8, 0xb177edf5e8e95d3a
fmv.d.x f14, x8
li x8, 0x597c56a6f4455957
fmv.d.x f15, x8
li x8, 0xd4294c09883976b8
fmv.d.x f16, x8
li x8, 0x565f799d449d920d
fmv.d.x f17, x8
li x8, 0x5b65f10804b3f226
fmv.d.x f18, x8
li x8, 0x7ff6c80518333709
fmv.d.x f19, x8
li x8, 0xa65d13b1552cb68c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x619bcb783e12b679
sd x10, 0(x9)
li x10, 0x6cea9112fe660af7
sd x10, 8(x9)
li x10, 0x2244d6d16bb084c2
sd x10, 16(x9)
li x10, 0x8baa956bdcbc0f48
sd x10, 24(x9)
li x10, 0x59ef1f7664bf864c
sd x10, 32(x9)
li x10, 0x5670d9575ae5f56c
sd x10, 40(x9)
li x10, 0x45aef0ba3ed42a8a
sd x10, 48(x9)
li x10, 0x9fc049cb92c83da8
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
li x10, 2415919050
lb x14, 11(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fence.i
mulhu x17, x14, x18
slti x20, x20, 1485
csrrci x20, mtval2, 26
c.mv x13, x14
fminm.d f14, f18, f19
csrrs x15, fflags, x0
fcvt.wu.d x18, f15, dyn
csrrs x16, fflags, x0
mulh x13, x13, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 14(x12)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.or x14, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 0(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x11, 2415919050
lb x17, 1(x11)
fle.d x20, f17, f18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x19, mtval2, 25
fcvt.d.w f19, x13
csrrs x13, fflags, x0
fsgnj.d f19, f17, f19
csrrs x13, fflags, x0
mulhsu x16, x15, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x20, fflags, x0
fence.i
fsgnj.d f19, f15, f14
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x15
slt x15, x16, x16
divw x15, x16, x13
fence.i
fminm.s f16, f14, f13
csrrs x20, fflags, x0
c.lui x19, 0xe
fcvt.s.wu f16, x15, rne
csrrs x16, fflags, x0
fmin.d f13, f20, f13
csrrs x17, fflags, x0
fcvt.d.l f14, x16, rup
csrrs x18, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x20
remu x20, x19, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 7720343451179857197 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 703308270218223253 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rtz
csrrs x19, fflags, x0
fround.d f16, f14, rtz
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x16
csrrsi x17, mcause, 23
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x18, x15, 92
fsgnjx.s f17, f14, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f14, f15, dyn
csrrs x15, fflags, x0
c.or x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x20, fflags, x0
csrrwi x17, mtval2, 4
fmul.s f18, f13, f13, dyn
csrrs x15, fflags, x0
remuw x20, x13, x18
froundnx.d f20, f19, rdn
csrrs x14, fflags, x0
lui x14, 585728
fcvt.s.wu f14, x20, rtz
csrrs x17, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x20, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x15, 62
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, dyn
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x13, x14
li x8, 2415919064
sb x18, 0(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, dyn
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add x13, x19, x18
fdiv.d f19, f13, f14, rne
csrrs x17, fflags, x0
fence.i
c.addw x14, x13
fence.i
divuw x20, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919064
c.ldsp x14, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f17, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x17, 0x11
csrrsi x15, fcsr, 18
flt.d x20, f18, f20
csrrs x14, fflags, x0
addiw x19, x14, -60
fsgnj.s f15, f14, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slliw x14, x20, 8
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
slli x19, x13, 35
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, rtz # Post data-sensitive cleanup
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
