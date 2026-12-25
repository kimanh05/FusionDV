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
li x13, 0x31c151de15bdec24
li x14, 0x596e550685e645b4
li x15, 0x86e7bd4d950d731d
li x16, 0xd334d91b9b3940c5
li x17, 0xd5841e72eb03cf7f
li x18, 0xa97d5bcebad5752f
li x19, 0x2f471981ca266280
li x20, 0xe4b78d3b6075e0b6
li x8, 0xbb66dcd96a08325d
fmv.d.x f13, x8
li x8, 0x13f47a41e8248eab
fmv.d.x f14, x8
li x8, 0x5b846fc1eb9227f0
fmv.d.x f15, x8
li x8, 0x36d929480dcf3cd5
fmv.d.x f16, x8
li x8, 0x20e821fdcd90b0a9
fmv.d.x f17, x8
li x8, 0x592d82fc263a0fbf
fmv.d.x f18, x8
li x8, 0xa2ddade2b86e9d78
fmv.d.x f19, x8
li x8, 0x5554155f9d0be8d0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb2d5a87b8bb991b8
sd x10, 0(x9)
li x10, 0x69e5772ebcad6068
sd x10, 8(x9)
li x10, 0xf16e6ff309999508
sd x10, 16(x9)
li x10, 0x3858d504bc48909a
sd x10, 24(x9)
li x10, 0x65a7458149484916
sd x10, 32(x9)
li x10, 0x116bd97f6110624
sd x10, 40(x9)
li x10, 0x1ab3ca7cad7e8b41
sd x10, 48(x9)
li x10, 0x9e30152bf1871715
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f20, f14, dyn
csrrs x15, fflags, x0
li x9, 2415919035
c.ld x15, 0(x9)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
andi x17, x16, 1252
fence.i
fleq.s x16, f20, f15
csrrs x13, fflags, x0
rem x15, x18, x13
c.slli x14, 35
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x18
feq.s x13, f14, f18
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f15, f13, f20
csrrs x19, fflags, x0
remu x20, x17, x20
li x10, 2415919042
c.sw x14, 12(x10)
csrrwi x15, time, 11
srlw x17, x15, x17
fdiv.d f17, f20, f16, dyn
csrrs x20, fflags, x0
fsub.d f14, f20, f19, dyn
csrrs x14, fflags, x0
c.li x15, 4
and x16, x18, x20
fcvt.s.lu f13, x16, rmm
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, 21
fcvt.d.s f14, f18
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 3(x11)
and x16, x19, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x19, x15
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 11(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f19, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.s x13, f17, rne
csrrs x19, fflags, x0
fsgnjx.s f13, f13, f14
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
flt.s x14, f20, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvtmod.w.d x18, f15, rtz
csrrs x16, fflags, x0
li x9, 2415919054
sb x19, 9(x9)
slt x19, x16, x13
fence.i
li x2, 2415919043
c.swsp x17, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x14, mtval, 23
div x14, x18, x15
slt x20, x13, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x16, 54
mulw x16, x18, x20
c.li x19, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x13, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.d x20, f16, rtz
csrrs x13, fflags, x0
remu x18, x18, x16
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x19, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x13, x13, 63
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x17, fcsr, 20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, -13
fence.i
fcvt.lu.s x14, f18, rmm
csrrs x19, fflags, x0
fcvt.s.wu f16, x13, rup
csrrs x14, fflags, x0
divuw x20, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x16, f18, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rmm
csrrs x16, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 15(x11)
csrrs x20, fflags, x0
fmv.w.x f13, x15
csrrs x16, fflags, x0
fcvt.l.s x13, f17, dyn
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 0(x11)
fence.i
c.mv x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fdiv.d f20, f19, f20, dyn
csrrs x13, fflags, x0
fli.d f17, 0.875
csrrs x20, fflags, x0
fadd.d f20, f19, f19, rup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x14, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrwi x20, fcsr, 9
fence.i
c.andi x13, -30
fleq.s x17, f18, f13
csrrs x14, fflags, x0
fltq.s x19, f20, f14
csrrs x15, fflags, x0
fence.i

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
