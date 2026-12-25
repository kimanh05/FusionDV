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
li x13, 0x5960509a4609a91c
li x14, 0x71252a7ba451acc4
li x15, 0xff410b01d89b13ea
li x16, 0xc0c4ab8844332633
li x17, 0x3921f1f032943c5d
li x18, 0xc9ec7be4714c810a
li x19, 0xc8568b79be4e77c7
li x20, 0x3e897b5fd59f606f
li x8, 0xa042a7c7cfb1606a
fmv.d.x f13, x8
li x8, 0xc20990c3a7a54e87
fmv.d.x f14, x8
li x8, 0x9ce3588b40d987fa
fmv.d.x f15, x8
li x8, 0x44bef10871ac1dea
fmv.d.x f16, x8
li x8, 0x1544c68ae7e438ec
fmv.d.x f17, x8
li x8, 0x51d2700637b2bb27
fmv.d.x f18, x8
li x8, 0x964a1305c2ae02a8
fmv.d.x f19, x8
li x8, 0xcdcff83b216cd57e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x296c95f242156198
sd x10, 0(x9)
li x10, 0x619b937f8d0dd478
sd x10, 8(x9)
li x10, 0x87eb73689f633782
sd x10, 16(x9)
li x10, 0xfcc6c6fb68c9c656
sd x10, 24(x9)
li x10, 0x9b686659d13bee05
sd x10, 32(x9)
li x10, 0x25fd701fcddfa45f
sd x10, 40(x9)
li x10, 0xb7fc169d728ae0d2
sd x10, 48(x9)
li x10, 0x18df7eb659ecd2bf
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f19, f19, f20, f14, rdn
csrrs x13, fflags, x0
li x9, 2415919059
fsd f18, 11(x9)
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x14, x14
li x11, 2415919057
sh x13, 4(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x14, 54
sltiu x13, x17, 2034
fmv.d.x f20, x13
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
rem x20, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919053
sw x18, 16(x8)
fcvt.s.d f14, f14, dyn
csrrs x19, fflags, x0
slli x17, x19, 27
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi x18, 10
fcvt.s.wu f13, x14, dyn
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x18, -229
fcvtmod.w.d x17, f20, rtz
csrrs x15, fflags, x0
mul x17, x13, x19
divu x15, x17, x14
li x8, 2415919072
lhu x19, 1(x8)
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 6(x12)
fminm.d f18, f14, f16
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x16
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x10)
li x20, 20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x16, fflags, x20
fsgnj.d f14, f20, f16
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x16
li x10, 2415919039
flw f13, 8(x10)
csrrs x16, fflags, x0
fnmsub.d f19, f15, f14, f17, rmm
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x16, x18
fleq.s x15, f18, f13
csrrs x14, fflags, x0
li x11, 2415919034
lh x16, 6(x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x16, x15
fadd.s f20, f15, f17, rtz
csrrs x15, fflags, x0
fence.i
mulhu x20, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x15, f17, f17
csrrs x13, fflags, x0
fmsub.s f14, f19, f17, f15, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f20, f14, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f20, f18, f17
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 12
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 10(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
divw x17, x17, x20
mulhu x16, x14, x13
fltq.s x14, f14, f20
csrrs x20, fflags, x0
fminm.d f20, f16, f13
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x20, dscratch0, 21
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
fltq.d x16, f14, f18
csrrs x15, fflags, x0
li x2, 2415919070
c.sdsp x17, 0(sp)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919071
c.sdsp x19, 0(sp)
fmsub.d f13, f15, f17, f20, rup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x20
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x11, 2415919051
sb x13, 8(x11)
fence.i
li x9, 2415919070
c.sw x14, 4(x9)
fmv.w.x f19, x15
csrrs x16, fflags, x0
fence.i
fcvt.l.s x17, f14, rup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032
sb x16, 6(x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x17, x17, x14
fcvt.d.l f20, x15, rmm
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x19
fsgnjx.s f19, f17, f18
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f15, f14, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x14, x15
fltq.s x19, f13, f18
csrrs x19, fflags, x0
fence.i
fsgnjx.d f16, f13, f18
csrrs x14, fflags, x0
fence.i
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup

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
