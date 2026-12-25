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
li x13, 0xe3f9faaec21206ca
li x14, 0x45108af51a3ba485
li x15, 0xea6c5d68b1edefa7
li x16, 0xd4282dd3c2b15e97
li x17, 0x718a7754e557a81
li x18, 0x4ba9585d2d6a76bd
li x19, 0x3c72ded20b7ce63b
li x20, 0x4b4b7c3a6aab04cc
li x8, 0x66428847918e31c4
fmv.d.x f13, x8
li x8, 0x8225d7ac81a792
fmv.d.x f14, x8
li x8, 0xa4ab9e4988f301eb
fmv.d.x f15, x8
li x8, 0x8f58bd36f7b75f5d
fmv.d.x f16, x8
li x8, 0x5ba3b0b49915ee69
fmv.d.x f17, x8
li x8, 0x87266112732ef964
fmv.d.x f18, x8
li x8, 0x13a0435c01ddf176
fmv.d.x f19, x8
li x8, 0xba0668a218349be6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x78000110dca94ad0
sd x10, 0(x9)
li x10, 0x5a7543f819f0d054
sd x10, 8(x9)
li x10, 0xbfc69e63550ea5d2
sd x10, 16(x9)
li x10, 0xb058dbbdae4eb8f7
sd x10, 24(x9)
li x10, 0x28fceeb2933a9ec0
sd x10, 32(x9)
li x10, 0xdfeadcae4d3aecd
sd x10, 40(x9)
li x10, 0xd68fc1f4fb98dc7c
sd x10, 48(x9)
li x10, 0x85d7cdf9e13b0e73
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fence.i
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x19
fmv.x.w x15, f19
csrrs x18, fflags, x0
li x11, 2415919048
c.ld x13, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.xor x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fence.i
c.srli x13, 23
c.andi x15, 16
srliw x14, x14, 4
fence.i
mulh x20, x16, x13
li x9, 2415919050
sb x15, 0(x9)
li x11, 2415919041
lw x16, 7(x11)
fence.i
feq.s x19, f17, f19
csrrs x17, fflags, x0
li x16, 4
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrw x17, fflags, x16
addw x13, x17, x17
c.lui x14, 0xffffc
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x17, x18
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 6(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
sraw x16, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.d f18, f19, f17, f19, rtz
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x20
divu x20, x16, x14
flt.s x13, f20, f16
csrrs x16, fflags, x0
srai x13, x17, 20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 9(x11)
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x19, x20, 44
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.d f20, f20, f17
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sub x15, x16, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rdn
csrrs x19, fflags, x0
fcvt.l.d x17, f20, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4072258436 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1316238341 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f20, x14, rne
csrrs x18, fflags, x0
li x12, 2415919051
flw f20, 15(x12)
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x17, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x17, x16
c.ebreak
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x8)
fnmsub.s f17, f17, f17, f19, rmm
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
and x15, x16, x20
fcvt.wu.d x20, f15, dyn
csrrs x18, fflags, x0
c.and x14, x15
fnmadd.s f18, f14, f13, f20, rne
csrrs x20, fflags, x0
li x17, 2375666093182753592
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x17, dpc, x17
fence.i
fnmsub.s f15, f14, f20, f20, rtz
csrrs x20, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 12(sp)
fmax.s f14, f13, f14
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 15(x9)
flt.d x14, f15, f16
csrrs x13, fflags, x0
remw x20, x13, x19
divu x15, x20, x20
csrrci x17, dscratch0, 24
flt.s x14, f13, f20
csrrs x15, fflags, x0
li x2, 2415919049
c.lwsp x18, 12(sp)
c.ebreak
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 4(x10)
csrrs x14, fflags, x0
fsgnjn.s f18, f13, f15
csrrs x13, fflags, x0
div x20, x13, x14
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f13, f16, f18
csrrs x15, fflags, x0
fminm.s f15, f16, f18
csrrs x15, fflags, x0
fcvt.l.s x13, f19, rtz
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
or x16, x19, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, dyn
csrrs x20, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
fmax.d f13, f18, f13
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -1144853727749283100 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1582579918525187318 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f20, f18, rup # Post data-sensitive cleanup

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
