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
li x13, 0xfc32599aa697db99
li x14, 0x69ad03878430b86f
li x15, 0xa1af07033b8da4fa
li x16, 0xdc7765a08fc280b6
li x17, 0x842b6ca031766248
li x18, 0xdf6c9654b336df1a
li x19, 0xf622de5a0d6f0adc
li x20, 0x23f0ff03eb687ee1
li x8, 0x6f4ed967c1dd1e04
fmv.d.x f13, x8
li x8, 0xd633bcf6be0bbb60
fmv.d.x f14, x8
li x8, 0x847acfc746dcd64b
fmv.d.x f15, x8
li x8, 0x1c060b6f46726655
fmv.d.x f16, x8
li x8, 0x47db1bed082f875f
fmv.d.x f17, x8
li x8, 0xe51396385f935310
fmv.d.x f18, x8
li x8, 0x3eac2f1e4b28a4fb
fmv.d.x f19, x8
li x8, 0x5b5b408d7f9b4251
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x16bb4fe7d399b578
sd x10, 0(x9)
li x10, 0x9646f1672b4e502b
sd x10, 8(x9)
li x10, 0xe569a7bd565e1619
sd x10, 16(x9)
li x10, 0x9989e55c52455971
sd x10, 24(x9)
li x10, 0x160c887e35b35b7f
sd x10, 32(x9)
li x10, 0xbc6508c70b99db7d
sd x10, 40(x9)
li x10, 0xf203ee831f62779f
sd x10, 48(x9)
li x10, 0xfd901746a57c7fe4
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
c.li x14, -18
fltq.s x16, f18, f13
csrrs x19, fflags, x0
fsub.s f14, f14, f15, dyn
csrrs x16, fflags, x0
c.subw x14, x15
li x9, 2415919059
lw x18, 14(x9)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x17, x13
fmaxm.s f20, f19, f19
csrrs x20, fflags, x0
sltiu x18, x20, -1903
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x19, x17
c.srli x14, 15
li x12, 2415919041
lh x18, 7(x12)
fle.d x17, f13, f20
csrrs x17, fflags, x0
fcvt.lu.d x14, f18, rup
csrrs x20, fflags, x0
fmin.d f15, f19, f19
csrrs x13, fflags, x0
csrrci x14, fflags, 25
fence iow, r
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 9(x11)
csrrs x16, fflags, x0
remuw x19, x17, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x14, x15
fleq.s x17, f15, f18
csrrs x16, fflags, x0
froundnx.s f17, f19, dyn
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, rne
csrrs x19, fflags, x0
slliw x16, x20, 4
mulhu x20, x15, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x17, x15
li x11, 2415919053
lh x19, 9(x11)
li x17, 6754289967229768349
csrrw x20, dscratch1, x17
c.subw x15, x15
c.nop
fdiv.s f15, f15, f17, rmm
csrrs x16, fflags, x0
fmaxm.d f18, f17, f19
csrrs x17, fflags, x0
lui x16, 577536
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 31
fleq.d x16, f17, f15
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -7042391567387620776
csrrc x19, mtval, x18
fence.i
fround.s f19, f17, rmm
csrrs x17, fflags, x0
divuw x20, x18, x20
c.addi x14, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x14, fflags, 7
fmax.s f18, f16, f15
csrrs x13, fflags, x0
fence.i
froundnx.d f17, f17, rup
csrrs x13, fflags, x0
fle.s x19, f18, f15
csrrs x18, fflags, x0
c.add x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
c.nop
sll x20, x15, x19
fnmsub.s f20, f17, f19, f16, dyn
csrrs x20, fflags, x0
fmv.d.x f14, x19
csrrs x18, fflags, x0
fcvt.w.s x17, f20, dyn
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srai x18, x15, 13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x19, f19, rne
csrrs x16, fflags, x0
remu x14, x18, x19
fsgnjx.s f16, f17, f16
csrrs x14, fflags, x0
fdiv.d f14, f20, f20, rmm
csrrs x14, fflags, x0
fmadd.d f19, f18, f19, f14, rne
csrrs x16, fflags, x0
sraiw x15, x13, 17
rem x14, x16, x17
fence.i
srai x17, x19, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
addw x17, x20, x20
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 4
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x13, f16, dyn
csrrs x18, fflags, x0
fmsub.d f18, f20, f16, f18, dyn
csrrs x19, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 10(x12)
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x15, x13
li x10, 2415919048
sh x19, 1(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x15, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
sra x15, x17, x16
remuw x19, x13, x17
fcvt.lu.d x14, f20, rmm
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
add x15, x19, x20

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
