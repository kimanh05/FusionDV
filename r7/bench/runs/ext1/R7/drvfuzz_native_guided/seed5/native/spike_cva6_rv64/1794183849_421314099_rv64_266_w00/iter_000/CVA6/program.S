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
li x13, 0xac4b4548202fde2e
li x14, 0xcd650564e9525c7
li x15, 0xb7c9458054402055
li x16, 0xe91535a8cad73c7c
li x17, 0x4cecb5fd7e02596c
li x18, 0x9694a4e5fc50945f
li x19, 0x7640cec84337efdd
li x20, 0xfb7328cdc879fd48
li x8, 0xeca59f4b560349ec
fmv.d.x f13, x8
li x8, 0xa279bf00d13ed818
fmv.d.x f14, x8
li x8, 0x96efa5c8503178
fmv.d.x f15, x8
li x8, 0xbab6fb3a2147c22c
fmv.d.x f16, x8
li x8, 0xee226b1c81646548
fmv.d.x f17, x8
li x8, 0xf0dedcca272ee587
fmv.d.x f18, x8
li x8, 0x570d5a19db5b0273
fmv.d.x f19, x8
li x8, 0x8713657070992902
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xde48193df5dc3c05
sd x10, 0(x9)
li x10, 0xec8704c9578cf350
sd x10, 8(x9)
li x10, 0xc7f0207929065969
sd x10, 16(x9)
li x10, 0x292cf13a9d9ce3fb
sd x10, 24(x9)
li x10, 0x206a5ec640da2267
sd x10, 32(x9)
li x10, 0x76dde15e31d48f4
sd x10, 40(x9)
li x10, 0x5d30e0c724993705
sd x10, 48(x9)
li x10, 0xfec444dfe0770d8a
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
lui x15, 397312
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 13(x8)
csrrs x17, fflags, x0
fnmsub.s f18, f18, f20, f13, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fnmadd.d f18, f15, f14, f15, dyn
csrrs x13, fflags, x0
remw x16, x14, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x17, 16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x14
li x15, -8089251416692721370
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x20, dscratch0, x15
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1110916607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.add x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f14, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x19, x14, x19
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f16, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.li x19, 29
fleq.s x16, f20, f13
csrrs x19, fflags, x0
c.li x16, 8
fmadd.d f17, f14, f17, f17, rup
csrrs x13, fflags, x0
fence.i
fence.i
fsgnjx.s f13, f19, f19
csrrs x13, fflags, x0
divuw x19, x16, x18
divw x17, x16, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x17
rem x14, x15, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x18, -1393
fmadd.s f14, f17, f13, f16, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.s f15, f16, f17, rne
csrrs x20, fflags, x0
fcvt.wu.s x17, f15, rne
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
fmaxm.s f15, f17, f18
csrrs x18, fflags, x0
li x20, 142314056588987552
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x14, instret, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f15, f15, f14, rne
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x17, 1022
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x14, fflags, 27
fsub.d f15, f19, f16, rtz
csrrs x20, fflags, x0
li x8, 2415919039
c.sw x13, 16(x8)
fmv.x.w x18, f13
csrrs x19, fflags, x0
fence.i
li x13, 7315425737728926905
csrrs x17, dscratch1, x13
fnmadd.d f16, f19, f13, f18, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.subw x14, x15
fmaxm.d f14, f14, f19
csrrs x17, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 10(x9)
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 40
li x12, 2415919066
lw x14, 13(x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
divu x16, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x15, x18, x15
li x8, 2415919046
c.ld x13, 16(x8)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence iorw, or
fnmadd.d f16, f19, f15, f19, dyn
csrrs x14, fflags, x0
fle.d x18, f15, f18
csrrs x13, fflags, x0
fmin.s f19, f19, f20
csrrs x17, fflags, x0
c.sub x15, x13
li x15, -7485521164470470736
csrrs x15, dscratch0, x15
add x19, x17, x16
mulhu x15, x20, x15
fsgnjx.s f15, f14, f20
csrrs x17, fflags, x0
srl x18, x19, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
fence.i
c.li x18, -13
divu x18, x13, x13
li x8, 2415919045
lw x17, 12(x8)
fmadd.s f16, f16, f16, f18, dyn
csrrs x17, fflags, x0
fence.i
slti x16, x13, 19
fence.i
fence.i
froundnx.d f17, f17, rtz
csrrs x17, fflags, x0
fcvt.d.l f20, x19, rmm
csrrs x18, fflags, x0
li x10, 2415919046
sb x15, 3(x10)
mulhsu x13, x17, x17
lui x19, 933888
li x16, 1290208714920628881
csrrc x13, mscratch, x16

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
