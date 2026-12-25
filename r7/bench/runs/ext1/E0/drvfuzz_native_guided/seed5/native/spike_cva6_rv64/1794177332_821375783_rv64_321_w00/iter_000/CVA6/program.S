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
li x13, 0xfdf50d40a0cc9a7d
li x14, 0x6bac5eb0554b1fcd
li x15, 0x31d7995b457636b1
li x16, 0x24df2462eead0725
li x17, 0x274e236d810319ca
li x18, 0xd877ce287958f8a3
li x19, 0xcbaf125f8ab0242b
li x20, 0x47c7e054daeca0
li x8, 0x265b1703d9ca8167
fmv.d.x f13, x8
li x8, 0x77686947df1fa659
fmv.d.x f14, x8
li x8, 0x9ca76bf7848ede41
fmv.d.x f15, x8
li x8, 0xe69aad264efc0bff
fmv.d.x f16, x8
li x8, 0xcf1e0f6610040d58
fmv.d.x f17, x8
li x8, 0xa2464190a59a19b3
fmv.d.x f18, x8
li x8, 0x244dbaa3c35de168
fmv.d.x f19, x8
li x8, 0x90ecbf0e3b804a5d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x30d0f5f0abf8bd0b
sd x10, 0(x9)
li x10, 0x5bbc4e59ebb7f796
sd x10, 8(x9)
li x10, 0x98c0aaca25c4039a
sd x10, 16(x9)
li x10, 0xd975813b59f19d04
sd x10, 24(x9)
li x10, 0x7b0db152cdbf9e11
sd x10, 32(x9)
li x10, 0x70879d468285bbd1
sd x10, 40(x9)
li x10, 0x44479099db9e7f35
sd x10, 48(x9)
li x10, 0xcd770cf0b6c2e9fa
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
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x17, x18, x18
c.addiw x13, -3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x19, f18, f19
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x13, x17, x13
div x17, x15, x15
flt.d x20, f13, f13
csrrs x14, fflags, x0
fsgnj.s f19, f19, f18
csrrs x18, fflags, x0
fmv.x.d x16, f18
csrrs x16, fflags, x0
fsub.s f16, f16, f13, dyn
csrrs x15, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 4(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mul x16, x17, x14
c.nop
div x15, x20, x15
fclass.s x13, f20
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
subw x13, x18, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x18, -1886
fleq.d x20, f14, f16
csrrs x15, fflags, x0
c.mv x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srli x14, 39
fleq.s x19, f20, f14
csrrs x20, fflags, x0
fence.i
addi x14, x17, 1681
fdiv.s f19, f15, f16, dyn
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, 11
addiw x20, x18, 952
fli.d f18, 2.0
csrrs x16, fflags, x0
c.li x17, 9
c.nop
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x15, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x16, x15
slliw x16, x15, 25
divu x16, x16, x20
fmv.d.x f14, x15
csrrs x16, fflags, x0
fence.i
c.andi x15, -17
fmv.x.d x17, f18
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srai x19, x15, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.add x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 562733149 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 857345633 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
xori x20, x15, 491
fmadd.s f19, f19, f19, f17, rdn
csrrs x17, fflags, x0
divuw x18, x20, x15
divw x17, x17, x19
mulh x15, x17, x20
csrrwi x15, time, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
fclass.d x14, f14
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x15, x16, 1652
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 34
li x12, 2415919061
lw x19, 11(x12)
li x13, 1
csrrs x14, frm, x13
mulw x20, x19, x18
li x2, 2415919055
c.lwsp x17, 8(sp)
fltq.d x20, f17, f19
csrrs x20, fflags, x0
fence.i
fence.i
c.ebreak
feq.s x14, f13, f18
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x20, x20
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 2(x9)
csrrs x15, fflags, x0
fsub.d f18, f18, f13, rmm
csrrs x15, fflags, x0
fence.i
c.slli x19, 49
remuw x20, x19, x15
fdiv.d f20, f20, f19, rmm
csrrs x14, fflags, x0
addiw x20, x19, 1186
flt.d x17, f15, f14
csrrs x16, fflags, x0
fmaxm.d f17, f13, f13
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x14, x15
fsgnjx.s f17, f14, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, rup # Post data-sensitive cleanup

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
