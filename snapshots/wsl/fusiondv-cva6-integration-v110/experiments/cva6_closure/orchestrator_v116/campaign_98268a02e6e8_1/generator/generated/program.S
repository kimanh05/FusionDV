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
li x13, 0xf25aa768559ef38
li x14, 0x9aace039e9a306c6
li x15, 0x2ffaa06f1fe649bc
li x16, 0xccb1d845ee01c10e
li x17, 0x2821e1f15b1f457f
li x18, 0xc8dd88093a1db7cf
li x19, 0xd9f2123e18dd94c3
li x20, 0xae88044346b197ef
li x8, 0x4716b2461e66598a
fmv.d.x f13, x8
li x8, 0x245cee0e71088f30
fmv.d.x f14, x8
li x8, 0x684a93182632be81
fmv.d.x f15, x8
li x8, 0xac662b4551086e68
fmv.d.x f16, x8
li x8, 0x151c753b59df743a
fmv.d.x f17, x8
li x8, 0x49f83834c34c0c1b
fmv.d.x f18, x8
li x8, 0xc4b1eb483ee16a41
fmv.d.x f19, x8
li x8, 0x206147ba02c19bd6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2abe16c1f5e6d8b3
sd x10, 0(x9)
li x10, 0x735cd731f015ba05
sd x10, 8(x9)
li x10, 0xd52c7309313ea54f
sd x10, 16(x9)
li x10, 0xd6efed297a551c13
sd x10, 24(x9)
li x10, 0xb8dea16a9a3bf91b
sd x10, 32(x9)
li x10, 0xcb5c80689082fadf
sd x10, 40(x9)
li x10, 0x451fc4deeffa065c
sd x10, 48(x9)
li x10, 0xc009a652025449cb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
fence.i
fcvt.wu.d x16, f15, rmm
csrrs x18, fflags, x0
li x12, 2415919038
c.sw x13, 12(x12)
li x8, 2415919063
c.lw x13, 8(x8)
c.andi x14, -10
sub x15, x16, x20
li x2, 2415919048
c.swsp x19, 4(sp)
c.srai x13, 40
mulw x13, x17, x20
divu x18, x15, x15
and x20, x14, x16
remuw x18, x20, x16
remu x19, x19, x13
c.nop
remu x20, x16, x14
li x11, 2415919060
lwu x19, 1(x11)
fminm.d f13, f15, f15
csrrs x14, fflags, x0
addi x15, x20, 1961
mulhu x14, x17, x13
csrrwi x15, fcsr, 12
fence.i
li x9, 2415919044
sd x18, 9(x9)
or x15, x19, x16
feq.s x14, f17, f15
csrrs x19, fflags, x0
fence.i
slti x16, x20, 1328
fcvt.d.w f16, x14
csrrs x19, fflags, x0
fence.i
xor x18, x14, x16
fsgnjn.d f19, f14, f16
csrrs x13, fflags, x0
fminm.s f15, f16, f16
csrrs x14, fflags, x0
c.li x17, -24
fmin.d f16, f20, f13
csrrs x15, fflags, x0
c.addi x14, -13
csrrwi x15, fcsr, 16
remu x14, x13, x19
fcvt.lu.d x14, f18, dyn
csrrs x20, fflags, x0
fence.i
c.nop
slti x15, x20, -1113
fsqrt.d f19, f14, rup
csrrs x18, fflags, x0
xori x19, x16, 452
fcvt.l.d x13, f18, rne
csrrs x20, fflags, x0
fclass.s x18, f15
csrrs x19, fflags, x0
fcvt.d.wu f15, x13
csrrs x13, fflags, x0
fcvt.d.s f15, f16
csrrs x13, fflags, x0
fcvt.s.lu f18, x14, rdn
csrrs x13, fflags, x0
fminm.d f16, f18, f17
csrrs x16, fflags, x0
addiw x14, x19, -1518
csrrwi x13, cycle, 5
li x12, 2415919068
c.lw x14, 4(x12)
li x15, 7968222596437322789
csrrs x19, dscratch0, x15
fence.i
c.add x14, x19
fence.i
fmax.s f17, f14, f17
csrrs x19, fflags, x0
remuw x18, x16, x16
fsgnj.s f18, f13, f19
csrrs x16, fflags, x0
c.lui x15, 0xf
fmv.d.x f17, x13
csrrs x13, fflags, x0
c.srai x15, 35
fsgnjn.s f20, f18, f17
csrrs x18, fflags, x0
li x12, 2415919064
fld f16, 6(x12)
csrrs x20, fflags, x0
fround.s f20, f17, rmm
csrrs x14, fflags, x0
subw x19, x15, x13
fence.tso
mulhsu x19, x17, x15
mulw x16, x20, x20
mulhu x13, x15, x15
c.li x17, -28
froundnx.s f14, f19, rup
csrrs x16, fflags, x0
fmv.w.x f18, x14
csrrs x14, fflags, x0
c.slli x17, 26
fnmadd.s f17, f13, f14, f20, dyn
csrrs x16, fflags, x0
li x8, 2415919063
fsw f20, 12(x8)
csrrs x20, fflags, x0
fsqrt.s f14, f16, rmm
csrrs x17, fflags, x0
fence.i
fence.i
addiw x15, x18, -1437
c.and x15, x14
fcvt.w.s x14, f17, rup
csrrs x14, fflags, x0
fcvt.s.w f19, x14, dyn
csrrs x13, fflags, x0
sraiw x16, x19, 5
fsqrt.d f17, f13, dyn
csrrs x14, fflags, x0
froundnx.d f14, f20, dyn
csrrs x13, fflags, x0
li x2, 2415919071
c.sdsp x14, 8(sp)
fle.s x17, f13, f16
csrrs x20, fflags, x0
fmv.d.x f18, x20
csrrs x16, fflags, x0
srai x14, x13, 21
c.add x20, x19
divw x19, x17, x20
fnmsub.s f17, f17, f16, f18, rne
csrrs x13, fflags, x0
feq.d x17, f19, f13
csrrs x14, fflags, x0
fsub.s f14, f14, f17, dyn
csrrs x18, fflags, x0
fdiv.d f19, f19, f16, rup
csrrs x14, fflags, x0
c.andi x13, -15
divuw x15, x20, x17
fsub.s f19, f20, f15, rne
csrrs x20, fflags, x0
c.addw x15, x14
fmv.x.d x15, f17
csrrs x15, fflags, x0
fcvt.d.w f18, x19
csrrs x16, fflags, x0
fcvt.lu.s x13, f15, rtz
csrrs x16, fflags, x0
li x11, 2415919040
sh x18, 9(x11)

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
