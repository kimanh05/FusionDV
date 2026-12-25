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
li x13, 0xcb1ef4d2194a06cb
li x14, 0x4b9f84f61c14753a
li x15, 0x732017fb322c518
li x16, 0x876ed959be28ba9b
li x17, 0xb901dc2780012311
li x18, 0xee916aa1cbdffbb7
li x19, 0x1dbe8533c994d782
li x20, 0x64138807e5658e1c
li x8, 0x54a2cfddb42bca81
fmv.d.x f13, x8
li x8, 0x1377f7ccc5a46ff4
fmv.d.x f14, x8
li x8, 0x65ae95dd6f4913bb
fmv.d.x f15, x8
li x8, 0x8fc84a7ac2091529
fmv.d.x f16, x8
li x8, 0x68461ed4aecc19f2
fmv.d.x f17, x8
li x8, 0x5361fee382821ab1
fmv.d.x f18, x8
li x8, 0x9557ba3f75051073
fmv.d.x f19, x8
li x8, 0x778eee8b6c0a3d70
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfa23b6a671c94c4b
sd x10, 0(x9)
li x10, 0xbd0b378c29d2810a
sd x10, 8(x9)
li x10, 0x78ab27be769ea897
sd x10, 16(x9)
li x10, 0x1a67b0a0ee84fab2
sd x10, 24(x9)
li x10, 0xc4215c178e833b4
sd x10, 32(x9)
li x10, 0x4c72f6c139f67cbc
sd x10, 40(x9)
li x10, 0x1da85dc9a7381a3c
sd x10, 48(x9)
li x10, 0xe0606adcce988f0d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
flt.d x15, f14, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f14, f13, f16, f19, rup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x20, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f17, f20, f20
csrrs x18, fflags, x0
fence.i
divu x15, x14, x17
divuw x15, x13, x13
fnmsub.d f20, f16, f16, f13, rne
csrrs x15, fflags, x0
fminm.d f16, f20, f19
csrrs x20, fflags, x0
divw x16, x17, x17
c.ebreak
li x19, 10
csrrc x14, mcause, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x20, x17
fence.i
li x9, 2415919067
fld f13, 9(x9)
csrrs x20, fflags, x0
lui x20, 45056
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x16, -16
c.nop
fle.s x18, f14, f18
csrrs x20, fflags, x0
fmax.d f17, f16, f15
csrrs x20, fflags, x0
fround.d f18, f20, rmm
csrrs x15, fflags, x0
c.addi x15, -29
sllw x15, x17, x13
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x18
c.addw x14, x13
csrrci x17, instret, 15
csrrwi x15, mtval2, 30
fnmadd.d f18, f15, f16, f14, rtz
csrrs x13, fflags, x0
fcvt.s.w f19, x18, rdn
csrrs x15, fflags, x0
remw x19, x15, x20
fence.i
fcvt.d.l f15, x13, rmm
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x20, x18
fdiv.s f19, f15, f17, rtz
csrrs x17, fflags, x0
c.srai x14, 16
fdiv.d f19, f20, f15, rne
csrrs x16, fflags, x0
divuw x20, x19, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 30
fle.s x14, f18, f18
csrrs x13, fflags, x0
sltiu x15, x19, -1872
fadd.s f17, f15, f16, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x15, x15, x15
c.addiw x13, 20
li x8, 2415919039
lh x14, 11(x8)
fmaxm.s f20, f18, f19
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x18
fmv.w.x f19, x16
csrrs x16, fflags, x0
fcvt.lu.d x18, f13, rdn
csrrs x18, fflags, x0
c.addw x14, x15
li x8, 2415919032
lw x18, 2(x8)
fsgnjn.s f20, f14, f14
csrrs x14, fflags, x0
li x16, 116
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, fcsr, x16
fence.i
sltu x13, x19, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x15, x16
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 6(x8)
c.addi16sp sp, 16
fence.i
li x10, 2415919053
lwu x20, 14(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
sraiw x19, x16, 29
fence.i
fsgnj.s f17, f16, f17
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x15, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x18, x18, x20
fmadd.s f13, f15, f19, f14, rne
csrrs x15, fflags, x0
fence.i
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 3(x8)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 8(x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f14, f19, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2757135622073755995
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fle.d x13, f15, f14
csrrs x16, fflags, x0
div x15, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
sraiw x17, x16, 20
mul x20, x20, x20
fmsub.s f19, f13, f16, f15, rne
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f15, f19, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.andi x14, 30
c.xor x13, x15
fsub.d f15, f19, f15, rtz
csrrs x16, fflags, x0
fround.s f18, f15, rdn
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 1(x8)
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x12)
fmv.d.x f17, x18
csrrs x19, fflags, x0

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
