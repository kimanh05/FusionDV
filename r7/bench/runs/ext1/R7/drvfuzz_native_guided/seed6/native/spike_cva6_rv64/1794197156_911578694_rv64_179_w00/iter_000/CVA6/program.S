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
li x13, 0x37e36af779332be0
li x14, 0xf905144c01c17bad
li x15, 0xcccc7e07e3e4c583
li x16, 0x45b5ff3938d5c5b6
li x17, 0xd3413ebfec40a504
li x18, 0x3d041f00fbaaba47
li x19, 0x355b43e2673bc63c
li x20, 0x9bfe15dd1c13905a
li x8, 0xea69c7ec72bb232b
fmv.d.x f13, x8
li x8, 0x1dd921df70c55dac
fmv.d.x f14, x8
li x8, 0xc2772bb5290d0323
fmv.d.x f15, x8
li x8, 0x79c8b7aa1b00b3f8
fmv.d.x f16, x8
li x8, 0xf31a1fcd305a01e8
fmv.d.x f17, x8
li x8, 0xe3bd72fada2f47e8
fmv.d.x f18, x8
li x8, 0xdbf27b0b1bb471d0
fmv.d.x f19, x8
li x8, 0xc321dd854a02f9b3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1f9aa88e862173fd
sd x10, 0(x9)
li x10, 0x85b378f0493eefc9
sd x10, 8(x9)
li x10, 0x631eaebdc4e06176
sd x10, 16(x9)
li x10, 0xd16c53c4e79af1f2
sd x10, 24(x9)
li x10, 0x7258fc1ffdb66d84
sd x10, 32(x9)
li x10, 0x920de2883448fafd
sd x10, 40(x9)
li x10, 0x4e80e5ce945828c9
sd x10, 48(x9)
li x10, 0xaa40d3743e554a32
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.addiw x20, 12
fsub.d f14, f17, f19, dyn
csrrs x20, fflags, x0
fence.i
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 13(x12)
c.mv x17, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x19, 59
fcvt.d.wu f20, x15
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x13
li x2, 2415919056
c.lwsp x13, 4(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.xor x13, x15
fli.s f14, 0.4375
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x18, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x20, x14, x19
fsub.d f19, f17, f14, dyn
csrrs x15, fflags, x0
srlw x20, x19, x15
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f16, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x18, fflags, x0
c.li x13, -10
csrrwi x19, mtval2, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x10)
li x12, 2415919042
fsd f17, 6(x12)
csrrs x18, fflags, x0
fence.i
fcvt.lu.s x15, f16, dyn
csrrs x18, fflags, x0
c.li x16, 26
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x17
fltq.d x13, f13, f20
csrrs x13, fflags, x0
remu x15, x13, x17
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 16(x11)
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x19
c.addi16sp sp, 16
c.lui x13, 0xfffef
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
fcvt.wu.d x16, f20, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f20, x20
csrrs x18, fflags, x0
fsqrt.d f14, f20, rdn
csrrs x17, fflags, x0
fcvt.d.s f15, f20
csrrs x16, fflags, x0
fmadd.d f13, f14, f14, f16, rup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, rmm
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x15, x13
li x8, 2415919040
c.ld x13, 8(x8)
fence.i
fmv.x.w x15, f18
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f15, f13, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 6(x8)
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, rtz
csrrs x15, fflags, x0
fmaxm.d f14, f16, f20
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fnmsub.s f17, f15, f15, f20, dyn
csrrs x20, fflags, x0
rem x15, x15, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x19, x18
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x16, x15
li x10, 2415919033
lh x14, 4(x10)
fence or, orw
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
fence.i
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 14(x10)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2
csrrw x14, fflags, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f16, 65536.0
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919068
sd x18, 9(x8)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 9(x9)
srl x16, x15, x20
slti x17, x19, -1741
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x17, x19, x13
divuw x15, x18, x17
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x13
li x11, 2415919066
c.sw x13, 0(x11)
fleq.s x20, f18, f17
csrrs x17, fflags, x0
srlw x16, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, rmm # Post data-sensitive cleanup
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
