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
li x13, 0x29a535db195390cb
li x14, 0x60bf7077feb46b77
li x15, 0xf1aba46f34762e4e
li x16, 0x96f0c82c804216a4
li x17, 0x96b4db79d7ecff2b
li x18, 0x43aa0be9f11722a8
li x19, 0x72167eff3cc30ec8
li x20, 0xc3ffff2e1f14f43d
li x8, 0x8e8a066c44c32ae4
fmv.d.x f13, x8
li x8, 0x75e9f9970b8b63de
fmv.d.x f14, x8
li x8, 0x353c0a0ec48ac2c5
fmv.d.x f15, x8
li x8, 0x9d961e622ef919d3
fmv.d.x f16, x8
li x8, 0x817f923ba1e3ff81
fmv.d.x f17, x8
li x8, 0xe4a10cb776514ad0
fmv.d.x f18, x8
li x8, 0x1ac147b76a4eed9e
fmv.d.x f19, x8
li x8, 0x1eb1f55cfdbd58ad
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc8692840eaad9806
sd x10, 0(x9)
li x10, 0x36e434ea1282870
sd x10, 8(x9)
li x10, 0x12ebf49565624429
sd x10, 16(x9)
li x10, 0xb6580d7f44d0118e
sd x10, 24(x9)
li x10, 0xa31bfb5476fb5532
sd x10, 32(x9)
li x10, 0x17a5f46d082e3d0d
sd x10, 40(x9)
li x10, 0x8d0eeee52ac35209
sd x10, 48(x9)
li x10, 0x1fa540e75c0a0796
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 11(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f14, f14, f15
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3605154224 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2553095264 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x15
fle.s x17, f13, f18
csrrs x13, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
c.addw x13, x14
lui x16, 393216
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f15, f20, f14
csrrs x13, fflags, x0
remu x13, x15, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, dyn
csrrs x18, fflags, x0
fclass.d x14, f17
csrrs x19, fflags, x0
c.add x15, x20
fsgnj.d f20, f19, f15
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x19, f20, f17
csrrs x15, fflags, x0
fmadd.d f14, f16, f20, f16, rmm
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x20, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x13, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x18
fence.i
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x17, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
addi x13, x17, -1479
fmin.s f20, f17, f18
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919038
c.sd x13, 0(x11)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -8882687827936295448 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3652229931553065734 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x20
csrrs x13, fflags, x0
subw x14, x15, x20
feq.s x20, f17, f15
csrrs x17, fflags, x0
sra x19, x15, x13
c.sub x14, x14
remuw x18, x16, x13
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x12)
li x2, 2415919060
c.sdsp x17, 16(sp)
srli x17, x18, 5
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x17, x19
fmax.d f20, f17, f13
csrrs x20, fflags, x0
li x10, 2415919068
sh x19, 8(x10)
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f19, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1678297419375709305
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrc x15, mscratch, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x17
li x12, 2415919041
flw f13, 16(x12)
csrrs x14, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x17, x18, x20
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x19, x19, x20
remw x13, x15, x13
sraiw x15, x18, 31
fsqrt.d f13, f18, rmm
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x13, x19, -988
fmul.d f20, f20, f15, rne
csrrs x19, fflags, x0
fleq.d x15, f18, f16
csrrs x19, fflags, x0
mulhsu x16, x18, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fround.d f19, f18, rtz
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
flt.d x14, f15, f19
csrrs x20, fflags, x0
c.lui x13, 0x7
sltu x17, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
div x17, x17, x18
fleq.d x16, f17, f20
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addw x15, x14
li x19, 1956460076326596336
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval, x19
fnmadd.s f16, f15, f19, f15, dyn
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 32
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x13, x15
or x17, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup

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
