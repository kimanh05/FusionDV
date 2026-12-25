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
li x13, 0x8dbe69eb72468161
li x14, 0x305ad643d2770e20
li x15, 0xaa86fce0bc0451b8
li x16, 0x36ce43ce1556fbff
li x17, 0xf41c65be4fba5521
li x18, 0xe49d5dc9a8a0bfaf
li x19, 0x400821ed96a7eb54
li x20, 0x26789f6c287a481c
li x8, 0xa815ea8845ab27a3
fmv.d.x f13, x8
li x8, 0x9c4bd3a62e1e9a06
fmv.d.x f14, x8
li x8, 0x165690e9ba72b3de
fmv.d.x f15, x8
li x8, 0x30bc92d35341ebaf
fmv.d.x f16, x8
li x8, 0x7517a5b110c2898d
fmv.d.x f17, x8
li x8, 0xe3ee98b2bb24bd3c
fmv.d.x f18, x8
li x8, 0xc14cfec81b1458cc
fmv.d.x f19, x8
li x8, 0x55312cd73554857c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x730821cac42e0fc
sd x10, 0(x9)
li x10, 0xd795e33a50ab0c88
sd x10, 8(x9)
li x10, 0x264c24068ad615c5
sd x10, 16(x9)
li x10, 0xce0d12a197d5e278
sd x10, 24(x9)
li x10, 0x2a191aa4722b0651
sd x10, 32(x9)
li x10, 0x2ae13708283cf9d6
sd x10, 40(x9)
li x10, 0xfa9ad7e93fe56c44
sd x10, 48(x9)
li x10, 0x711eadeef4abc2e7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, -5993465014147685669
csrrs x18, dscratch1, x18
fence.i
li x8, 2415919064
lb x16, 6(x8)
c.lui x20, 0x1e
mulhsu x19, x13, x13
fcvt.d.w f20, x15
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x11)
fdiv.d f16, f17, f13, rtz
csrrs x17, fflags, x0
fence.i
fmin.s f18, f18, f15
csrrs x14, fflags, x0
fclass.s x17, f19
csrrs x16, fflags, x0
fmsub.d f14, f18, f15, f18, rup
csrrs x15, fflags, x0
fmsub.d f15, f14, f16, f15, rup
csrrs x20, fflags, x0
fence.i
fsgnjx.s f16, f18, f20
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x12)
fmsub.d f13, f17, f15, f19, dyn
csrrs x19, fflags, x0
andi x18, x16, -935
fcvt.s.d f13, f14, rdn
csrrs x17, fflags, x0
fminm.s f18, f20, f14
csrrs x14, fflags, x0
li x11, 2415919053
lb x14, 15(x11)
froundnx.d f13, f16, rdn
csrrs x17, fflags, x0
fence.i
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 6(x8)
c.add x20, x18
mulh x17, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x13, 0
xor x19, x20, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 4
rem x14, x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
mul x17, x18, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
csrrwi x20, fcsr, 17
fltq.s x17, f15, f15
csrrs x13, fflags, x0
c.ebreak
fleq.s x16, f15, f17
csrrs x16, fflags, x0
fcvt.s.wu f16, x19, rtz
csrrs x19, fflags, x0
fleq.d x20, f19, f20
csrrs x18, fflags, x0
fence.i
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x15, fflags, x0
fround.s f17, f17, rtz
csrrs x20, fflags, x0
slti x15, x13, -1899
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x9)
sltiu x15, x17, 1202
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
addw x15, x17, x18
mulw x19, x19, x13
li x16, 5365273714633679937
csrrs x20, dscratch0, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
fence.i
fmv.w.x f17, x14
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x18, x16
c.addi x16, 14
li x17, 1002119439279112807
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x14, mscratch, x17
froundnx.d f13, f13, rup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x15, fflags, x0
fnmadd.d f17, f15, f15, f18, rtz
csrrs x17, fflags, x0
div x16, x19, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x19, x14
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, rmm
csrrs x15, fflags, x0
mul x13, x18, x18
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f20, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x18, f19, f20
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x14, fflags, x0
srli x14, x14, 6
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x19, f17, rmm
csrrs x14, fflags, x0
fmul.d f14, f18, f15, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x15
fsub.s f15, f16, f17, rdn
csrrs x20, fflags, x0
fmv.d.x f13, x20
csrrs x19, fflags, x0
c.andi x15, -16
srli x15, x15, 31
remw x14, x14, x15
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x19
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x14
li x9, 2415919053
lhu x14, 0(x9)
fence ior, iow
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fnmadd.s f16, f18, f17, f17, dyn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13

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
