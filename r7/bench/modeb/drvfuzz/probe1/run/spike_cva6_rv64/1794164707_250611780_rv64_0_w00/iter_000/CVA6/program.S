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
li x13, 0xb223e673fec49e17
li x14, 0x588f95a0d8c0d6f8
li x15, 0xa5cf1f5064dffbe1
li x16, 0xfe20d6d6a41e704c
li x17, 0x1d023edbb108453f
li x18, 0x493bba38b179b557
li x19, 0x5de2b53cd17442d1
li x20, 0x388cba446f523a60
li x8, 0x713260f7be89bc9a
fmv.d.x f13, x8
li x8, 0xcc95f8c919c0b777
fmv.d.x f14, x8
li x8, 0x116d1a65bdb9a156
fmv.d.x f15, x8
li x8, 0x420fc86ffe691e93
fmv.d.x f16, x8
li x8, 0xb49a11c4749d045c
fmv.d.x f17, x8
li x8, 0x6303d133080dde42
fmv.d.x f18, x8
li x8, 0xa169c78e909d639f
fmv.d.x f19, x8
li x8, 0xa63ee7e70c5f00c6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc32aad7331a369d4
sd x10, 0(x9)
li x10, 0x770b3269213f0a07
sd x10, 8(x9)
li x10, 0xef2d45a12c248013
sd x10, 16(x9)
li x10, 0x16eb48c36aca0de
sd x10, 24(x9)
li x10, 0xc1e0f81d648f98b4
sd x10, 32(x9)
li x10, 0x71e4eb29fdb203ab
sd x10, 40(x9)
li x10, 0xae4d8d9314a15a6d
sd x10, 48(x9)
li x10, 0x5ca53fbb7e142380
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f15, x17
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
mulhu x18, x14, x19
fmin.s f17, f20, f20
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fence.i
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x15, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, rtz
csrrs x15, fflags, x0
c.li x13, 11
li x16, 0 # SDModel boundary_value: integer boundary operand
slt x19, x16, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x18
fsgnjn.s f18, f17, f15
csrrs x15, fflags, x0
fleq.d x18, f15, f17
csrrs x18, fflags, x0
fence.i
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f19, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f13, f14, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x17, fflags, x0
c.andi x15, 13
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x14
c.mv x18, x16
froundnx.s f14, f14, dyn
csrrs x15, fflags, x0
fmv.x.w x13, f18
csrrs x16, fflags, x0
fdiv.s f16, f16, f16, dyn
csrrs x18, fflags, x0
sltiu x19, x13, 621
fence.i
fmaxm.s f20, f19, f15
csrrs x18, fflags, x0
fsub.s f20, f15, f17, dyn
csrrs x14, fflags, x0
li x10, 2415919046
lwu x20, 3(x10)
sltiu x17, x17, 1601
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x14
li x2, 2415919060
c.sdsp x19, 16(sp)
li x9, 2415919042
sd x13, 6(x9)
fence.i
addw x20, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x20, f17, rdn
csrrs x17, fflags, x0
li x10, 2415919049
flw f18, 12(x10)
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x15, x17
li x12, 2415919033
sw x17, 12(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x17
li x2, 2415919050
c.ldsp x14, 16(sp)
fmv.x.d x19, f18
csrrs x14, fflags, x0
c.srai x15, 35
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f18, f20, f15
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x13, x14, x13
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
mul x20, x14, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 11(x9)
li x9, 2415919067
c.ld x15, 16(x9)
c.addiw x19, -1
fsub.d f19, f14, f14, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f14, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x17, fflags, x0
fmadd.d f14, f17, f17, f17, rup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x17, time, 19
fence.i
mulw x13, x16, x20
fence.i
fnmsub.s f13, f20, f20, f18, dyn
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 0
remuw x19, x13, x14
fcvt.d.lu f13, x18, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x15, f16, f14
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x18, x15, x13
remuw x20, x16, x18
addi x14, x14, -1468
fmv.w.x f19, x19
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, rup
csrrs x19, fflags, x0
fcvt.d.wu f15, x15
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fnmsub.s f19, f19, f14, f15, rdn
csrrs x16, fflags, x0
fadd.s f19, f18, f17, dyn
csrrs x15, fflags, x0
sraw x18, x17, x17
c.lui x18, 0xfffed
fmul.d f16, f17, f17, dyn
csrrs x13, fflags, x0
divu x20, x13, x14
fsub.s f16, f17, f14, rmm
csrrs x13, fflags, x0
fmul.d f16, f20, f17, rup
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x13, x18, x13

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
