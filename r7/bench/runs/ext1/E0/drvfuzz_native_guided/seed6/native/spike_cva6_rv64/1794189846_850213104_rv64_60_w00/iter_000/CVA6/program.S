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
li x13, 0xaaf62ddad9f2bcd9
li x14, 0x83875481f9e45e4d
li x15, 0x608068d5c25856f8
li x16, 0xe5cbe4540db82d87
li x17, 0x3b19a5d83194846
li x18, 0x87ef982610721d3c
li x19, 0xf154b7736d97cea
li x20, 0xb9ab80a9271e9865
li x8, 0x944224ccc44c20a9
fmv.d.x f13, x8
li x8, 0x278ce071af6d86b7
fmv.d.x f14, x8
li x8, 0xf95b1df35bc6b40a
fmv.d.x f15, x8
li x8, 0x99b9c971f426add8
fmv.d.x f16, x8
li x8, 0x34882177702ef65d
fmv.d.x f17, x8
li x8, 0x25206b79ac2f9b32
fmv.d.x f18, x8
li x8, 0x465c4203a4d5e37d
fmv.d.x f19, x8
li x8, 0x3afcf9bf28f03f54
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2a4a33082c92ce7f
sd x10, 0(x9)
li x10, 0xba3f70b92666f810
sd x10, 8(x9)
li x10, 0x383508fd6b044341
sd x10, 16(x9)
li x10, 0x1de819bde578bbfb
sd x10, 24(x9)
li x10, 0x2ab6cb9c70bd7190
sd x10, 32(x9)
li x10, 0x5975bd6f8a5354cd
sd x10, 40(x9)
li x10, 0x39e46c67a549f5db
sd x10, 48(x9)
li x10, 0x63a577f680bc4737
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
c.li x15, 8
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2071667906 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divuw x17, x17, x15
c.lui x18, 0xffff3
fsgnjn.s f18, f15, f17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x13
li x10, 2415919057
c.lw x13, 4(x10)
fclass.d x19, f16
csrrs x19, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f20, f13, f13, dyn
csrrs x19, fflags, x0
add x20, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x19, x14
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 4(x9)
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x16, x14, 10
addiw x16, x13, -608
li x14, 3
csrrs x18, frm, x14
c.slli x18, 6
li x9, 2415919052
flw f15, 3(x9)
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x13, x14, x14
fence.i
c.li x15, 21
sllw x13, x14, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x20, f16, f17
csrrs x18, fflags, x0
li x12, 2415919058
lwu x20, 9(x12)
fmaxm.d f17, f19, f14
csrrs x18, fflags, x0
li x9, 2415919034
c.sd x14, 0(x9)
fmaxm.d f13, f13, f20
csrrs x19, fflags, x0
fence.i
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x10, 2415919061
sd x13, 1(x10)
li x10, 2415919032
lh x16, 9(x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x15, x19
fsqrt.s f18, f14, rdn
csrrs x17, fflags, x0
fmul.d f20, f14, f14, dyn
csrrs x15, fflags, x0
remu x19, x18, x16
fli.s f13, 0.625
csrrs x18, fflags, x0
c.srai x14, 53
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, dyn
csrrs x16, fflags, x0
fcvt.l.s x20, f14, rmm
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x19
mulh x16, x16, x13
fminm.s f16, f19, f13
csrrs x14, fflags, x0
addi x17, x15, -308
fence.i
fle.s x16, f13, f13
csrrs x20, fflags, x0
c.lui x18, 0xfffff
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x17, dyn
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 37
c.or x15, x13
li x8, 2415919068
c.sd x15, 16(x8)
srai x13, x18, 54
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.srai x13, 48
li x9, 2415919053
sw x15, 15(x9)
c.addi x20, 22
li x19, 4725996016742255805
csrrc x16, mtval, x19
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x13, fflags, x0
div x15, x18, x17
fence.i
div x20, x14, x19
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x15
fmaxm.s f14, f13, f20
csrrs x20, fflags, x0
froundnx.d f13, f15, rtz
csrrs x16, fflags, x0
csrrci x17, dpc, 24
li x11, 2415919040
sd x16, 6(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x17
slti x20, x16, -1715
fmin.d f18, f15, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
srai x14, x18, 12
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x14, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
c.addiw x19, 16
fclass.s x19, f19
csrrs x19, fflags, x0
li x9, 2415919032
flw f16, 6(x9)
csrrs x20, fflags, x0
fsqrt.d f13, f19, rmm
csrrs x14, fflags, x0
mulhu x14, x16, x15
li x16, 4617927056708015312
csrrw x13, mtval2, x16
fltq.s x16, f13, f19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x19, f14, rtz
csrrs x14, fflags, x0
csrrci x15, cycle, 31
divuw x14, x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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
