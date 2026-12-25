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
li x13, 0xd06cf648f97133f9
li x14, 0xe99292a1e65c5149
li x15, 0xf2a69ab27363cfd0
li x16, 0xfa588cc592cd4bcd
li x17, 0xc7a817d91d835434
li x18, 0xfb109a73ed0ebeae
li x19, 0xa8bdebba645a588b
li x20, 0xf4e68b1127e9f566
li x8, 0xc1d5ec366f85918a
fmv.d.x f13, x8
li x8, 0x9eb85209974104c
fmv.d.x f14, x8
li x8, 0x15e28abe534774ac
fmv.d.x f15, x8
li x8, 0x59fcb96e375344c7
fmv.d.x f16, x8
li x8, 0x694c70fba351ff75
fmv.d.x f17, x8
li x8, 0xa2efc61dc925112d
fmv.d.x f18, x8
li x8, 0xbe535e2f656198ca
fmv.d.x f19, x8
li x8, 0x5b266413260c74ca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x24c0271f3e461745
sd x10, 0(x9)
li x10, 0x8e0574177ea12548
sd x10, 8(x9)
li x10, 0x9d7ba2a6f128d408
sd x10, 16(x9)
li x10, 0x74be1eadcd192fd0
sd x10, 24(x9)
li x10, 0x19a5b09b93e65ba8
sd x10, 32(x9)
li x10, 0x989abc581d63da44
sd x10, 40(x9)
li x10, 0xc8ff80888703b608
sd x10, 48(x9)
li x10, 0x1e4609f99ecf2743
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.xor x15, x14
fmaxm.d f19, f14, f19
csrrs x15, fflags, x0
c.lui x14, 0x19
mulhu x17, x16, x20
li x10, 2415919062
flw f15, 1(x10)
csrrs x16, fflags, x0
fcvt.wu.s x19, f18, dyn
csrrs x19, fflags, x0
fsgnjx.s f17, f14, f14
csrrs x19, fflags, x0
fence.i
li x11, 2415919065
c.lw x15, 0(x11)
froundnx.d f16, f16, rdn
csrrs x20, fflags, x0
fle.d x20, f16, f14
csrrs x16, fflags, x0
c.srli x15, 52
fcvt.wu.s x16, f15, dyn
csrrs x19, fflags, x0
fcvt.lu.s x16, f19, rtz
csrrs x16, fflags, x0
li x13, -1001767732912415731
csrrc x19, dscratch0, x13
fence.i
c.subw x14, x15
feq.d x20, f16, f16
csrrs x14, fflags, x0
fcvt.lu.d x13, f17, dyn
csrrs x17, fflags, x0
c.lui x13, 0xffff1
srliw x15, x20, 10
fcvt.d.lu f16, x19, dyn
csrrs x19, fflags, x0
remuw x16, x17, x13
c.srai x15, 12
sllw x17, x14, x18
fle.d x14, f18, f20
csrrs x15, fflags, x0
mulhsu x14, x16, x16
fltq.d x17, f14, f19
csrrs x15, fflags, x0
divw x17, x20, x13
div x13, x17, x19
fmsub.d f20, f15, f18, f16, rtz
csrrs x18, fflags, x0
li x20, -288499969353536591
csrrs x18, cycle, x20
fadd.d f14, f20, f14, rmm
csrrs x19, fflags, x0
fence.i
slt x20, x17, x18
fltq.s x18, f17, f17
csrrs x13, fflags, x0
fence.i
froundnx.s f20, f14, rne
csrrs x15, fflags, x0
fmv.x.w x18, f13
csrrs x15, fflags, x0
sll x16, x18, x20
froundnx.d f13, f19, dyn
csrrs x15, fflags, x0
ori x14, x19, 1329
fclass.s x15, f17
csrrs x19, fflags, x0
li x11, 2415919068
c.sd x13, 16(x11)
li x11, 2415919059
lb x19, 1(x11)
fmadd.s f16, f14, f18, f16, rne
csrrs x20, fflags, x0
c.add x15, x13
c.li x19, 7
li x11, 2415919036
sb x19, 4(x11)
fence.i
c.xor x14, x14
fsgnjx.s f16, f16, f16
csrrs x20, fflags, x0
fence.i
srlw x18, x14, x15
fltq.d x13, f13, f19
csrrs x14, fflags, x0
fadd.d f17, f20, f14, dyn
csrrs x19, fflags, x0
mulh x20, x15, x18
fmin.d f14, f16, f13
csrrs x16, fflags, x0
fcvt.s.l f19, x13, dyn
csrrs x17, fflags, x0
froundnx.s f18, f14, dyn
csrrs x17, fflags, x0
froundnx.d f17, f16, rdn
csrrs x19, fflags, x0
remw x15, x14, x16
srli x16, x18, 41
div x18, x13, x18
fcvt.wu.s x17, f20, rmm
csrrs x16, fflags, x0
fli.s f13, 2.0
csrrs x15, fflags, x0
mulhu x16, x14, x20
sll x14, x13, x14
c.srli x15, 37
fmadd.d f18, f14, f17, f20, dyn
csrrs x17, fflags, x0
li x11, 2415919033
sb x18, 14(x11)
li x2, 2415919071
c.swsp x15, 16(sp)
addiw x18, x18, 1942
fnmsub.s f15, f19, f19, f20, rtz
csrrs x15, fflags, x0
mulh x16, x20, x18
divu x16, x18, x13
sllw x13, x13, x17
li x10, 2415919072
ld x15, 8(x10)
froundnx.s f20, f19, dyn
csrrs x13, fflags, x0
fleq.s x16, f19, f16
csrrs x20, fflags, x0
fsqrt.s f14, f18, rmm
csrrs x20, fflags, x0
slti x16, x16, -1347
fence.i
csrrsi x18, mscratch, 5
remw x16, x14, x13
fcvt.wu.d x17, f19, rne
csrrs x15, fflags, x0
fnmsub.s f20, f14, f14, f16, dyn
csrrs x17, fflags, x0
fleq.d x16, f15, f13
csrrs x13, fflags, x0
li x9, 2415919067
c.sd x13, 0(x9)
ori x13, x13, -1346
fcvtmod.w.d x19, f18, rtz
csrrs x18, fflags, x0
slt x19, x13, x15
c.ebreak
fence.i
fence.i
remw x15, x17, x15
li x9, 2415919068
fsd f13, 3(x9)
csrrs x18, fflags, x0
fence.i
c.li x18, 30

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
