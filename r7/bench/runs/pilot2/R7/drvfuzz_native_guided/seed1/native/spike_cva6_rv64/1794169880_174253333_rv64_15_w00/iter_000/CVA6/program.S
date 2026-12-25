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
li x13, 0x2794e093979461c1
li x14, 0xc19567eb22418fe0
li x15, 0xf151a53f4fe16c10
li x16, 0xd58921ba3bfa141a
li x17, 0xf2f0a355707c79c2
li x18, 0x34098d78970e5742
li x19, 0x6795df78d62d2893
li x20, 0x540098cf10495f6a
li x8, 0x801c3979cf57827a
fmv.d.x f13, x8
li x8, 0xa774213adfd8d661
fmv.d.x f14, x8
li x8, 0xda7a343fcbca5a60
fmv.d.x f15, x8
li x8, 0x64d1bf4ad8268f71
fmv.d.x f16, x8
li x8, 0x5818d552d54d42c2
fmv.d.x f17, x8
li x8, 0x4cfb8103918f96fd
fmv.d.x f18, x8
li x8, 0xe6ff04fd69a73e03
fmv.d.x f19, x8
li x8, 0xf3a01087e01a0d86
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcc19a282e76dd47
sd x10, 0(x9)
li x10, 0x532318da4b4d8450
sd x10, 8(x9)
li x10, 0x56589486809c646d
sd x10, 16(x9)
li x10, 0xdd2015b7203837bf
sd x10, 24(x9)
li x10, 0xd7762f54578d223
sd x10, 32(x9)
li x10, 0x2926ca49b64761f1
sd x10, 40(x9)
li x10, 0xcdaf4b52839fc5ec
sd x10, 48(x9)
li x10, 0x17ac3459ee4a4cc5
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
remw x20, x13, x19
c.and x14, x14
or x13, x14, x15
li x8, 2415919050
flw f19, 5(x8)
csrrs x19, fflags, x0
li x2, 2415919040
c.sdsp x16, 16(sp)
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
srli x18, x16, 40
slliw x18, x19, 0
fltq.d x17, f15, f20
csrrs x14, fflags, x0
c.mv x13, x13
fnmsub.d f16, f17, f20, f13, rtz
csrrs x19, fflags, x0
fcvt.s.wu f13, x14, rdn
csrrs x19, fflags, x0
li x9, 2415919045
lbu x20, 9(x9)
fcvt.w.d x18, f16, rmm
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 13(x11)
li x17, -1161078433068879089
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x17
fence.i
c.addi x17, 29
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, dyn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.d f15, f14, rdn
csrrs x17, fflags, x0
li x10, 2415919066
lw x20, 7(x10)
fround.s f15, f20, rmm
csrrs x13, fflags, x0
c.and x14, x13
li x19, -1715644920116019740
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrs x18, mscratch, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x18, x17
fence.i
fence.i
feq.d x19, f16, f16
csrrs x15, fflags, x0
fmaxm.d f18, f20, f19
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x15, fflags, x0
remu x14, x18, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, 22
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919037
sw x18, 2(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x15, x20, x20
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 12(x10)
csrrs x14, fflags, x0
fence.tso
fcvt.l.d x14, f15, dyn
csrrs x18, fflags, x0
mulhsu x16, x19, x15
fsgnjn.s f17, f19, f17
csrrs x13, fflags, x0
divw x19, x20, x20
fnmsub.d f14, f13, f20, f19, rne
csrrs x14, fflags, x0
fclass.s x15, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.d f13, f18, f18
csrrs x14, fflags, x0
fli.s f15, 0.5
csrrs x19, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x18
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
c.ebreak
fence.i
fsgnjx.s f20, f13, f16
csrrs x16, fflags, x0
divw x15, x13, x13
li x13, 2971743430103667252
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrw x17, dscratch1, x13
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x2, 2415919059
c.ldsp x14, 16(sp)
li x9, 2415919053
lbu x19, 11(x9)
fence.i
fsgnjn.d f20, f20, f13
csrrs x19, fflags, x0
fminm.d f17, f15, f20
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x19, x16
li x9, 2415919061
fsw f14, 0(x9)
csrrs x14, fflags, x0
ori x13, x15, 62
lui x20, 520192
li x9, 2415919064
ld x14, 14(x9)
li x20, 5654300635306597198
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch1, x20
fli.s f14, 128.0
csrrs x15, fflags, x0
fminm.s f15, f17, f20
csrrs x17, fflags, x0
fltq.d x13, f17, f20
csrrs x18, fflags, x0
li x17, 3425480211028983960
csrrw x15, mtval, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.or x15, x15
divuw x13, x13, x17
fle.s x14, f19, f16
csrrs x20, fflags, x0
mulh x19, x18, x15
fmul.d f17, f18, f15, rup
csrrs x18, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 10(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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
