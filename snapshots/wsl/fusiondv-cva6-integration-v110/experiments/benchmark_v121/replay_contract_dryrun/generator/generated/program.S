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
li x13, 0x347bd1c9743c1f3c
li x14, 0xf1bef977c26d459a
li x15, 0xee1028289f10ce0b
li x16, 0x806bfe3488dd9d44
li x17, 0xb573f6a58cdaf144
li x18, 0xffb1e61d6b44692f
li x19, 0x135b632f4655af9f
li x20, 0xe79108894255c893
li x8, 0xfecff681c41b8b86
fmv.d.x f13, x8
li x8, 0x497dfc1ace7e622c
fmv.d.x f14, x8
li x8, 0xf6258fca2f48f02b
fmv.d.x f15, x8
li x8, 0x4b5013d37346c83e
fmv.d.x f16, x8
li x8, 0x8520fd79fa891549
fmv.d.x f17, x8
li x8, 0xaff024c7237b750d
fmv.d.x f18, x8
li x8, 0x873970cc1c5d68f0
fmv.d.x f19, x8
li x8, 0x5a0d804185b19406
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4226505b4a28418c
sd x10, 0(x9)
li x10, 0x9d9a412796db8dee
sd x10, 8(x9)
li x10, 0x56d19f720f48eaf8
sd x10, 16(x9)
li x10, 0x2490ac01e9796a36
sd x10, 24(x9)
li x10, 0xee9f2cf36bd450fa
sd x10, 32(x9)
li x10, 0xac21b5ed4502cccb
sd x10, 40(x9)
li x10, 0x6828fba1c0927250
sd x10, 48(x9)
li x10, 0x9acf5816f258b22a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x2, 2415919032
c.swsp x19, 16(sp)
fence.i
fence.i
fle.d x17, f20, f19
csrrs x20, fflags, x0
c.and x14, x15
c.sub x15, x13
divuw x15, x14, x19
li x11, 2415919053
flw f18, 0(x11)
csrrs x13, fflags, x0
c.subw x15, x15
c.slli x17, 55
fmv.w.x f19, x13
csrrs x14, fflags, x0
mulw x18, x19, x19
lui x19, 675840
fadd.s f20, f17, f14, rdn
csrrs x14, fflags, x0
c.mv x17, x18
c.or x14, x14
fcvt.d.lu f13, x17, rmm
csrrs x15, fflags, x0
li x10, 2415919052
lwu x18, 1(x10)
fnmadd.s f20, f13, f20, f15, rdn
csrrs x19, fflags, x0
divw x16, x13, x16
fmadd.s f14, f20, f20, f19, dyn
csrrs x19, fflags, x0
c.addi x13, -2
li x16, 2351835321067539168
csrrc x17, dscratch0, x16
mulh x18, x14, x18
ori x17, x20, 642
li x11, 2415919040
sh x19, 13(x11)
srliw x20, x18, 11
remu x15, x15, x15
fmax.d f15, f15, f18
csrrs x20, fflags, x0
li x2, 2415919068
c.ldsp x18, 0(sp)
fcvt.lu.s x17, f16, dyn
csrrs x19, fflags, x0
fsub.d f20, f19, f13, rmm
csrrs x15, fflags, x0
li x8, 2415919035
lb x20, 8(x8)
fmv.d.x f15, x17
csrrs x15, fflags, x0
fence.i
fcvt.d.wu f20, x17
csrrs x20, fflags, x0
li x11, 2415919044
c.lw x13, 16(x11)
c.lui x13, 0xfffe6
fence.i
fence.i
fli.d f16, 8.0
csrrs x18, fflags, x0
li x11, 2415919036
sh x18, 13(x11)
mulw x15, x16, x14
fmv.x.w x13, f18
csrrs x20, fflags, x0
fminm.d f20, f19, f16
csrrs x15, fflags, x0
fcvt.l.s x17, f14, rne
csrrs x19, fflags, x0
li x8, 2415919054
sd x16, 10(x8)
fmin.d f17, f13, f16
csrrs x19, fflags, x0
fleq.s x13, f20, f19
csrrs x20, fflags, x0
fmaxm.s f14, f13, f19
csrrs x19, fflags, x0
fmv.w.x f17, x19
csrrs x16, fflags, x0
addi x13, x20, -762
csrrci x19, mscratch, 9
feq.s x13, f16, f17
csrrs x13, fflags, x0
li x11, 2415919056
sb x14, 8(x11)
divuw x20, x16, x18
fcvt.wu.s x19, f15, rne
csrrs x13, fflags, x0
mulh x14, x14, x13
fcvt.d.s f17, f20
csrrs x17, fflags, x0
li x8, 2415919059
c.sd x13, 0(x8)
fence.i
fcvt.d.lu f18, x17, rtz
csrrs x19, fflags, x0
xor x18, x17, x20
fsub.d f18, f17, f19, rup
csrrs x18, fflags, x0
fence.i
fence.i
rem x18, x17, x14
li x10, 2415919066
lw x14, 12(x10)
fleq.s x13, f19, f16
csrrs x18, fflags, x0
fence.i
divuw x13, x14, x20
fmin.d f16, f18, f18
csrrs x13, fflags, x0
mulw x20, x16, x16
fround.d f17, f20, rdn
csrrs x15, fflags, x0
csrrwi x20, fcsr, 11
mulw x14, x14, x13
fdiv.d f15, f20, f14, rdn
csrrs x15, fflags, x0
csrrci x15, cycle, 19
fence.i
fcvt.s.wu f19, x16, rup
csrrs x19, fflags, x0
div x14, x15, x15
li x9, 2415919037
c.sw x13, 4(x9)
fadd.d f18, f13, f15, rdn
csrrs x14, fflags, x0
li x8, 2415919050
fsw f19, 1(x8)
csrrs x14, fflags, x0
slli x15, x14, 3
fcvt.lu.s x17, f16, rmm
csrrs x17, fflags, x0
subw x19, x13, x17
sll x17, x20, x19
fround.d f15, f17, dyn
csrrs x15, fflags, x0
c.add x18, x14
fclass.d x15, f14
csrrs x14, fflags, x0
c.addi16sp sp, 16
c.add x20, x14
fsgnjn.s f19, f15, f16
csrrs x16, fflags, x0
flt.s x20, f17, f19
csrrs x19, fflags, x0
fmadd.d f18, f16, f17, f13, rtz
csrrs x17, fflags, x0
fmv.x.w x19, f18
csrrs x20, fflags, x0
fclass.d x17, f16
csrrs x17, fflags, x0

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
