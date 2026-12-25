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
li x13, 0xd6e55d7d780b1ead
li x14, 0x30e108cfb180173
li x15, 0xc3d903a1d90cef2b
li x16, 0x499acee0e8505556
li x17, 0xb6a71ede88d31389
li x18, 0x34c48cdbfb65f050
li x19, 0x4bbcf7d86e3a05cd
li x20, 0x5c8725b56db66e14
li x8, 0x69d45b1644f1ba0a
fmv.d.x f13, x8
li x8, 0x8a7ddedc5db22c15
fmv.d.x f14, x8
li x8, 0x2ece1f9577feb84f
fmv.d.x f15, x8
li x8, 0x2f09f349d95c23c4
fmv.d.x f16, x8
li x8, 0xa7680c20622003d0
fmv.d.x f17, x8
li x8, 0x324d897810c8a43d
fmv.d.x f18, x8
li x8, 0xfb7072d898d2e8b1
fmv.d.x f19, x8
li x8, 0xae896025fbc2ed5a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc98405dea26f7a7f
sd x10, 0(x9)
li x10, 0x40720bcc64857966
sd x10, 8(x9)
li x10, 0xd2740586d65e90b4
sd x10, 16(x9)
li x10, 0xdbed69e3beba5130
sd x10, 24(x9)
li x10, 0x114b2b87066dc813
sd x10, 32(x9)
li x10, 0x5416f121f8f402cd
sd x10, 40(x9)
li x10, 0x3ef9dceaeaf296e7
sd x10, 48(x9)
li x10, 0x7ba20a3b55e0c403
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
andi x13, x17, 1937
fcvt.d.l f18, x17, rdn
csrrs x20, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 10(x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x18
sraw x14, x16, x17
remuw x20, x18, x13
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.d f18, f15, f15
csrrs x18, fflags, x0
fsgnj.d f19, f15, f18
csrrs x19, fflags, x0
fmax.s f17, f13, f17
csrrs x17, fflags, x0
add x18, x13, x16
feq.s x20, f17, f15
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
csrrwi x14, dcsr, 21
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x18, x15
fence.i
fsqrt.d f18, f15, rne
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
fmul.d f16, f14, f14, rtz
csrrs x15, fflags, x0
ori x13, x16, -44
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 8(sp)
li x10, 2415919070
c.sd x14, 16(x10)
fround.s f17, f19, dyn
csrrs x19, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 2(x9)
fence.i
rem x14, x15, x15
li x8, 2415919044
fsd f17, 9(x8)
csrrs x17, fflags, x0
fmv.x.w x14, f17
csrrs x18, fflags, x0
fcvt.lu.s x18, f19, dyn
csrrs x18, fflags, x0
divuw x15, x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x13
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x14, x20
fnmsub.s f17, f17, f20, f19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x18, x18, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, -25
fsgnjx.d f20, f13, f15
csrrs x16, fflags, x0
fltq.s x17, f13, f15
csrrs x13, fflags, x0
c.addiw x14, 12
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.subw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence iorw, orw
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x19, x16
c.or x15, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x10)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x15, x17
fmv.w.x f13, x19
csrrs x19, fflags, x0
li x17, 3
csrrc x15, fcsr, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x17, x13, 580
fcvt.d.wu f17, x15
csrrs x16, fflags, x0
li x19, 133
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrs x15, fcsr, x19
li x12, 2415919033
ld x15, 0(x12)
fcvt.d.l f17, x17, rdn
csrrs x14, fflags, x0
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x16
c.addi16sp sp, 16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
feq.d x16, f13, f17
csrrs x16, fflags, x0
csrrsi x20, fcsr, 15
fmv.x.w x20, f17
csrrs x20, fflags, x0
mulhsu x13, x20, x13
li x11, 2415919032
lwu x13, 10(x11)
div x20, x20, x14
fence.i
fmv.x.w x15, f16
csrrs x16, fflags, x0
fminm.s f15, f16, f18
csrrs x16, fflags, x0
c.andi x14, 3
li x12, 2415919069
sb x14, 14(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
mul x16, x18, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, dyn
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x19, dyn
csrrs x19, fflags, x0
fminm.s f15, f13, f14
csrrs x14, fflags, x0
li x8, 2415919033
ld x19, 15(x8)
fcvt.d.lu f17, x17, rdn
csrrs x16, fflags, x0
fround.d f15, f20, rtz
csrrs x15, fflags, x0
c.xor x13, x13
froundnx.s f19, f20, dyn
csrrs x14, fflags, x0
fmin.d f16, f17, f20
csrrs x19, fflags, x0
c.sub x15, x13
sltu x17, x18, x16
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 14(x9)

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
