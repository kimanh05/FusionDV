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
li x13, 0x531c2bf7087ff520
li x14, 0x1421144a473ee94d
li x15, 0x1a2ed37468a2beff
li x16, 0x73268ee8d086d5a5
li x17, 0xb533df547b174382
li x18, 0x43300190268b517b
li x19, 0x6044495f5bf95451
li x20, 0xa890382b676bcd6b
li x8, 0x76faf43aa804b5bc
fmv.d.x f13, x8
li x8, 0x3e7856cc4ac95b45
fmv.d.x f14, x8
li x8, 0xddb36a42889d39cc
fmv.d.x f15, x8
li x8, 0x31371f8d256a2480
fmv.d.x f16, x8
li x8, 0x7d4d07bf4ccb18f7
fmv.d.x f17, x8
li x8, 0x5038d226c9b91350
fmv.d.x f18, x8
li x8, 0xbc6d50324c0474a4
fmv.d.x f19, x8
li x8, 0x21879de6b689a7bc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4137f3f4bd2e4732
sd x10, 0(x9)
li x10, 0xae4d4b015d0aaf6f
sd x10, 8(x9)
li x10, 0xb07416e698e8c7fa
sd x10, 16(x9)
li x10, 0x1c70eaa5bc31ea77
sd x10, 24(x9)
li x10, 0x8980275dafbc497b
sd x10, 32(x9)
li x10, 0xfedeca9e12f64930
sd x10, 40(x9)
li x10, 0x73b33cb018b0458b
sd x10, 48(x9)
li x10, 0xf91a05094be5f934
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 5(x8)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x15
li x9, 2415919059
c.ld x15, 0(x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x19, x13
slli x13, x13, 53
fmul.s f13, f18, f20, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3074872477 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 87240334 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
fmv.x.d x13, f18
csrrs x15, fflags, x0
divu x18, x16, x18
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rmm
csrrs x15, fflags, x0
fence.i
fsgnjn.d f16, f20, f20
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
slliw x17, x17, 8
srl x14, x19, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x18, f16, f20
csrrs x20, fflags, x0
c.slli x17, 51
fclass.d x19, f14
csrrs x19, fflags, x0
fence.i
fence.i
li x9, 2415919039
lh x14, 15(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x19, x13, 350
csrrci x18, mcause, 7
csrrsi x18, frm, 0
csrrsi x16, dpc, 25
fmaxm.s f20, f16, f19
csrrs x19, fflags, x0
mulw x18, x14, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
and x15, x19, x14
fmaxm.d f20, f15, f18
csrrs x14, fflags, x0
li x11, 2415919051
sh x13, 16(x11)
fsgnj.d f15, f15, f14
csrrs x16, fflags, x0
fcvt.s.wu f13, x16, dyn
csrrs x14, fflags, x0
remuw x16, x14, x18
sltiu x18, x17, -1256
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 8(x12)
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x17, x16, -1692
fli.d f14, 2.0
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x17
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rdn
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.d f13, f15, f19
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, rmm
csrrs x19, fflags, x0
c.addiw x14, -3
sltiu x16, x16, -1426
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x15, x18
remu x16, x13, x17
div x17, x15, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, rtz
csrrs x19, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f18, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f17, f19, f14
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.lu f16, x18, dyn
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x13, rmm
csrrs x15, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 4(sp)
fleq.s x18, f14, f13
csrrs x14, fflags, x0
xor x16, x19, x18
li x12, 2415919049
lbu x14, 9(x12)
fcvt.l.d x19, f20, rne
csrrs x20, fflags, x0
fcvt.l.s x15, f17, dyn
csrrs x14, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 11(x11)
csrrs x20, fflags, x0
li x16, 5615016929469268928
csrrw x19, mtval2, x16
c.or x14, x15
fmax.s f20, f13, f20
csrrs x15, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f13, f13, f13, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x20, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -21
fcvt.l.s x19, f16, rtz
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x17
fcvt.d.lu f15, x15, dyn
csrrs x17, fflags, x0
c.andi x15, 21
froundnx.s f20, f18, rne
csrrs x18, fflags, x0
fsgnjn.d f14, f14, f19
csrrs x20, fflags, x0
c.li x16, -6
fcvt.s.w f14, x15, dyn
csrrs x15, fflags, x0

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
