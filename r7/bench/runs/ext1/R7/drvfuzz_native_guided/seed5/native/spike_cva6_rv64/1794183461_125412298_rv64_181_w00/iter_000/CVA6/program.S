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
li x13, 0xbe119d2013248154
li x14, 0xb9c47480d27642d3
li x15, 0x15eac7466055ddcc
li x16, 0x822089ca54db7c60
li x17, 0xabfec93095fd2e59
li x18, 0x72c4ecdf32ef12d2
li x19, 0x2d512055bbbaf7a2
li x20, 0x2473123bb15e2143
li x8, 0x3d9bf2c90f24effd
fmv.d.x f13, x8
li x8, 0xb4ef411a28d48517
fmv.d.x f14, x8
li x8, 0x1be6513cefe32ef5
fmv.d.x f15, x8
li x8, 0xdbff173bdf0e9ba4
fmv.d.x f16, x8
li x8, 0xf853a05a9059bf2f
fmv.d.x f17, x8
li x8, 0x7a8c1c217cf3d9bf
fmv.d.x f18, x8
li x8, 0x64ed7032f822b6c1
fmv.d.x f19, x8
li x8, 0x3e180eb340f70322
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc4693ab2423de37c
sd x10, 0(x9)
li x10, 0x230ba215a84af84
sd x10, 8(x9)
li x10, 0x1fa8a54d0b8485f8
sd x10, 16(x9)
li x10, 0x30036e29fa7fe517
sd x10, 24(x9)
li x10, 0xcf88ab472aeead55
sd x10, 32(x9)
li x10, 0xdb0d05bf228bb626
sd x10, 40(x9)
li x10, 0xbbae1ff18715f491
sd x10, 48(x9)
li x10, 0x3ca66a2508bd085e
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
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 13(x10)
fadd.s f14, f17, f19, rdn
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
feq.s x19, f19, f17
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
addiw x18, x16, 1776
remu x17, x20, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 110
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x18, fcsr, x18
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 3
flt.s x13, f14, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x13, f18, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sra x15, x18, x20
fnmadd.d f13, f17, f14, f13, rmm
csrrs x15, fflags, x0
fcvt.w.d x14, f15, rtz
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x18, x13, x17
fmax.s f13, f16, f16
csrrs x18, fflags, x0
fcvt.lu.s x17, f15, dyn
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.s f16, f15, f14, rne
csrrs x20, fflags, x0
csrrwi x19, fflags, 21
froundnx.s f18, f14, dyn
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x17, x13
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x20
fcvt.l.s x13, f19, dyn
csrrs x16, fflags, x0
fence.i
li x10, 2415919060
sh x20, 12(x10)
fence.i
fence.i
rem x14, x14, x14
li x2, 2415919072
c.lwsp x14, 4(sp)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 16(sp)
fence.i
addi x20, x18, 1824
fli.d f15, 0.375
csrrs x17, fflags, x0
div x15, x20, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x17
froundnx.d f15, f18, dyn
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fcvt.w.s x16, f15, rne
csrrs x18, fflags, x0
divuw x14, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x20, x18, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fcvt.d.s f19, f14
csrrs x17, fflags, x0
subw x14, x15, x16
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 11(x11)
csrrs x14, fflags, x0
c.srai x15, 22
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 3(x12)
fence.i
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.add x20, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rtz
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 23
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x15
li x16, 7783231712426837800
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x18, dscratch0, x16
fsub.s f15, f16, f16, rtz
csrrs x14, fflags, x0
li x11, 2415919042
fsd f20, 2(x11)
csrrs x18, fflags, x0
fcvt.d.s f19, f15
csrrs x16, fflags, x0
fsgnj.d f16, f14, f14
csrrs x13, fflags, x0
li x8, 2415919072
lb x13, 11(x8)
li x2, 2415919066
c.swsp x15, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.d f17, f14, rup
csrrs x18, fflags, x0
fence.i
c.li x13, -19
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.s x16, f15, f18
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 14(x9)
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, rtz
csrrs x16, fflags, x0
fli.s f16, 0x1.0p-16
csrrs x16, fflags, x0
mul x15, x16, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x13, x18, 574
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 0(sp)
csrrci x17, time, 27
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 35
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x16, 37
lui x15, 1011712
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
add x16, x19, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand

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
