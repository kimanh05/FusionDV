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
li x13, 0xf3b91a23c78c1ecd
li x14, 0x336e81335d75d7d7
li x15, 0xda0729ebb08ccf50
li x16, 0x7f37f5d4abd87f84
li x17, 0xe80c3824b9fd2829
li x18, 0x82814cffda474420
li x19, 0xb9298fd36c56d169
li x20, 0x8a8e7c946a14eab2
li x8, 0x165a32d7ecf78f03
fmv.d.x f13, x8
li x8, 0x3e597d54eacbb4ba
fmv.d.x f14, x8
li x8, 0x5360d16e073e4545
fmv.d.x f15, x8
li x8, 0xa421b66a77cc2012
fmv.d.x f16, x8
li x8, 0xb9f61d50e8d39a61
fmv.d.x f17, x8
li x8, 0xac6cc09e5b95066d
fmv.d.x f18, x8
li x8, 0xdc1cbd6ff28cfae
fmv.d.x f19, x8
li x8, 0x7d773434514afe2c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa64b96ee2958a516
sd x10, 0(x9)
li x10, 0x55b3880a6e0fcfc9
sd x10, 8(x9)
li x10, 0xc6ed945385725650
sd x10, 16(x9)
li x10, 0xf8eb50e583184395
sd x10, 24(x9)
li x10, 0x50a7cede705d78ee
sd x10, 32(x9)
li x10, 0x1e95c0094b045614
sd x10, 40(x9)
li x10, 0x42f3b1da5487c080
sd x10, 48(x9)
li x10, 0x29ab5dac235f3174
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fround.s f14, f14, rmm
csrrs x13, fflags, x0
csrrwi x13, mtval, 4
c.srai x15, 52
fminm.s f16, f16, f13
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x15
li x2, 2415919056
c.ldsp x14, 16(sp)
fmin.s f18, f20, f20
csrrs x16, fflags, x0
fence.i
fle.d x18, f18, f17
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x18, fflags, x0
fli.s f15, 0.25
csrrs x14, fflags, x0
fence.i
divw x15, x16, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x17, x17, 960
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fence.tso
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x13, x18
sra x14, x20, x15
froundnx.d f19, f18, rmm
csrrs x17, fflags, x0
fmax.d f20, f19, f18
csrrs x15, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 13(x11)
c.lui x14, 0x7
fence.i
slti x20, x19, 1668
fmul.s f17, f18, f20, rmm
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x14, f20, f20
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x18, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
xori x14, x14, -235
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f13, f18, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.slli x20, 10
c.lui x20, 0x6
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x16
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fleq.d x17, f17, f16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x12)
fence.i
fminm.s f15, f14, f15
csrrs x20, fflags, x0
fmul.d f14, f16, f18, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
addiw x14, x20, -1530
c.xor x15, x14
c.srai x13, 40
fence.i
li x11, 2415919034
lhu x18, 1(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fmin.d f13, f19, f18
csrrs x19, fflags, x0
fence.i
li x11, 2415919047
lh x13, 7(x11)
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -10
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, rne
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x15, f17, f15
csrrs x18, fflags, x0
c.lui x14, 0xe
mulhu x16, x14, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 6
fmv.x.d x14, f16
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2071741548 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.w f15, x13
csrrs x13, fflags, x0
fcvt.lu.s x20, f18, dyn
csrrs x20, fflags, x0
mulhu x16, x16, x14
fcvtmod.w.d x14, f13, rtz
csrrs x16, fflags, x0
li x11, 2415919049
flw f15, 3(x11)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f15, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x17, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f17, f19, f13, rup
csrrs x17, fflags, x0
fle.s x20, f14, f17
csrrs x20, fflags, x0
li x18, 91
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x18, fcsr, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x15, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x19
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 6(x10)
fnmsub.d f15, f16, f19, f18, dyn
csrrs x19, fflags, x0
fclass.d x19, f13
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x20
fmaxm.s f15, f20, f16
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
fmv.d.x f18, x15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x18, x19
li x2, 2415919033
c.lwsp x16, 4(sp)
fence.i
ori x15, x15, 188
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x17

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
