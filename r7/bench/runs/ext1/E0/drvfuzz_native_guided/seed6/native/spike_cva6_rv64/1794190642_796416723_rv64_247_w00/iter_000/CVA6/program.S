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
li x13, 0x8c04059d5f6392e6
li x14, 0xdffd0edc365ef06e
li x15, 0x694bd6ee26778a21
li x16, 0x3f15884693cc5656
li x17, 0x5cb70fe4067124b0
li x18, 0x6efe388c7cd3101c
li x19, 0x21b7e945754711c6
li x20, 0x410bf4f35699a2f1
li x8, 0x7c5b2a7a853af9e0
fmv.d.x f13, x8
li x8, 0xd45d94e3e25ec683
fmv.d.x f14, x8
li x8, 0xdab38c64e31d67d9
fmv.d.x f15, x8
li x8, 0xebe15584c8ce69c4
fmv.d.x f16, x8
li x8, 0xe1b04568cdd8d100
fmv.d.x f17, x8
li x8, 0x9bf927a0ac3246c7
fmv.d.x f18, x8
li x8, 0x2efc6f5988169e5f
fmv.d.x f19, x8
li x8, 0x2b616e071fa7194
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x869ce73ba2040de5
sd x10, 0(x9)
li x10, 0x41123390ef09d1af
sd x10, 8(x9)
li x10, 0x6a49c0677175099
sd x10, 16(x9)
li x10, 0x398eeade3ac4c5ed
sd x10, 24(x9)
li x10, 0x7efadca15597630e
sd x10, 32(x9)
li x10, 0x226fd4d477f24622
sd x10, 40(x9)
li x10, 0x472bd2d1a1f56490
sd x10, 48(x9)
li x10, 0xa15041560ae2cf8e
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
fence.i
li x2, 2415919037
c.lwsp x15, 4(sp)
fmul.d f18, f19, f20, rne
csrrs x17, fflags, x0
c.add x15, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 5
remuw x18, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x17, f16, f15
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x16
fminm.s f19, f17, f18
csrrs x16, fflags, x0
mulhsu x13, x14, x20
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
sllw x16, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.d x20, f19, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f18, f15, f19
csrrs x18, fflags, x0
fmul.d f14, f20, f14, dyn
csrrs x17, fflags, x0
fleq.s x15, f13, f13
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x13, fflags, 23
froundnx.d f17, f13, dyn
csrrs x13, fflags, x0
addw x16, x15, x18
xor x14, x20, x17
li x9, 2415919036
fld f17, 14(x9)
csrrs x18, fflags, x0
li x10, 2415919059
lhu x16, 13(x10)
fsgnjn.s f16, f15, f14
csrrs x13, fflags, x0
fround.d f19, f18, rup
csrrs x19, fflags, x0
fence.i
li x19, -8655722806078251925
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, mscratch, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrwi x19, dscratch1, 23
fcvt.w.s x14, f13, rne
csrrs x15, fflags, x0
fleq.d x13, f15, f13
csrrs x17, fflags, x0
fsgnjn.d f17, f20, f14
csrrs x20, fflags, x0
li x16, 25
csrrs x13, mcause, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x20, -1271
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x14, x17
mulhsu x16, x20, x15
fltq.d x20, f13, f19
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x18, x18
fsub.d f13, f17, f18, dyn
csrrs x19, fflags, x0
mul x15, x17, x13
fence.i
div x13, x15, x20
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srai x14, x17, 25
fnmsub.d f16, f19, f17, f16, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f19, f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fcvt.d.lu f13, x20, rup
csrrs x17, fflags, x0
froundnx.s f20, f14, rmm
csrrs x17, fflags, x0
divuw x15, x16, x16
fli.s f18, nan
csrrs x13, fflags, x0
fround.s f14, f13, rup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x17
srliw x16, x13, 15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x13, x13
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 10(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
addw x13, x13, x18
c.li x20, 1
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x19, 322
fence.i
fminm.s f18, f14, f17
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, -28
fcvt.s.l f16, x17, rdn
csrrs x13, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 6(x9)
sra x16, x16, x13
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x17, fflags, x0
li x12, 2415919034
sw x18, 3(x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, rmm
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.d x16, f16, dyn
csrrs x15, fflags, x0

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
