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
li x13, 0x91895c0238d8e43a
li x14, 0xb714757db5794851
li x15, 0xa9ad57c75080c6a2
li x16, 0x692b4c3c883c631e
li x17, 0xa2b50ac93ef95f2d
li x18, 0x37c0eec9e3f1dca2
li x19, 0x845d2416953bcdb4
li x20, 0x3581639e8fae3e33
li x8, 0xf980a234a104af09
fmv.d.x f13, x8
li x8, 0xd13534815ce6be5c
fmv.d.x f14, x8
li x8, 0x6e5f80880759377d
fmv.d.x f15, x8
li x8, 0x801cd7d740df456d
fmv.d.x f16, x8
li x8, 0xd5431e17c172d22
fmv.d.x f17, x8
li x8, 0x8e71d794fc7e9f1
fmv.d.x f18, x8
li x8, 0x1325b16941aa73d
fmv.d.x f19, x8
li x8, 0xbd172c41911852a4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcc0f41c8789ee5ba
sd x10, 0(x9)
li x10, 0xd591da741f758cde
sd x10, 8(x9)
li x10, 0x37a014ead7761600
sd x10, 16(x9)
li x10, 0x5b891bf97ed2a6c3
sd x10, 24(x9)
li x10, 0x3029c022604c58b
sd x10, 32(x9)
li x10, 0xc1718b4832a051f7
sd x10, 40(x9)
li x10, 0x5d9f23e8214671be
sd x10, 48(x9)
li x10, 0xb282829ac40be2ff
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
fmv.w.x f14, x14
csrrs x19, fflags, x0
c.lui x14, 0x3
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f15, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x12)
li x14, 11
csrrw x15, fflags, x14
c.andi x13, -28
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.d x14, f20, rmm
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x16, x20, -426
fence.i
fsgnjx.d f14, f20, f19
csrrs x19, fflags, x0
fround.d f16, f13, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f16, f16, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.d f13, f17, f13
csrrs x19, fflags, x0
c.ebreak
sraw x17, x18, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x14, f17, f20
csrrs x19, fflags, x0
fence.i
fltq.s x13, f17, f19
csrrs x14, fflags, x0
li x11, 2415919058
sh x17, 0(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
fsgnj.s f16, f14, f16
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 35
fcvt.lu.s x20, f15, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
flt.d x19, f19, f13
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x18, x15
c.sub x15, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3121909572 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3796097524 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x17, 0x19
sllw x17, x19, x16
c.lui x17, 0xfffe5
li x2, 2415919044
c.lwsp x14, 16(sp)
fence.i
li x11, 2415919048
lb x16, 10(x11)
flt.s x16, f19, f14
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x19, x14, 639
li x11, 2415919068
fsd f19, 7(x11)
csrrs x14, fflags, x0
remu x20, x19, x14
li x15, 5356422783597777020
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrs x14, dpc, x15
fmv.x.w x16, f18
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x16, x19, x18
fsgnjx.s f16, f16, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.w.x f18, x13
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x13, x18, x17
c.slli x20, 55
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x14
csrrs x18, fflags, x0
divw x17, x19, x15
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, -197
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x18
srai x19, x13, 45
slliw x14, x20, 11
li x16, -4951569052083425448
csrrc x19, dscratch0, x16
mulh x19, x18, x20
add x18, x20, x13
fleq.d x18, f17, f18
csrrs x15, fflags, x0
fence.i
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x19, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x20
mulhu x15, x15, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x18
csrrs x13, fflags, x0
mul x19, x16, x13
li x10, 2415919056
fsw f13, 3(x10)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, 910
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f18, f19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x16, 38
c.addw x15, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x19
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 4(x10)
fmin.d f18, f19, f20
csrrs x17, fflags, x0
srliw x18, x20, 1
srli x13, x16, 5
fcvt.lu.s x16, f19, dyn
csrrs x18, fflags, x0
fmaxm.d f20, f13, f17
csrrs x15, fflags, x0
fence.i
froundnx.d f15, f16, dyn
csrrs x20, fflags, x0
c.lui x13, 0xfffe1
li x2, 2415919054
c.ldsp x15, 16(sp)
fcvt.d.lu f15, x13, rmm
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x20, x16, 31
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x19, x17, 606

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
