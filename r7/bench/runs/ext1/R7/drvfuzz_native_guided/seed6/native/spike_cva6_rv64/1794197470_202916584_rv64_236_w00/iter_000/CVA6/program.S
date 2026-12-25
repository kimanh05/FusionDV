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
li x13, 0x25ac664fc131e7b6
li x14, 0xfb7614ac7061576d
li x15, 0x6fd59ed47391b33e
li x16, 0x810dba86e84c36ad
li x17, 0xc6138b8868008d15
li x18, 0x8468cac8a918f2db
li x19, 0xd323df24d4ea2721
li x20, 0x69f425f4bfa4dd3c
li x8, 0x102a50140d559592
fmv.d.x f13, x8
li x8, 0xf60a5196977e2942
fmv.d.x f14, x8
li x8, 0xcacf959241386024
fmv.d.x f15, x8
li x8, 0x224478b7a1be96df
fmv.d.x f16, x8
li x8, 0xdd2ff5ef87fa5871
fmv.d.x f17, x8
li x8, 0x7fc78470d407e88c
fmv.d.x f18, x8
li x8, 0xa7a073a7840de700
fmv.d.x f19, x8
li x8, 0x5d20d3e83df25f56
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2376fc1e68e27da
sd x10, 0(x9)
li x10, 0x916b46596690f09d
sd x10, 8(x9)
li x10, 0x92dfadd3efd1aab2
sd x10, 16(x9)
li x10, 0x1d1e7d8c5e81f1fb
sd x10, 24(x9)
li x10, 0xfbfb5c39ada35f0c
sd x10, 32(x9)
li x10, 0x3bb5aca6eb037b2c
sd x10, 40(x9)
li x10, 0xa818bb0238ccba51
sd x10, 48(x9)
li x10, 0x2540cf821a3bd563
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x10, 2415919044
ld x18, 9(x10)
fence.i
fsgnjn.s f17, f18, f15
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 9(x10)
csrrs x16, fflags, x0
fadd.s f13, f14, f14, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x18, x13, x14
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
srl x14, x16, x13
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 10(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x17, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 8(sp)
fence.i
fli.d f17, 0.5
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, rne
csrrs x19, fflags, x0
li x8, 2415919069
c.sd x15, 8(x8)
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x15, x20
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 8(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 53
and x15, x18, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 37
fsgnj.s f13, f20, f14
csrrs x18, fflags, x0
li x10, 2415919060
c.sw x14, 12(x10)
fsgnjn.s f20, f16, f17
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x9, 2415919041
lw x14, 2(x9)
flt.d x14, f14, f16
csrrs x19, fflags, x0
sub x15, x18, x17
li x17, 8
csrrs x18, mcause, x17
fsqrt.s f17, f18, dyn
csrrs x19, fflags, x0
fence.i
fence.i
fsgnj.s f20, f15, f15
csrrs x13, fflags, x0
li x2, 2415919050
c.swsp x17, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.s f13, f17
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x14, x16, x19
fmsub.d f14, f17, f20, f20, rne
csrrs x15, fflags, x0
mulhu x17, x13, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 54
fminm.s f19, f16, f20
csrrs x14, fflags, x0
fence.i
fsgnjx.d f20, f14, f14
csrrs x13, fflags, x0
mulw x18, x20, x17
div x19, x14, x16
c.slli x15, 59
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 44
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
c.addi16sp sp, 16
fcvt.w.s x16, f14, rne
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x14, x16
li x10, 2415919037
c.sw x15, 12(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x16, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 1(x11)
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x18, x19, 32
fsqrt.s f18, f16, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
andi x20, x14, 1801
mulh x13, x18, x13
fcvt.s.l f14, x18, rtz
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 8(x9)
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x18, x18
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x16, x13
csrrci x20, frm, 7
csrrsi x17, fflags, 23
fleq.d x18, f20, f18
csrrs x19, fflags, x0
li x8, 2415919035
c.sd x15, 8(x8)
addw x19, x17, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, rmm
csrrs x20, fflags, x0
li x10, 2415919049
lwu x20, 10(x10)
csrrci x17, mtval2, 8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919038
lb x18, 13(x11)
srl x13, x18, x17
li x10, 2415919058
c.lw x14, 0(x10)
fadd.d f17, f14, f13, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x18, f16, f15
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x15, x18, -233
fltq.d x19, f17, f13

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
