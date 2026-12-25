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
li x13, 0x3ba25ca3ede793fa
li x14, 0x9c0a485e13755d7
li x15, 0x6ef5a6730ec178bb
li x16, 0x8e39a68a04a9e71d
li x17, 0xe1858474d1308705
li x18, 0xb96d45b5aa39e878
li x19, 0x72a014c588710039
li x20, 0xb43acbf5bd3b6aa4
li x8, 0x26c25710efe61cda
fmv.d.x f13, x8
li x8, 0x524e08435e56ac01
fmv.d.x f14, x8
li x8, 0xdcb81f4f64478518
fmv.d.x f15, x8
li x8, 0x1eaa3fc9741f6fcb
fmv.d.x f16, x8
li x8, 0xb31c7d1579d0780b
fmv.d.x f17, x8
li x8, 0x4aba50f957c9ff30
fmv.d.x f18, x8
li x8, 0xed34936a121242d4
fmv.d.x f19, x8
li x8, 0x9572595a1c789657
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5bebed74c2f98419
sd x10, 0(x9)
li x10, 0x13b260bccdb2a0ac
sd x10, 8(x9)
li x10, 0x7e4ff76fb4619682
sd x10, 16(x9)
li x10, 0xdfb5186248fcaa35
sd x10, 24(x9)
li x10, 0x810974df3e13907b
sd x10, 32(x9)
li x10, 0x5257fa3c19d25278
sd x10, 40(x9)
li x10, 0x513da1ce603cb4db
sd x10, 48(x9)
li x10, 0x3f6f5add83d774a7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
fcvt.d.l f13, x19, dyn
csrrs x14, fflags, x0
c.nop
srlw x15, x16, x20
fdiv.s f17, f17, f17, rup
csrrs x16, fflags, x0
fsgnj.s f18, f14, f20
csrrs x20, fflags, x0
fence.i
c.addw x14, x15
fence.i
fle.d x20, f16, f16
csrrs x15, fflags, x0
li x12, 2415919039
lhu x18, 7(x12)
c.xor x14, x13
c.ebreak
sll x17, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f13, f20, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x18, fflags, x0
li x11, 2415919033
sw x16, 13(x11)
fence.i
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x18, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
sub x18, x16, x18
fnmsub.d f14, f17, f17, f19, dyn
csrrs x18, fflags, x0
divu x19, x15, x19
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x16
fmul.d f16, f17, f20, rmm
csrrs x16, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x18, fflags, x0
li x14, 86599880733497767
csrrw x18, mtval2, x14
xori x14, x14, 258
li x9, 2415919052
c.ld x15, 8(x9)
fdiv.d f18, f16, f16, rmm
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x18, f16, f20
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x20, x15
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f20, f16, f18
csrrs x13, fflags, x0
fcvt.w.d x19, f19, rmm
csrrs x15, fflags, x0
c.ebreak
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x14, 24
csrrsi x19, time, 12
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x18
fcvt.d.l f17, x13, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
div x16, x18, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x13, x18, x19
li x20, 6452852077645833305
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x16, instret, x20
fmadd.s f16, f15, f18, f15, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x8)
srai x16, x17, 52
li x2, 2415919062
c.ldsp x18, 16(sp)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x20, x18
fleq.d x18, f16, f18
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f13, f16, dyn
csrrs x17, fflags, x0
c.add x16, x20
li x8, 2415919040
ld x18, 3(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3258849327 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3204650346 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f14, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
c.lui x15, 0xffff1
fsgnj.d f16, f16, f13
csrrs x15, fflags, x0
c.ebreak
li x15, 0 # SDModel boundary_value: integer boundary operand
slli x19, x15, 15
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x16, x17, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 7291727165799145721 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 596870255880744065 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.nop
fcvt.d.l f18, x17, rdn
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, rup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x15, f18, f19
csrrs x14, fflags, x0
ori x14, x18, -616
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmaxm.d f16, f17, f13
csrrs x15, fflags, x0
fence.i
c.slli x16, 23
mul x15, x16, x15
fminm.s f15, f18, f20
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x19
fcvt.d.w f15, x15
csrrs x13, fflags, x0
c.nop
fnmadd.s f16, f14, f20, f20, rdn
csrrs x14, fflags, x0
fcvt.l.s x13, f19, rne
csrrs x13, fflags, x0
mulw x19, x17, x18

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
