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
li x13, 0x71743f72cd852a28
li x14, 0x933320892719923f
li x15, 0x76a68a9737cd972e
li x16, 0x77ab9303e0f576f4
li x17, 0x94dcc0f87f89b64f
li x18, 0xa37c7f23489986e8
li x19, 0xfc4de004665a416
li x20, 0xf6b904ac8b2e029a
li x8, 0xb5871e32325d285b
fmv.d.x f13, x8
li x8, 0x57e1b2346ef702ef
fmv.d.x f14, x8
li x8, 0xfc4e391a06e26ee0
fmv.d.x f15, x8
li x8, 0x6594dca0de5412db
fmv.d.x f16, x8
li x8, 0x19cf678dac90cef4
fmv.d.x f17, x8
li x8, 0xc90db66f1920f20b
fmv.d.x f18, x8
li x8, 0xc4e6b62e6e839502
fmv.d.x f19, x8
li x8, 0xf1f36fc4bccd4de
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x11a5a33c12bc7520
sd x10, 0(x9)
li x10, 0xd91742953fffe71b
sd x10, 8(x9)
li x10, 0xb80d4ac0a05f1a9f
sd x10, 16(x9)
li x10, 0x270f4ba8ce39467d
sd x10, 24(x9)
li x10, 0x71a3daf401bc894
sd x10, 32(x9)
li x10, 0xe6d97053d00f55ed
sd x10, 40(x9)
li x10, 0x9b44958c0bb4f7a0
sd x10, 48(x9)
li x10, 0x987e865471c7db5b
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
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x17, x18, 27
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x20
divu x18, x14, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x18, x13, 1814
li x18, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x15
fence.i
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f14, f14, f18, rmm
csrrs x13, fflags, x0
fmaxm.d f16, f19, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, dyn
csrrs x19, fflags, x0
fltq.s x19, f15, f20
csrrs x14, fflags, x0
fcvt.wu.s x20, f14, dyn
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
fcvt.lu.s x17, f16, rdn
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x19, x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x18, x16, x19
or x17, x18, x17
li x10, 2415919040
c.ld x14, 8(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
addw x15, x15, x20
c.andi x15, -26
fmaxm.d f19, f19, f15
csrrs x15, fflags, x0
fcvt.lu.d x16, f18, rmm
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
mul x19, x19, x19
c.ebreak
fence.i
fmax.d f18, f16, f17
csrrs x16, fflags, x0
feq.s x18, f19, f17
csrrs x18, fflags, x0
fcvt.l.s x15, f16, dyn
csrrs x18, fflags, x0
li x14, 3883164015445421628
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, instret, x14
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 8(x8)
fadd.s f17, f17, f18, rmm
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x15, f17, f13
csrrs x19, fflags, x0
fmin.s f13, f14, f17
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x19
divuw x18, x18, x17
fsub.s f18, f16, f16, rne
csrrs x19, fflags, x0
fcvt.s.wu f18, x18, dyn
csrrs x17, fflags, x0
fence.i
c.mv x13, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 10
li x14, 4
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x20, frm, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f19, f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
fsgnjx.s f16, f20, f13
csrrs x20, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 12(sp)
mulhsu x17, x18, x17
fmax.s f16, f20, f14
csrrs x20, fflags, x0
c.add x16, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 16(x10)
c.sub x15, x15
fcvt.d.lu f14, x15, rne
csrrs x17, fflags, x0
fminm.d f18, f18, f14
csrrs x13, fflags, x0
csrrci x20, fflags, 15
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x13, fflags, x0
fli.s f13, 0x1.0p-8
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, rne
csrrs x14, fflags, x0
c.mv x19, x18
fleq.s x14, f17, f17
csrrs x15, fflags, x0
fmaxm.d f20, f18, f16
csrrs x15, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x20, x14, -1798
fleq.s x14, f20, f19
csrrs x18, fflags, x0
fminm.d f14, f19, f13
csrrs x14, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x17, x20
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f17, f13, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.s f17, f20, f18
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x20, x19, x16
fsgnjn.d f13, f16, f17
csrrs x13, fflags, x0
fence.i
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 3(x11)
fence.i
fmaxm.d f15, f20, f20
csrrs x20, fflags, x0
fsgnj.d f14, f15, f15
csrrs x20, fflags, x0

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
