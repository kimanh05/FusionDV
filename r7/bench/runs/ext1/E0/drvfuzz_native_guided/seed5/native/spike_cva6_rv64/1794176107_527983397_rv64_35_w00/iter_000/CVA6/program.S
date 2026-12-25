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
li x13, 0x1844ec1ec8a9dde6
li x14, 0x5dfad4053866d53a
li x15, 0x36e80f6aa777f02e
li x16, 0x39e1eab0e42e5420
li x17, 0xed61ba2a6c4e2ffb
li x18, 0x9e7ea57934c7933a
li x19, 0x68a03a63d97fe8da
li x20, 0x195c046e842055f
li x8, 0xed77bbdfde0e2ecb
fmv.d.x f13, x8
li x8, 0xdf51ce3ad5cc18fa
fmv.d.x f14, x8
li x8, 0xe084f7b5575f0d11
fmv.d.x f15, x8
li x8, 0xf1b9be18dee98a51
fmv.d.x f16, x8
li x8, 0x45011f2470b1716
fmv.d.x f17, x8
li x8, 0xb2a50a7c19420856
fmv.d.x f18, x8
li x8, 0x6c204069422dda91
fmv.d.x f19, x8
li x8, 0xed766f822bc58a40
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeb610cf458fc725
sd x10, 0(x9)
li x10, 0xb7c18cf5c5f449ea
sd x10, 8(x9)
li x10, 0x1de5decbb9fa757f
sd x10, 16(x9)
li x10, 0x668985dc54490aba
sd x10, 24(x9)
li x10, 0xc4c93860034ac420
sd x10, 32(x9)
li x10, 0x9d73de9e9965f02
sd x10, 40(x9)
li x10, 0x9dcdff4f8f6bdd97
sd x10, 48(x9)
li x10, 0x6f930a875ea3198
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
fsgnj.d f15, f13, f16
csrrs x19, fflags, x0
sltu x17, x18, x13
c.ebreak
mulhsu x15, x20, x18
c.add x13, x17
fcvtmod.w.d x16, f19, rtz
csrrs x19, fflags, x0
fsgnj.s f16, f18, f18
csrrs x19, fflags, x0
fence.i
fence.i
li x13, -7027125446525128232
csrrc x15, dpc, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x13, f13, f19
csrrs x20, fflags, x0
c.xor x14, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
sll x18, x13, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x14, x14
fltq.d x20, f13, f15
csrrs x20, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
fmaxm.d f14, f13, f15
csrrs x16, fflags, x0
froundnx.d f19, f18, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x13, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x15
fnmadd.s f16, f20, f15, f13, rne
csrrs x13, fflags, x0
fsub.s f20, f14, f20, rmm
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x17, fflags, x0
mulhsu x20, x14, x20
fsqrt.d f13, f16, rup
csrrs x15, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x16, x18
c.srai x14, 6
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fclass.s x19, f17
csrrs x14, fflags, x0
fnmadd.s f13, f13, f13, f20, dyn
csrrs x18, fflags, x0
fminm.s f14, f18, f18
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x13
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x13, x18
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x15, x13, -785
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x18
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f17, f16, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 2(x11)
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 23
sll x20, x15, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -10
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x15, x17
fsgnj.d f14, f18, f18
csrrs x20, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 7(x8)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x15, x13, x18
fminm.s f19, f18, f14
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 18
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x16, 49
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 11(x9)
fmin.s f18, f20, f19
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x19, x19, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
mulh x14, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x20, x13
c.srli x15, 11
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x14, x18
c.or x14, x14
fence.tso
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
fdiv.d f13, f17, f15, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x18
fminm.s f20, f16, f15
csrrs x15, fflags, x0
li x12, 2415919037
flw f16, 0(x12)
csrrs x17, fflags, x0
c.li x15, -11
c.addi16sp sp, 16
fnmadd.s f15, f20, f15, f17, dyn
csrrs x13, fflags, x0
fence.i
c.or x13, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x13, x13
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x17, x18
fcvt.lu.s x19, f15, rup
csrrs x13, fflags, x0
fmaxm.d f15, f14, f20
csrrs x13, fflags, x0
c.and x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x15, dyn
csrrs x18, fflags, x0
fmax.s f16, f18, f15
csrrs x18, fflags, x0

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
