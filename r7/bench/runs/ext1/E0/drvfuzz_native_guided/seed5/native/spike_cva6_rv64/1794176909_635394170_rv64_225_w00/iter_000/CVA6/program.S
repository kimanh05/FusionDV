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
li x13, 0x218adf549ead5593
li x14, 0xc0f624e62755076b
li x15, 0xbc5e58046fb5d2c
li x16, 0x5f2af500b65e396d
li x17, 0x19bfb211086ee9cf
li x18, 0x48e1355d54b9ed3d
li x19, 0x6f8277deb4de03bc
li x20, 0x3cb53902c8c4785c
li x8, 0xafc479f177c5f8e5
fmv.d.x f13, x8
li x8, 0x768f36e5dd40047c
fmv.d.x f14, x8
li x8, 0x7762cd1cc51215ea
fmv.d.x f15, x8
li x8, 0x4d51378df6e6f8f7
fmv.d.x f16, x8
li x8, 0xad28d74d998dbc68
fmv.d.x f17, x8
li x8, 0x29b21d199b662457
fmv.d.x f18, x8
li x8, 0x4cda9e9064ab0b71
fmv.d.x f19, x8
li x8, 0xdd3ddec59d1843aa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x40d44deead97b365
sd x10, 0(x9)
li x10, 0xb640f14f7b6a517a
sd x10, 8(x9)
li x10, 0x40d19d87f78c188d
sd x10, 16(x9)
li x10, 0xf2e48670f946b754
sd x10, 24(x9)
li x10, 0xcb530396e4f2c306
sd x10, 32(x9)
li x10, 0x67b49becb545def0
sd x10, 40(x9)
li x10, 0xed5211e6a0942d08
sd x10, 48(x9)
li x10, 0xfad18447e644568d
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
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x18, x18
fminm.d f15, f18, f20
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
slt x19, x19, x14
mulw x16, x17, x13
divuw x15, x20, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rdn
csrrs x14, fflags, x0
flt.s x18, f19, f19
csrrs x19, fflags, x0
divuw x17, x19, x14
fle.d x15, f18, f16
csrrs x16, fflags, x0
fmul.s f13, f19, f19, rup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x18, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 903
c.subw x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f15, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x19, x15, x17
fleq.s x14, f20, f17
csrrs x15, fflags, x0
fence.i
froundnx.d f13, f15, rmm
csrrs x17, fflags, x0
li x2, 2415919056
c.sdsp x13, 0(sp)
fcvt.wu.d x14, f13, dyn
csrrs x19, fflags, x0
fcvt.s.wu f18, x18, rne
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f17, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f17, x13, rmm
csrrs x16, fflags, x0
c.srai x14, 33
fsgnj.d f18, f13, f15
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x12)
c.nop
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x14, -597
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
csrrci x20, frm, 22
fsgnj.d f13, f17, f14
csrrs x16, fflags, x0
srai x14, x13, 53
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x17, x13, x14
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x20, fflags, x0
li x9, 2415919058
c.sw x15, 8(x9)
fmaxm.d f14, f13, f20
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x17, x19, x13
fltq.s x14, f18, f20
csrrs x20, fflags, x0
fence.i
feq.d x15, f20, f14
csrrs x13, fflags, x0
addi x18, x15, -1949
c.addiw x17, -8
fence.i
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 5(x9)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.wu f17, x17
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -10
fnmadd.s f19, f19, f15, f15, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1439239765 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.w f15, x16
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x15
fmaxm.s f15, f16, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f13, f19, f18, dyn
csrrs x14, fflags, x0
li x12, 2415919047
lw x19, 5(x12)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x10)
fminm.d f18, f18, f17
csrrs x19, fflags, x0
li x9, 2415919063
lb x15, 9(x9)
remuw x13, x20, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, 13
flt.s x17, f20, f13
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmax.d f19, f15, f13
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x14, x20, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 5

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
