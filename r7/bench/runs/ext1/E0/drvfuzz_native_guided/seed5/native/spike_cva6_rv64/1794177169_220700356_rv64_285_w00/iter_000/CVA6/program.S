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
li x13, 0x7172456390403077
li x14, 0x933e731b75306034
li x15, 0xd83b851c1d708f34
li x16, 0xece0ad72f93269a8
li x17, 0x937cf6f41df9cc73
li x18, 0x3e676c0b75813854
li x19, 0xa32b3f902e1374ce
li x20, 0xc40f0783b84d15c6
li x8, 0xcb74000aec17e525
fmv.d.x f13, x8
li x8, 0x6f2cabeb3e7f9561
fmv.d.x f14, x8
li x8, 0x452c6f68c2337773
fmv.d.x f15, x8
li x8, 0x517acf54c4f35e61
fmv.d.x f16, x8
li x8, 0xf066e74f4a0ad437
fmv.d.x f17, x8
li x8, 0x94cd2299f0c3ff3a
fmv.d.x f18, x8
li x8, 0x38c280aa6f1be282
fmv.d.x f19, x8
li x8, 0xa0343bfc0d0136fb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeaf425c37fd6d02e
sd x10, 0(x9)
li x10, 0xfae71b81b138f830
sd x10, 8(x9)
li x10, 0x53cd005c1637ca79
sd x10, 16(x9)
li x10, 0x85a08b3d7cc4f37f
sd x10, 24(x9)
li x10, 0xf033aa9cfacccb8a
sd x10, 32(x9)
li x10, 0x1267efdf3e7ef8e6
sd x10, 40(x9)
li x10, 0xc4907953e9c02095
sd x10, 48(x9)
li x10, 0x48d3d6bac0f0deac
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f14, f17, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.s x18, f16, rne
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x19
mulh x15, x18, x14
c.addi x14, -16
li x9, 2415919064
c.lw x13, 8(x9)
fcvt.d.w f13, x15
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x15
fmsub.s f13, f20, f15, f14, dyn
csrrs x14, fflags, x0
fnmadd.s f19, f13, f17, f17, rne
csrrs x20, fflags, x0
srl x20, x15, x14
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x18
fcvt.lu.d x18, f14, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x16
fround.s f16, f13, dyn
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x17, -1739
li x14, 5019433836697810248
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, dpc, x14
c.addw x14, x15
fsgnjx.d f20, f18, f18
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x17
csrrs x17, fflags, x0
fdiv.s f14, f13, f15, dyn
csrrs x17, fflags, x0
fleq.d x19, f14, f13
csrrs x18, fflags, x0
sra x20, x19, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x20, x18, -1179
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, 28
li x12, 2415919047
ld x17, 0(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x16, x20, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 0
fence.i
fmax.s f17, f15, f14
csrrs x17, fflags, x0
fence ior, i
c.li x16, -11
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x18
c.and x14, x14
fclass.s x15, f17
csrrs x17, fflags, x0
fence.i
c.ebreak
fcvt.d.w f15, x19
csrrs x13, fflags, x0
fsub.d f17, f16, f16, rmm
csrrs x19, fflags, x0
fence.i
fleq.s x18, f15, f13
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x18, x15, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x19, x20
fence.i
li x2, 2415919063
c.swsp x20, 0(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x18
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4485667753415390576 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6487383328053987346 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.d f16, f13, f20, rup
csrrs x15, fflags, x0
fcvt.d.l f17, x18, rup
csrrs x18, fflags, x0
fmaxm.s f13, f15, f16
csrrs x19, fflags, x0
fclass.s x15, f16
csrrs x20, fflags, x0
fence orw, ir
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fltq.s x13, f18, f17
csrrs x17, fflags, x0
csrrwi x19, time, 16
fminm.d f14, f18, f20
csrrs x20, fflags, x0
mulhsu x15, x13, x13
fmv.x.w x13, f14
csrrs x14, fflags, x0
fence.i
fcvt.s.wu f18, x17, rtz
csrrs x18, fflags, x0
fmsub.d f16, f20, f19, f13, rmm
csrrs x17, fflags, x0
c.xor x15, x14
remw x13, x17, x15
and x17, x17, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x17, x18, x13
sraw x15, x20, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x18, 776
fnmadd.d f16, f17, f17, f14, dyn
csrrs x13, fflags, x0
fminm.d f20, f18, f18
csrrs x18, fflags, x0
fle.d x20, f16, f16
csrrs x13, fflags, x0
fence.i
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x18, x15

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
