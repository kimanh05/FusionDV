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
li x13, 0x7411ebc0dfd0bed2
li x14, 0x156daebe89db712b
li x15, 0xebb14c3a1460f4a0
li x16, 0x5c5028ea575fd89b
li x17, 0xc4061f84636b5d66
li x18, 0x83bc2268ec1acc63
li x19, 0x214987e20b9e074
li x20, 0xc1e12d20daa8ddc2
li x8, 0xe2a153dd32ff780a
fmv.d.x f13, x8
li x8, 0x467b4251d3f26ec7
fmv.d.x f14, x8
li x8, 0xff00b79fcad48305
fmv.d.x f15, x8
li x8, 0x39f97393b9beb162
fmv.d.x f16, x8
li x8, 0x92af3d59cd32aceb
fmv.d.x f17, x8
li x8, 0xfb0e850912c8153f
fmv.d.x f18, x8
li x8, 0x6fd126674f3540d9
fmv.d.x f19, x8
li x8, 0x60e229e489382a52
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x936020e22430fe77
sd x10, 0(x9)
li x10, 0x1efdcb4ac9d885c5
sd x10, 8(x9)
li x10, 0xecce1fd2665dcf7e
sd x10, 16(x9)
li x10, 0x530b9ae245c4862c
sd x10, 24(x9)
li x10, 0x7257da5803af0bd9
sd x10, 32(x9)
li x10, 0xdab49f45d65d88a5
sd x10, 40(x9)
li x10, 0x10ba7dd6ec9de2b3
sd x10, 48(x9)
li x10, 0xd9c5cd0602bd67da
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.sub x15, x14
fnmadd.d f17, f20, f14, f20, rtz
csrrs x17, fflags, x0
li x2, 2415919054
c.lwsp x17, 12(sp)
li x9, 2415919069
flw f18, 5(x9)
csrrs x15, fflags, x0
fence.i
srli x14, x14, 41
li x9, 2415919048
c.sd x14, 8(x9)
add x20, x17, x17
fcvt.s.w f14, x18, rup
csrrs x13, fflags, x0
fsub.d f14, f15, f15, rtz
csrrs x20, fflags, x0
fcvt.l.d x19, f16, rmm
csrrs x18, fflags, x0
fence.i
sltiu x18, x18, -2034
li x10, 2415919045
c.lw x13, 8(x10)
slliw x18, x13, 12
slti x20, x20, -927
fli.d f14, 0.5
csrrs x16, fflags, x0
fle.s x19, f19, f18
csrrs x19, fflags, x0
fnmsub.d f13, f19, f14, f16, dyn
csrrs x14, fflags, x0
csrrci x13, fcsr, 13
li x2, 2415919048
c.sdsp x13, 8(sp)
fmul.s f14, f16, f15, rdn
csrrs x18, fflags, x0
fmul.s f14, f16, f20, rtz
csrrs x13, fflags, x0
csrrwi x19, instret, 3
li x12, 2415919062
lb x17, 6(x12)
divu x20, x20, x16
li x10, 2415919051
sh x13, 11(x10)
fround.d f14, f14, dyn
csrrs x19, fflags, x0
fsgnj.s f19, f17, f13
csrrs x15, fflags, x0
fnmsub.s f17, f14, f18, f17, rmm
csrrs x20, fflags, x0
fcvt.d.l f20, x14, dyn
csrrs x17, fflags, x0
divu x15, x13, x16
fence.i
fltq.s x19, f20, f20
csrrs x14, fflags, x0
mulw x19, x16, x13
mulhsu x16, x14, x18
fmul.s f20, f13, f20, rtz
csrrs x14, fflags, x0
or x13, x13, x16
fmaxm.s f18, f20, f15
csrrs x18, fflags, x0
mul x14, x17, x14
c.mv x18, x13
li x9, 2415919070
c.sw x15, 16(x9)
div x18, x19, x17
fsgnjn.d f15, f16, f13
csrrs x13, fflags, x0
rem x14, x19, x18
fmv.x.d x20, f15
csrrs x14, fflags, x0
c.slli x15, 59
fence.i
fcvt.d.wu f18, x16
csrrs x14, fflags, x0
fmaxm.s f15, f17, f13
csrrs x13, fflags, x0
c.lui x16, 0xffff4
c.srai x14, 13
xor x15, x18, x13
fence.i
fmul.d f16, f14, f14, dyn
csrrs x13, fflags, x0
fence.i
fence.i
fence.i
remu x16, x14, x18
fle.d x20, f17, f20
csrrs x17, fflags, x0
li x11, 2415919036
ld x14, 6(x11)
fmaxm.s f16, f13, f20
csrrs x15, fflags, x0
fsgnjn.d f15, f15, f19
csrrs x16, fflags, x0
c.mv x15, x16
fminm.s f17, f17, f18
csrrs x13, fflags, x0
and x19, x14, x16
rem x15, x14, x19
fence.i
c.subw x14, x14
c.sub x14, x14
fcvt.w.s x19, f18, rne
csrrs x13, fflags, x0
c.and x15, x13
flt.d x17, f16, f20
csrrs x17, fflags, x0
fminm.d f14, f15, f14
csrrs x13, fflags, x0
fence.i
li x19, 2710021227288773976
csrrw x18, cycle, x19
mulw x14, x19, x15
srai x13, x20, 51
c.nop
mulhsu x20, x18, x20
fsqrt.d f13, f13, dyn
csrrs x18, fflags, x0
csrrci x13, instret, 9
fsgnjx.s f15, f13, f19
csrrs x20, fflags, x0
rem x13, x17, x17
fsub.s f20, f15, f20, rmm
csrrs x19, fflags, x0
c.addiw x16, -11
fmadd.d f16, f14, f15, f16, rtz
csrrs x19, fflags, x0
remu x20, x20, x14
fmaxm.d f19, f14, f20
csrrs x14, fflags, x0
fnmadd.s f15, f18, f14, f14, dyn
csrrs x13, fflags, x0
fltq.s x16, f17, f19
csrrs x17, fflags, x0
and x19, x14, x17
fcvt.s.w f17, x19, dyn
csrrs x15, fflags, x0
fclass.d x19, f18
csrrs x18, fflags, x0
feq.d x17, f13, f13
csrrs x17, fflags, x0
li x2, 2415919064
c.swsp x19, 0(sp)
fcvt.s.l f13, x17, rtz
csrrs x13, fflags, x0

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
