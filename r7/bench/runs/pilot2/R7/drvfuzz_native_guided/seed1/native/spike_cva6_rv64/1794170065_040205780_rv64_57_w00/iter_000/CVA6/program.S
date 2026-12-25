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
li x13, 0xbd2bfdba56f2ac73
li x14, 0x7f775f5a5fbafd98
li x15, 0x24c99251cca898a8
li x16, 0x647bb5179a84a7b3
li x17, 0x2e0f42c074d39264
li x18, 0x5b38d281d0650105
li x19, 0x184d1f021d42d17c
li x20, 0x71a0611af3c0bf0e
li x8, 0xf37d4cface7e40f3
fmv.d.x f13, x8
li x8, 0xf4a855db6500b60f
fmv.d.x f14, x8
li x8, 0x7fb8021f79c79046
fmv.d.x f15, x8
li x8, 0x77d54f62589df4c5
fmv.d.x f16, x8
li x8, 0x22c4da3306a96762
fmv.d.x f17, x8
li x8, 0xabe49789b96f1296
fmv.d.x f18, x8
li x8, 0x8161729f821a0e97
fmv.d.x f19, x8
li x8, 0xf41311b7542e3688
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5273039f8dca5279
sd x10, 0(x9)
li x10, 0x2a68ae4425b34e24
sd x10, 8(x9)
li x10, 0xdeb481ee1fd62fa6
sd x10, 16(x9)
li x10, 0x232d7906315fc9fd
sd x10, 24(x9)
li x10, 0x45019660b7ec789d
sd x10, 32(x9)
li x10, 0x897a995721fa73
sd x10, 40(x9)
li x10, 0x495e619737169277
sd x10, 48(x9)
li x10, 0x5093c353736b46e2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x14, f20, f13
csrrs x16, fflags, x0
fleq.s x19, f16, f13
csrrs x14, fflags, x0
fcvtmod.w.d x19, f15, rtz
csrrs x18, fflags, x0
fcvt.l.s x20, f19, rup
csrrs x17, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x13, x15
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x19, -2483491030269331549
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.l f14, x18, rdn
csrrs x15, fflags, x0
fround.s f13, f14, rdn
csrrs x15, fflags, x0
fmin.d f20, f18, f19
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
fmadd.s f14, f18, f16, f15, rdn
csrrs x17, fflags, x0
fmadd.s f14, f20, f15, f19, rdn
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x14, x14
divuw x14, x13, x16
div x16, x20, x13
fmax.s f18, f19, f13
csrrs x20, fflags, x0
fence.i
csrrwi x16, fflags, 20
fcvt.d.wu f15, x14
csrrs x18, fflags, x0
fdiv.d f16, f14, f15, rup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x18
li x8, 2415919060
c.sw x14, 12(x8)
fence.i
fmv.x.d x14, f20
csrrs x13, fflags, x0
c.mv x20, x20
li x12, 2415919052
fsw f20, 0(x12)
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1686456913 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 379279222 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f13, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, dyn
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, -919
feq.d x15, f19, f19
csrrs x15, fflags, x0
mulh x18, x14, x19
slli x14, x20, 1
c.ebreak
sraiw x15, x18, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x20, x20, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, rtz
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, 323
csrrci x17, fflags, 28
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x20, x15
mulh x18, x13, x15
fence.i
fleq.s x13, f20, f14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x17, x17, x15
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 6(x12)
flt.s x13, f13, f19
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f19, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f17, f16, f14
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fmadd.d f19, f16, f13, f18, rup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x20, x17, x19
fence.i
divu x16, x18, x15
divu x17, x19, x19
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 7(x8)
mulhu x20, x14, x13
li x9, 2415919053
sh x17, 0(x9)
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x10)
li x10, 2415919062
c.ld x13, 16(x10)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919071
c.sdsp x18, 16(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x2, 2415919068
c.ldsp x15, 16(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x13, 62
li x9, 2415919064
lb x13, 14(x9)
fsgnjx.s f18, f18, f17
csrrs x19, fflags, x0
fclass.s x18, f19
csrrs x14, fflags, x0
fmsub.s f14, f14, f20, f20, rup
csrrs x18, fflags, x0
remuw x13, x19, x15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x14
c.mv x17, x17
fclass.d x17, f15
csrrs x20, fflags, x0
fcvt.d.w f15, x16
csrrs x16, fflags, x0
froundnx.s f17, f15, dyn
csrrs x18, fflags, x0
c.ebreak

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
