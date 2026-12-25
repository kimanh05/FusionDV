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
li x13, 0x2d127569c246d52b
li x14, 0x8cc4ff8ffd9b69f6
li x15, 0xd12f3367ec087bcb
li x16, 0x7ebfb2e0626f9179
li x17, 0x45ecbdbeccb4f3e6
li x18, 0xddc954b8268a1e8e
li x19, 0xdc22ec15fb6b7934
li x20, 0x89cd8cbf19073c0d
li x8, 0xc695a15b511653cb
fmv.d.x f13, x8
li x8, 0xb12cc62f37074ea6
fmv.d.x f14, x8
li x8, 0x6ba9422c054bee94
fmv.d.x f15, x8
li x8, 0x31683424d3c730d9
fmv.d.x f16, x8
li x8, 0x989ac57c879ec66d
fmv.d.x f17, x8
li x8, 0x9f1e1404f2d00390
fmv.d.x f18, x8
li x8, 0x4e6c85dbc1066dc9
fmv.d.x f19, x8
li x8, 0x9e6834c6ed3a9d2e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe20476fa5e6d098a
sd x10, 0(x9)
li x10, 0x36a101f397594657
sd x10, 8(x9)
li x10, 0x63f6223055120a03
sd x10, 16(x9)
li x10, 0xe3d3d77af32969d9
sd x10, 24(x9)
li x10, 0x235883e445399ac6
sd x10, 32(x9)
li x10, 0x1a53b1ed9a1e01c2
sd x10, 40(x9)
li x10, 0xe96c02bfcdf7f1e0
sd x10, 48(x9)
li x10, 0x365a0515d1d24575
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
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x15, rtz
csrrs x15, fflags, x0
xori x19, x17, 747
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f14, f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f20, f18, f16
csrrs x15, fflags, x0
fadd.s f19, f16, f15, rdn
csrrs x16, fflags, x0
c.slli x20, 63
li x12, 2415919064
c.lw x14, 8(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x18
srliw x18, x19, 5
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 20
fltq.s x20, f17, f17
csrrs x17, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x16, f19, f16
csrrs x18, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x17, x20
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrsi x14, time, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
sub x19, x17, x16
c.slli x19, 45
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 0(x11)
c.slli x13, 50
remu x15, x18, x14
fence.i
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x15
subw x17, x16, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2678979268285306071 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1568806676709909465 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919057
lwu x13, 8(x8)
fclass.d x16, f15
csrrs x14, fflags, x0
fleq.d x15, f17, f14
csrrs x15, fflags, x0
mulh x16, x20, x16
c.add x13, x19
fnmsub.d f17, f18, f17, f18, dyn
csrrs x19, fflags, x0
mulh x19, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.d x19, f14, f18
csrrs x20, fflags, x0
addi x20, x13, 1258
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, dyn
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -1
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
slti x14, x20, 1283
fnmadd.d f19, f19, f19, f20, dyn
csrrs x13, fflags, x0
lui x17, 598016
feq.s x16, f16, f14
csrrs x14, fflags, x0
fcvt.d.l f13, x14, rtz
csrrs x18, fflags, x0
fnmsub.s f19, f17, f14, f15, dyn
csrrs x19, fflags, x0
fmsub.d f15, f14, f17, f15, dyn
csrrs x16, fflags, x0
fli.s f15, 0x1.0p-3
csrrs x18, fflags, x0
fli.s f18, 256.0
csrrs x19, fflags, x0
c.mv x17, x18
fence.i
fence.i
c.add x14, x15
mulhu x15, x13, x15
fcvt.s.lu f18, x19, dyn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mul x16, x13, x17
fround.s f18, f18, dyn
csrrs x15, fflags, x0
li x17, 4609422075061753732
csrrs x15, dscratch0, x17
remw x16, x16, x14
c.addiw x15, -10
fleq.s x19, f19, f19
csrrs x13, fflags, x0
c.addw x13, x15
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x19
fli.d f14, 0x1.0p-7
csrrs x16, fflags, x0
c.or x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x14, x15, x20
froundnx.s f13, f17, rdn
csrrs x19, fflags, x0
fence.i
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x15, x19
fmaxm.d f18, f14, f17
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 8
fmadd.d f18, f20, f19, f18, dyn
csrrs x15, fflags, x0
fround.d f13, f19, rdn
csrrs x15, fflags, x0
mulhu x19, x17, x13
fli.d f15, 0x1.0p-8
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x13, x17
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 14(x8)
c.slli x13, 53
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3914809421 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f13, f20 # Post data-sensitive cleanup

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
