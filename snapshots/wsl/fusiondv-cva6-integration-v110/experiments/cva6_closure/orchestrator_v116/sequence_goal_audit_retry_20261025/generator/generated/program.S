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
li x13, 0x8f6a005015133081
li x14, 0xc19e89ef8e9b4b53
li x15, 0xa434e46ecbf1a3c5
li x16, 0x52198a5464488c8f
li x17, 0xe4f282cf816c07eb
li x18, 0x7df4730c047f9a1a
li x19, 0x109f89b2e8df3eaf
li x20, 0x1ef3b5bcc4e730c9
li x8, 0xa54cf8832c367458
fmv.d.x f13, x8
li x8, 0x4b57109e66872fa5
fmv.d.x f14, x8
li x8, 0xc4f65f9e0c786483
fmv.d.x f15, x8
li x8, 0xe91d0a3fbc37f68
fmv.d.x f16, x8
li x8, 0xf23a89ee1f891b58
fmv.d.x f17, x8
li x8, 0xce32909a3c1d965d
fmv.d.x f18, x8
li x8, 0x9a495b7fe538176f
fmv.d.x f19, x8
li x8, 0x5f3b11a93dad870a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd972c6fdceecc465
sd x10, 0(x9)
li x10, 0xe0ce9c42ef99aaa1
sd x10, 8(x9)
li x10, 0x6104fdbd30a172e
sd x10, 16(x9)
li x10, 0x1f4081a75d884de5
sd x10, 24(x9)
li x10, 0x39da6c50315c395a
sd x10, 32(x9)
li x10, 0xfbaacd2498730b93
sd x10, 40(x9)
li x10, 0xdd9734265cb564ef
sd x10, 48(x9)
li x10, 0x8b6573c6013dd16
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
divu x13, x14, x20
div x18, x16, x16
froundnx.s f17, f15, dyn
csrrs x13, fflags, x0
add x15, x20, x13
fmax.d f15, f14, f16
csrrs x14, fflags, x0
fcvt.wu.s x17, f17, rmm
csrrs x16, fflags, x0
fence.i
fsgnj.d f13, f19, f17
csrrs x14, fflags, x0
fence.i
c.andi x13, 14
mulh x14, x13, x13
fcvt.wu.s x13, f20, rup
csrrs x16, fflags, x0
sltu x18, x15, x18
divuw x16, x16, x18
remw x13, x20, x17
fleq.s x15, f15, f14
csrrs x15, fflags, x0
fcvt.lu.s x20, f20, rdn
csrrs x20, fflags, x0
fence.i
froundnx.d f18, f15, dyn
csrrs x14, fflags, x0
mulh x20, x19, x17
li x10, 2415919043
c.sd x13, 16(x10)
fleq.s x13, f20, f16
csrrs x15, fflags, x0
fnmadd.s f17, f19, f18, f16, dyn
csrrs x19, fflags, x0
add x16, x15, x17
slli x20, x18, 15
fcvt.lu.s x15, f16, rne
csrrs x17, fflags, x0
c.srli x13, 26
feq.s x18, f16, f14
csrrs x18, fflags, x0
li x20, 1517292849607423608
csrrs x14, dpc, x20
remu x19, x13, x14
li x2, 2415919070
c.ldsp x13, 8(sp)
c.xor x15, x14
fmin.s f15, f14, f14
csrrs x13, fflags, x0
sllw x20, x15, x17
fence.i
li x11, 2415919068
c.sw x15, 0(x11)
fcvt.d.l f20, x14, rmm
csrrs x17, fflags, x0
fleq.d x13, f13, f16
csrrs x18, fflags, x0
mulw x16, x18, x17
fsgnjn.d f20, f16, f20
csrrs x15, fflags, x0
fcvt.lu.s x15, f18, rmm
csrrs x20, fflags, x0
fence.i
c.addi16sp sp, 16
divuw x19, x17, x16
c.slli x15, 28
mulhsu x18, x19, x18
li x10, 2415919044
fld f18, 9(x10)
csrrs x13, fflags, x0
rem x20, x15, x18
c.addi16sp sp, 16
li x19, -2920393874382490943
csrrc x16, mscratch, x19
fclass.s x13, f15
csrrs x13, fflags, x0
fmul.d f18, f17, f20, rup
csrrs x14, fflags, x0
ori x18, x14, 1825
c.and x13, x13
fle.d x14, f14, f16
csrrs x19, fflags, x0
fmv.x.d x16, f16
csrrs x14, fflags, x0
fence.i
subw x15, x18, x17
fence.i
c.add x19, x18
addw x13, x16, x18
fdiv.s f13, f14, f18, rdn
csrrs x13, fflags, x0
c.addw x14, x13
fcvt.s.w f16, x16, rtz
csrrs x14, fflags, x0
fadd.s f17, f16, f15, rdn
csrrs x15, fflags, x0
mulh x17, x13, x15
fmadd.d f20, f17, f15, f20, dyn
csrrs x13, fflags, x0
fcvt.d.s f18, f16
csrrs x20, fflags, x0
fadd.d f18, f19, f13, rtz
csrrs x16, fflags, x0
fence.i
li x12, 2415919069
sw x14, 11(x12)
fround.d f14, f17, dyn
csrrs x16, fflags, x0
fcvt.d.w f20, x17
csrrs x15, fflags, x0
slti x16, x18, 1136
fence.i
slt x15, x13, x18
subw x20, x17, x15
c.slli x16, 52
c.addw x15, x13
c.add x14, x16
c.addw x15, x13
fmin.d f16, f16, f20
csrrs x20, fflags, x0
li x8, 2415919038
lb x19, 14(x8)
fcvt.l.s x17, f20, dyn
csrrs x16, fflags, x0
fmsub.s f16, f18, f18, f17, rtz
csrrs x20, fflags, x0
c.and x14, x14
fence.i
fence.tso
rem x19, x14, x19
fcvt.d.l f20, x15, rdn
csrrs x14, fflags, x0
fli.s f19, 0x1.0p-3
csrrs x13, fflags, x0
li x12, 2415919047
c.sw x14, 0(x12)
flt.s x17, f19, f20
csrrs x20, fflags, x0
fsgnjx.d f13, f17, f16
csrrs x17, fflags, x0
froundnx.s f20, f19, rup
csrrs x15, fflags, x0
fcvt.d.wu f20, x16
csrrs x14, fflags, x0
feq.d x14, f18, f20
csrrs x17, fflags, x0
li x15, -6276097475857166344
csrrw x16, mtval2, x15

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
