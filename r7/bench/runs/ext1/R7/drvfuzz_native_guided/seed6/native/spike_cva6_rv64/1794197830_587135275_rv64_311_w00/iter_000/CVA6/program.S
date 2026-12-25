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
li x13, 0x33fd1da59e3d7c12
li x14, 0x20e8e87cbcf7fa38
li x15, 0x9d8cd14f8e06ec18
li x16, 0x232e67fff93af20d
li x17, 0x6f31f4ccba714954
li x18, 0xb93c3d0852432865
li x19, 0x115d33b3792a959
li x20, 0x1670a7b0fa1801d3
li x8, 0x917ddfaef50bd903
fmv.d.x f13, x8
li x8, 0xdc3126b3db505461
fmv.d.x f14, x8
li x8, 0xf8f8055db0a8916e
fmv.d.x f15, x8
li x8, 0xf73a19c085a760f3
fmv.d.x f16, x8
li x8, 0x9de64b7aad9028d
fmv.d.x f17, x8
li x8, 0x9ad6c102b4d604
fmv.d.x f18, x8
li x8, 0x6a4757a03f00746f
fmv.d.x f19, x8
li x8, 0x372af3d2b81f7e82
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcfab21bae0e9a43
sd x10, 0(x9)
li x10, 0xd6359927ddd635a8
sd x10, 8(x9)
li x10, 0xcf5c1d00415a8351
sd x10, 16(x9)
li x10, 0x4da4701e3ada6c9d
sd x10, 24(x9)
li x10, 0xdf8a870339e00962
sd x10, 32(x9)
li x10, 0x1d7407e2b65fdf1
sd x10, 40(x9)
li x10, 0x21a61941d31180cd
sd x10, 48(x9)
li x10, 0xdf4a7ed65070435d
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
c.addi x17, 10
fsub.s f17, f19, f17, dyn
csrrs x19, fflags, x0
fli.s f18, 0x1.0p-4
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
addi x14, x17, -275
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fltq.d x19, f16, f18
csrrs x15, fflags, x0
li x8, 2415919040
c.lw x15, 16(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, rne
csrrs x16, fflags, x0
li x8, 2415919051
flw f18, 13(x8)
csrrs x18, fflags, x0
li x9, 2415919037
sw x20, 9(x9)
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x17, x14
fsgnjx.s f13, f20, f19
csrrs x18, fflags, x0
csrrci x19, mtval2, 24
fnmsub.s f13, f13, f16, f18, rup
csrrs x18, fflags, x0
fmaxm.d f17, f15, f16
csrrs x17, fflags, x0
mulw x15, x14, x16
fli.d f19, 1.25
csrrs x18, fflags, x0
c.andi x13, -20
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x16, x17
li x2, 2415919064
c.lwsp x14, 4(sp)
fence.i
fence.i
c.lui x13, 0xd
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.wu.d x17, f13, dyn
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x18, x16
c.and x15, x13
fnmadd.d f17, f13, f19, f19, dyn
csrrs x14, fflags, x0
fence.i
li x9, 2415919041
lw x13, 6(x9)
fcvt.wu.s x17, f15, rmm
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x11)
fmaxm.s f19, f16, f14
csrrs x19, fflags, x0
srlw x17, x17, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x20, x15, x20
li x2, 2415919032
c.lwsp x19, 12(sp)
fminm.d f20, f13, f16
csrrs x15, fflags, x0
feq.s x13, f18, f17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
c.nop
fsgnjx.d f18, f20, f15
csrrs x14, fflags, x0
fltq.d x20, f14, f16
csrrs x14, fflags, x0
fcvt.s.d f17, f19, dyn
csrrs x14, fflags, x0
c.slli x15, 59
fsgnjx.d f16, f19, f19
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rmm
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x13, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 27
mulhu x16, x14, x15
li x11, 2415919050
lbu x20, 11(x11)
slt x18, x13, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 10
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x13, x17, 1516
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, 970
remw x18, x18, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x17, x19, 53
li x10, 2415919051
lbu x14, 15(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x17, x18, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3872218865254776022 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -218789520221716604 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x16
add x18, x17, x18
fcvt.d.l f17, x14, rdn
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x14
fltq.d x15, f20, f14
csrrs x20, fflags, x0
fmv.x.d x17, f14
csrrs x13, fflags, x0
fence io, io
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rne
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, rne
csrrs x14, fflags, x0
li x9, 2415919057
sw x18, 14(x9)
li x20, 2020567952541890292
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval, x20
lui x13, 888832
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 24
fcvt.d.lu f14, x20, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 14(x12)
fence.i
fcvt.d.lu f19, x14, rup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x18, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand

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
