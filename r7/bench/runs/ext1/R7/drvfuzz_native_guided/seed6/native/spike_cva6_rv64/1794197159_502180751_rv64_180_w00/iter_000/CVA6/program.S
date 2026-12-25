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
li x13, 0x147cabcec135157b
li x14, 0xcbf49c36c54823b7
li x15, 0x64b539b91a12c345
li x16, 0xed766a67d9d512ac
li x17, 0x9150d6a0ab7ebcb0
li x18, 0x778f88fa5a8f2bf5
li x19, 0x633e386cf615d50e
li x20, 0xe6c352e759099bdf
li x8, 0x8b1f32fc5055a94d
fmv.d.x f13, x8
li x8, 0xe419b233c384fb8b
fmv.d.x f14, x8
li x8, 0xc839d8392fcdb870
fmv.d.x f15, x8
li x8, 0xe6e5aa792d8c8fa4
fmv.d.x f16, x8
li x8, 0x1c568a46c0404fce
fmv.d.x f17, x8
li x8, 0xe194513f18dd1c4e
fmv.d.x f18, x8
li x8, 0x85246927764ae7b2
fmv.d.x f19, x8
li x8, 0xced77cb20ca1c020
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7ae3bf29f0b15850
sd x10, 0(x9)
li x10, 0x15eba34e235a68e8
sd x10, 8(x9)
li x10, 0x6809b4a73b31f23b
sd x10, 16(x9)
li x10, 0xe7e020588d81b8c6
sd x10, 24(x9)
li x10, 0x61a742c76c074bc4
sd x10, 32(x9)
li x10, 0x4ca952717d079594
sd x10, 40(x9)
li x10, 0xc20fe95e333c8b76
sd x10, 48(x9)
li x10, 0xd059ae03ae86ee3f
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
remw x19, x18, x16
fmv.x.w x17, f20
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x20
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 4(x10)
fence.i
fadd.s f19, f17, f14, rne
csrrs x20, fflags, x0
sra x15, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f15, 16.0
csrrs x17, fflags, x0
fence.i
fli.s f14, -1.0
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x15
fence.i
fmsub.s f14, f13, f18, f18, dyn
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x13, x18, -861
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x20, x14, 43
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x18, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x20
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 6(x11)
csrrs x16, fflags, x0
fsgnjx.s f17, f18, f13
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
fcvt.l.d x16, f19, dyn
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x13
fcvt.w.d x17, f15, rne
csrrs x16, fflags, x0
mulh x18, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x19, -1739
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f16, f15, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x19
mulhu x17, x19, x17
fltq.d x15, f13, f16
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xori x19, x16, 1016
fmax.s f16, f19, f13
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slt x16, x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 6339568154227945305 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4550995959425921397 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x16, f13, f18
csrrs x17, fflags, x0
li x10, 2415919040
fld f20, 14(x10)
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
fminm.s f18, f15, f19
csrrs x14, fflags, x0
fence.i
flt.d x15, f13, f15
csrrs x13, fflags, x0
fadd.s f17, f17, f20, rup
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x20, x15
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
froundnx.s f15, f17, rne
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
sll x17, x14, x15
c.xor x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 856063673 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 643324504 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.d f14, f17, f19
csrrs x16, fflags, x0
fence rw, orw
fltq.s x19, f15, f16
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f14, inf
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x10)
fmv.d.x f15, x14
csrrs x20, fflags, x0
flt.d x14, f20, f14
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x15, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
subw x14, x17, x13
c.add x19, x20
c.ebreak
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x13
c.sub x14, x14
fmin.d f17, f14, f16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x13, x13
li x2, 2415919063
c.swsp x17, 4(sp)
fence.i
li x9, 2415919064
sh x20, 16(x9)
fence.i
fleq.d x14, f17, f16
csrrs x18, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 5(x9)
fence.i
sll x16, x17, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
sub x14, x14, x19
li x11, 2415919049
fsd f18, 9(x11)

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
