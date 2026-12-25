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
li x13, 0x116b04e54adac13a
li x14, 0xe0222b9493a4ebbe
li x15, 0x9acc7366acb36c75
li x16, 0x9334e76d609b93fd
li x17, 0x91c5510a47856ae8
li x18, 0xb63ae6fee5a6d6db
li x19, 0x6ab08374101489dd
li x20, 0x59181a03bc65d57
li x8, 0x70bcda0f54aae5b3
fmv.d.x f13, x8
li x8, 0x99efb35f60b56005
fmv.d.x f14, x8
li x8, 0x828a571e9e4d2088
fmv.d.x f15, x8
li x8, 0xda01c5028b3fdb00
fmv.d.x f16, x8
li x8, 0x58bf6e751cbda7c7
fmv.d.x f17, x8
li x8, 0x316758eea9bb6348
fmv.d.x f18, x8
li x8, 0x6c280d25d346fff8
fmv.d.x f19, x8
li x8, 0x602b92dd1e6aa485
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x327a2d8aefaf1c0e
sd x10, 0(x9)
li x10, 0x4e89bdb8aabd1514
sd x10, 8(x9)
li x10, 0x57e1c19a9f9d4a69
sd x10, 16(x9)
li x10, 0xb746ca7b3c152435
sd x10, 24(x9)
li x10, 0xcd8d4ca3fae93cb2
sd x10, 32(x9)
li x10, 0x856a85d49f5b2346
sd x10, 40(x9)
li x10, 0x4ff9ee8df015a914
sd x10, 48(x9)
li x10, 0x9614500a7f408ef0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
mulh x20, x19, x14
ori x15, x14, 1726
ori x13, x20, 1446
slliw x18, x17, 3
li x2, 2415919036
c.sdsp x13, 16(sp)
fleq.d x19, f13, f18
csrrs x18, fflags, x0
fcvt.d.s f17, f18
csrrs x14, fflags, x0
slti x18, x18, -756
mulhu x16, x14, x15
addiw x20, x15, -1402
flt.d x18, f15, f13
csrrs x13, fflags, x0
froundnx.d f14, f15, rtz
csrrs x16, fflags, x0
fcvt.s.lu f20, x19, dyn
csrrs x14, fflags, x0
div x16, x17, x17
fmadd.s f13, f15, f17, f19, rne
csrrs x16, fflags, x0
fence.i
remw x14, x16, x14
li x10, 2415919038
fld f15, 2(x10)
csrrs x16, fflags, x0
c.addw x14, x13
csrrwi x18, dscratch1, 0
fadd.s f18, f15, f18, rup
csrrs x19, fflags, x0
fence.i
fmv.x.w x18, f20
csrrs x18, fflags, x0
li x2, 2415919037
c.lwsp x20, 4(sp)
fence.i
fence.i
rem x15, x18, x13
fdiv.d f14, f15, f15, rtz
csrrs x13, fflags, x0
mulhu x13, x20, x13
li x2, 2415919038
c.sdsp x14, 16(sp)
fleq.d x14, f17, f14
csrrs x15, fflags, x0
fsgnj.d f13, f17, f16
csrrs x14, fflags, x0
subw x20, x17, x14
mul x19, x14, x17
sltu x13, x13, x20
c.addw x14, x15
fsqrt.s f18, f20, rup
csrrs x15, fflags, x0
divw x19, x14, x20
fence.i
fleq.d x20, f20, f15
csrrs x17, fflags, x0
fdiv.s f19, f17, f16, dyn
csrrs x16, fflags, x0
sltu x19, x18, x15
fence io, rw
fnmsub.d f17, f13, f19, f20, rne
csrrs x13, fflags, x0
fnmadd.s f13, f16, f15, f19, rdn
csrrs x17, fflags, x0
fli.s f15, 0.875
csrrs x18, fflags, x0
fence.i
fcvt.d.l f20, x19, dyn
csrrs x15, fflags, x0
li x10, 2415919047
lb x14, 12(x10)
mul x18, x16, x18
fdiv.d f17, f18, f18, rdn
csrrs x19, fflags, x0
fcvt.w.s x17, f16, rdn
csrrs x15, fflags, x0
fence.i
fle.d x16, f16, f16
csrrs x17, fflags, x0
c.addiw x19, -26
fsgnjx.d f15, f13, f16
csrrs x14, fflags, x0
fcvt.s.d f16, f14, dyn
csrrs x15, fflags, x0
add x16, x13, x15
srl x18, x13, x14
divw x17, x20, x16
c.or x15, x14
slli x16, x17, 2
li x2, 2415919033
c.swsp x16, 16(sp)
fle.d x19, f13, f17
csrrs x13, fflags, x0
fence.i
fltq.s x17, f19, f19
csrrs x18, fflags, x0
c.addi x19, 6
fmv.x.w x20, f16
csrrs x19, fflags, x0
c.ebreak
li x12, 2415919039
flw f20, 14(x12)
csrrs x18, fflags, x0
sraiw x15, x13, 9
li x10, 2415919068
c.ld x13, 8(x10)
fcvt.lu.s x18, f18, dyn
csrrs x17, fflags, x0
c.addi16sp sp, 16
fadd.s f19, f17, f15, rdn
csrrs x17, fflags, x0
li x2, 2415919035
c.swsp x16, 8(sp)
fadd.s f13, f20, f20, dyn
csrrs x17, fflags, x0
fmaxm.s f20, f14, f18
csrrs x20, fflags, x0
li x12, 2415919032
lhu x20, 9(x12)
fcvt.l.s x14, f20, rup
csrrs x19, fflags, x0
c.addw x13, x13
froundnx.s f14, f20, dyn
csrrs x16, fflags, x0
li x17, -9223372036854775808
csrrc x15, mcause, x17
mulh x18, x14, x20
li x17, 8779606261656026316
csrrc x14, dpc, x17
fcvt.d.wu f15, x15
csrrs x19, fflags, x0
fsgnjx.d f18, f19, f18
csrrs x19, fflags, x0
fleq.d x17, f18, f15
csrrs x20, fflags, x0
mulh x17, x18, x15
andi x17, x20, -66
c.subw x14, x13
fcvt.s.lu f18, x18, rne
csrrs x16, fflags, x0
fence.i
c.addi x15, -17
flt.d x13, f20, f16
csrrs x20, fflags, x0
fence.i
c.or x15, x13
csrrsi x19, dpc, 13
divw x14, x19, x20
li x2, 2415919047
c.sdsp x13, 16(sp)
fmin.s f20, f13, f17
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
