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
li x13, 0x2309e73dd1e0e671
li x14, 0xffde9de0ee6f0b93
li x15, 0x6f64a812b396d095
li x16, 0xb9b710ed66317834
li x17, 0x7ccb3521e8bef4d6
li x18, 0x2fe16c282bd1ff64
li x19, 0xe72286f6e4bd6b94
li x20, 0x5b352be019eac68
li x8, 0x90cdc9c5ab79f016
fmv.d.x f13, x8
li x8, 0xcd9940db2b92a0aa
fmv.d.x f14, x8
li x8, 0xe31895b704ecffd8
fmv.d.x f15, x8
li x8, 0xe60fd4d003699d6d
fmv.d.x f16, x8
li x8, 0xa9471d5795887fe5
fmv.d.x f17, x8
li x8, 0x40d26cce7e64edca
fmv.d.x f18, x8
li x8, 0x14d3eb6d584463fb
fmv.d.x f19, x8
li x8, 0xd8b590d1acbe84b5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x927fbe583e862989
sd x10, 0(x9)
li x10, 0x74d7a85b8ac5be5d
sd x10, 8(x9)
li x10, 0x87a0408f980770a9
sd x10, 16(x9)
li x10, 0x55b410d77ef07493
sd x10, 24(x9)
li x10, 0x611fffb8824873ac
sd x10, 32(x9)
li x10, 0x7dcba19903c5dfa5
sd x10, 40(x9)
li x10, 0x5f741a4eb44404d
sd x10, 48(x9)
li x10, 0xd77b96a37c7a1f0f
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
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.s f13, f14, f15, rmm
csrrs x14, fflags, x0
fcvt.s.l f16, x14, rmm
csrrs x14, fflags, x0
fence.i
c.add x14, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, 1951
c.add x15, x17
fence.i
remw x20, x15, x13
fcvt.d.wu f15, x18
csrrs x13, fflags, x0
c.nop
li x12, 2415919047
lh x19, 13(x12)
fsqrt.s f17, f20, rup
csrrs x20, fflags, x0
c.subw x14, x15
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x15, x16, -580
div x14, x14, x13
fcvt.d.lu f16, x19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.s x15, f16, dyn
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 7(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f19, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmv.w.x f17, x19
csrrs x18, fflags, x0
c.addiw x14, -22
addi x18, x19, -497
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x15
mul x17, x17, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x20, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
xori x14, x18, -640
mul x17, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
xori x17, x20, 1551
li x9, 2415919050
fsw f14, 9(x9)
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 11
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
or x18, x13, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, rne
csrrs x15, fflags, x0
fleq.s x15, f16, f16
csrrs x17, fflags, x0
csrrwi x15, fflags, 18
fmv.x.d x16, f15
csrrs x14, fflags, x0
li x8, 2415919066
sh x13, 16(x8)
divu x13, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f18, f20, f18
csrrs x17, fflags, x0
fround.d f17, f17, dyn
csrrs x15, fflags, x0
fleq.d x17, f17, f19
csrrs x19, fflags, x0
sra x15, x18, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x17, x14, x18
li x10, 2415919053
sd x20, 2(x10)
li x18, -1992021999867571962
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x20, dscratch0, x18
fence.i
li x10, 2415919044
sh x18, 15(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 56
mulw x15, x13, x18
mul x17, x18, x16
li x12, 2415919048
c.sw x14, 12(x12)
fence.i
c.sub x15, x15
fence.i
fsgnjx.s f15, f13, f13
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x19, -3
fsgnjn.s f14, f13, f17
csrrs x13, fflags, x0
fcvt.s.w f15, x13, rtz
csrrs x13, fflags, x0
srl x13, x13, x14
fcvt.s.w f18, x20, rup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6406234686157322066 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x13, x17
froundnx.d f19, f16, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.wu f15, x14, dyn
csrrs x13, fflags, x0
fmaxm.d f15, f13, f20
csrrs x19, fflags, x0
li x2, 2415919042
c.sdsp x14, 16(sp)
li x20, -8050318148630862881
csrrw x20, dscratch1, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x14, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
rem x17, x16, x16
froundnx.d f14, f17, rmm
csrrs x19, fflags, x0
fleq.s x18, f13, f14
csrrs x14, fflags, x0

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
