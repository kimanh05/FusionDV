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
li x13, 0x89477ccba7a28b66
li x14, 0x20869672b3abf985
li x15, 0xfbb514dea7e49af8
li x16, 0x5108c59ebcd30ff4
li x17, 0xe83506bb57d17df5
li x18, 0x11ceba4b2c085cfc
li x19, 0xea05ba95b3240bcf
li x20, 0x5cec109d9939b4af
li x8, 0xf3642a2febbbcf59
fmv.d.x f13, x8
li x8, 0xe6fbb8c6b9cd5d38
fmv.d.x f14, x8
li x8, 0x2586619b10be7b88
fmv.d.x f15, x8
li x8, 0x32710416bc2cb635
fmv.d.x f16, x8
li x8, 0x42146c9a70cf0ded
fmv.d.x f17, x8
li x8, 0x635cc0934e118c84
fmv.d.x f18, x8
li x8, 0x87ba2f2987e57ce1
fmv.d.x f19, x8
li x8, 0xadee43092d57b11a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5788e4d915287d62
sd x10, 0(x9)
li x10, 0xdd4663ce1e9a43f5
sd x10, 8(x9)
li x10, 0xd0d2757cef392bdf
sd x10, 16(x9)
li x10, 0x19b9c6164a9ab611
sd x10, 24(x9)
li x10, 0x17fa2288cfeedb61
sd x10, 32(x9)
li x10, 0x685752e2f2378605
sd x10, 40(x9)
li x10, 0x88829f4608d89f0
sd x10, 48(x9)
li x10, 0x8f9d0f56805e27ee
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, -9223372036854775791
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrs x17, mcause, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x2, 2415919048
c.lwsp x13, 8(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
remuw x13, x16, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x14
fence.i
fnmsub.d f13, f18, f18, f18, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919047
sb x17, 5(x12)
mulh x13, x20, x18
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
and x20, x13, x19
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 8(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x14, x15, 195
divu x18, x14, x13
li x2, 2415919069
c.lwsp x16, 12(sp)
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x17, x14
divu x18, x14, x15
fence.i
fcvt.s.w f15, x17, dyn
csrrs x16, fflags, x0
li x2, 2415919041
c.swsp x17, 8(sp)
divu x20, x15, x16
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, -16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x16
fcvt.d.l f19, x20, rup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
or x17, x19, x19
sraiw x19, x14, 7
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x13, x20
fmadd.d f16, f13, f14, f16, rmm
csrrs x20, fflags, x0
fle.s x18, f20, f20
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 486000505 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3086255910 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f19, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraiw x14, x13, 6
sllw x20, x13, x19
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x12)
fence.i
c.mv x17, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x16, 38
fmsub.s f14, f14, f16, f20, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
sltu x18, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.s f13, f17
csrrs x16, fflags, x0
fnmadd.s f13, f13, f19, f13, rmm
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x13
mulhsu x19, x15, x16
fence.i
fcvt.wu.s x20, f18, rtz
csrrs x14, fflags, x0
fsgnjn.s f15, f17, f17
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f16, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919066
fsd f18, 9(x10)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.s f19, f13, dyn
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
fcvt.s.w f18, x20, rmm
csrrs x14, fflags, x0
fence.i
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x15, x17
csrrwi x14, dscratch0, 3
csrrsi x15, time, 26
c.lui x13, 0xffffd
fcvt.s.wu f17, x16, rmm
csrrs x14, fflags, x0
fmax.d f14, f18, f16
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f16, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919044
fsd f17, 13(x12)
csrrs x13, fflags, x0
fmax.d f17, f17, f18
csrrs x16, fflags, x0
li x10, 2415919056
c.sw x14, 12(x10)
fleq.s x20, f15, f15
csrrs x14, fflags, x0
mulw x14, x13, x18
fmax.d f15, f17, f15
csrrs x14, fflags, x0
fence.i
fence.i
fcvt.wu.s x15, f13, rdn
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x20, 4
fltq.s x13, f19, f20
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x20, x15
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 7(x9)
csrrs x15, fflags, x0
froundnx.s f15, f19, rup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x14, x19
fltq.s x16, f18, f20
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f19, f18, rne
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x16, x18, 23
fence ow, orw
c.mv x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.andi x14, -18
feq.d x17, f16, f14
csrrs x19, fflags, x0
fsgnjn.d f20, f18, f13
csrrs x19, fflags, x0
li x20, 1544212654046198374
csrrw x13, mtval2, x20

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
