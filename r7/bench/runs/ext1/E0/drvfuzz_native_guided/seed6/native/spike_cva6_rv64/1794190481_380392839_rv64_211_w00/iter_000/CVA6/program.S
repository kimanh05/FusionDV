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
li x13, 0x1ab9c734688451e7
li x14, 0x423fc9a58d653333
li x15, 0x57cac2c4e24b22f4
li x16, 0xc20203257268e943
li x17, 0x51ee0201b7c77dbb
li x18, 0x654a721ed14c96e2
li x19, 0x878e1757a4208e51
li x20, 0xe97731428b011fa4
li x8, 0xfffee9e14fdd6e1f
fmv.d.x f13, x8
li x8, 0x427d1f317ae6b00e
fmv.d.x f14, x8
li x8, 0x39d8e6382ccea17e
fmv.d.x f15, x8
li x8, 0xd5f92a15199cf92f
fmv.d.x f16, x8
li x8, 0x788aed95ceaf3d99
fmv.d.x f17, x8
li x8, 0x4164d5b1d0cbe91
fmv.d.x f18, x8
li x8, 0xa2ca747c3b9b640d
fmv.d.x f19, x8
li x8, 0x93d265846ddd034d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf505f6170a3c69d0
sd x10, 0(x9)
li x10, 0xbbb40bfb5564f1b8
sd x10, 8(x9)
li x10, 0xec550067b26d903e
sd x10, 16(x9)
li x10, 0x4728bb3dc178eadc
sd x10, 24(x9)
li x10, 0xeb7ec410f4f30f16
sd x10, 32(x9)
li x10, 0xbeafb9100572c257
sd x10, 40(x9)
li x10, 0x63dcc52ae5766821
sd x10, 48(x9)
li x10, 0x9ebc13b9b1ed67
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f15, f19, f19, f17, dyn
csrrs x15, fflags, x0
li x2, 2415919070
c.lwsp x18, 16(sp)
fclass.s x17, f16
csrrs x18, fflags, x0
fence.i
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x15, x18
fmax.d f15, f18, f13
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
c.srli x13, 3
rem x13, x15, x18
csrrsi x18, fcsr, 3
fle.d x13, f14, f14
csrrs x20, fflags, x0
fround.s f17, f17, rmm
csrrs x19, fflags, x0
subw x14, x17, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x15
fmsub.d f14, f19, f19, f13, dyn
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x15
li x10, 2415919064
c.lw x13, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srai x18, x13, 54
li x18, -788572287517006442
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch0, x18
fsqrt.d f14, f17, rdn
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, dyn
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 8(x9)
srli x13, x19, 21
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x13, x17
mulh x14, x20, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x20, 55
fdiv.s f20, f18, f20, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f17, f13, f20
csrrs x13, fflags, x0
sra x15, x14, x14
c.sub x13, x13
csrrci x18, dscratch0, 20
fcvt.s.l f17, x17, dyn
csrrs x20, fflags, x0
fclass.s x18, f15
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x19, x13, x14
fence.i
fmul.d f18, f20, f20, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1718435293833167610 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -6846518448291377554 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f18, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x16, x19, x18
lui x15, 724992
remu x13, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 11
divuw x14, x18, x19
fence.tso
fleq.s x17, f16, f20
csrrs x18, fflags, x0
c.addi16sp sp, 16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x19, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x17, rtz
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x19, x15, x18
fence.i
fminm.d f18, f18, f19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmul.s f13, f17, f17, rdn
csrrs x20, fflags, x0
fence.i
addiw x20, x17, 1172
c.li x13, 11
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919038
c.swsp x20, 16(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, rne
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 144681986 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4155358060 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x9, 2415919036
flw f16, 5(x9)
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x20
fsgnj.s f14, f18, f18
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
xor x13, x20, x16
divu x19, x18, x17
li x2, 2415919053
c.lwsp x15, 12(sp)
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x20, 1507
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
remuw x14, x15, x18
fence.i
csrrsi x13, dscratch1, 29
fmv.w.x f16, x16
csrrs x20, fflags, x0
c.ebreak
or x16, x18, x13
fminm.d f19, f19, f17
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0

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
