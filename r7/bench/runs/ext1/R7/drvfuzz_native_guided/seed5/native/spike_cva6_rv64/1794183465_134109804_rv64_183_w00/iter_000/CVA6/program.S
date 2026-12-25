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
li x13, 0x889a1dbca81bdc98
li x14, 0x3f1bff659bd5fa45
li x15, 0x128696af8d6d51d6
li x16, 0xb74094a148af6395
li x17, 0x1ddfe2e5ca2ef6af
li x18, 0xc588e893ab8c8aa5
li x19, 0x631c089aee75fe99
li x20, 0x1c6e916445380886
li x8, 0x4d619eda77d69d35
fmv.d.x f13, x8
li x8, 0x605329bc9510f1a7
fmv.d.x f14, x8
li x8, 0x8b4280d071583b4c
fmv.d.x f15, x8
li x8, 0x239652ee0bf31c6f
fmv.d.x f16, x8
li x8, 0x20e98186e473ed24
fmv.d.x f17, x8
li x8, 0x975d7c05ffd779e1
fmv.d.x f18, x8
li x8, 0xb09aa4ea3283e9ea
fmv.d.x f19, x8
li x8, 0x4ac8359c5e5d754b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbe3f5bbcbecd9467
sd x10, 0(x9)
li x10, 0xac696c1354f41f5c
sd x10, 8(x9)
li x10, 0x1fa34dcc73446748
sd x10, 16(x9)
li x10, 0x9918957019a009ae
sd x10, 24(x9)
li x10, 0x4ab0725fe24b4d9b
sd x10, 32(x9)
li x10, 0x1be38c412f2cdef7
sd x10, 40(x9)
li x10, 0x1b96ce7df6e78613
sd x10, 48(x9)
li x10, 0x40d3e3f133531cb0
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
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f20, f17, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmax.d f19, f19, f17
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x17, 17
fcvt.w.s x13, f18, dyn
csrrs x16, fflags, x0
fmv.d.x f16, x15
csrrs x19, fflags, x0
li x11, 2415919070
sw x14, 2(x11)
fsgnj.s f19, f17, f15
csrrs x16, fflags, x0
mulh x15, x18, x18
mul x19, x13, x16
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 12(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fsub.s f17, f13, f14, rup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, -15
fnmsub.d f16, f20, f14, f18, dyn
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
li x12, 2415919058
lbu x13, 13(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
rem x14, x14, x18
mul x19, x17, x20
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x20
fence.i
fence.tso
c.andi x13, -26
li x8, 2415919059
lh x15, 8(x8)
fleq.d x15, f14, f15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence o, ior
c.addiw x18, 6
fsgnj.d f13, f14, f19
csrrs x13, fflags, x0
fnmadd.d f14, f17, f17, f18, rtz
csrrs x16, fflags, x0
flt.d x19, f15, f15
csrrs x20, fflags, x0
csrrsi x15, fflags, 8
c.mv x15, x15
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rdn
csrrs x18, fflags, x0
li x18, 1074347088
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x20, dcsr, x18
divw x14, x19, x18
fsub.s f13, f16, f14, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x18
fence.i
fcvt.d.wu f18, x15
csrrs x16, fflags, x0
li x10, 2415919056
c.ld x14, 8(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 30
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 60
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x19, 26
fsub.s f19, f19, f13, rmm
csrrs x20, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f16, x13
csrrs x14, fflags, x0
li x9, 2415919060
c.lw x14, 0(x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.s f20, f19, dyn
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x16, x20, x13
li x10, 2415919041
sb x16, 6(x10)
fround.s f20, f15, rmm
csrrs x13, fflags, x0
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, -23
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rne
csrrs x16, fflags, x0
fround.s f19, f17, rup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -863065808661544362 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 471018636629915290 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x18, f13, f18
csrrs x13, fflags, x0
srl x17, x18, x13
li x20, 2310023159489418973
csrrw x17, dscratch0, x20
sltu x17, x15, x20
fnmadd.s f17, f16, f14, f19, rdn
csrrs x19, fflags, x0
divu x13, x18, x18
fence.i
li x10, 2415919069
c.ld x15, 8(x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -22
fcvt.l.s x14, f18, rup
csrrs x20, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 12(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x18
fcvt.s.wu f18, x20, rdn
csrrs x13, fflags, x0
rem x13, x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919060
c.sdsp x18, 8(sp)
sra x16, x18, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x20
fsub.d f18, f16, f18, rmm
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0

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
