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
li x13, 0xbd5361c3940baba0
li x14, 0x4f0212cdc1c289d2
li x15, 0xb1f912e5a690e566
li x16, 0xae2fde04b44f8af2
li x17, 0x984b4dadfa83c02c
li x18, 0xebde0ca9abc9b874
li x19, 0x38246c9f21ce6e8a
li x20, 0x314e37c25bf97bb5
li x8, 0x8ebc325577afe662
fmv.d.x f13, x8
li x8, 0x9ef37debd78fdbbb
fmv.d.x f14, x8
li x8, 0x5d826a424d6985a0
fmv.d.x f15, x8
li x8, 0x7eb1849fc6db4210
fmv.d.x f16, x8
li x8, 0x11dde08d3b3eaa6b
fmv.d.x f17, x8
li x8, 0x75055b4e43afa8cb
fmv.d.x f18, x8
li x8, 0x283dc1c6423b80be
fmv.d.x f19, x8
li x8, 0x6e1cb97b66c84292
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8b0d8557e79805c2
sd x10, 0(x9)
li x10, 0x680e404f2e15b72c
sd x10, 8(x9)
li x10, 0x2650d76723240260
sd x10, 16(x9)
li x10, 0x7a674c62a1add78
sd x10, 24(x9)
li x10, 0x44401cd3f2f79160
sd x10, 32(x9)
li x10, 0x37184a579c569457
sd x10, 40(x9)
li x10, 0x8e9801869e6faf47
sd x10, 48(x9)
li x10, 0x38a6cefce645644f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 9(x11)
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x15, x14, -1630
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 16(sp)
fence.i
fence.i
div x20, x13, x15
fsub.s f20, f16, f18, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrci x16, time, 26
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 6(x10)
csrrs x14, fflags, x0
fsqrt.d f14, f14, rtz
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x18, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add x15, x17, x20
fence.i
li x2, 2415919057
c.ldsp x17, 0(sp)
mulh x14, x13, x18
mulw x14, x13, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x15, x14
mulw x18, x20, x20
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 5(x8)
csrrs x17, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 19
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x16
div x19, x17, x13
fmsub.s f13, f19, f15, f13, rup
csrrs x18, fflags, x0
fcvtmod.w.d x13, f19, rtz
csrrs x17, fflags, x0
mulh x19, x18, x16
fcvt.d.lu f20, x14, dyn
csrrs x19, fflags, x0
fsub.s f18, f16, f14, dyn
csrrs x13, fflags, x0
c.lui x15, 0x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
lui x17, 897024
fmax.s f13, f18, f13
csrrs x15, fflags, x0
fcvt.wu.s x19, f19, rup
csrrs x17, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 5(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -12
sllw x20, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
flt.d x17, f20, f16
csrrs x16, fflags, x0
li x2, 2415919062
c.ldsp x18, 0(sp)
fnmsub.s f13, f17, f20, f14, dyn
csrrs x13, fflags, x0
fminm.s f17, f14, f19
csrrs x16, fflags, x0
fclass.s x18, f19
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 36
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x17, x13, x13
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 16(x8)
csrrs x14, fflags, x0
fcvt.s.w f20, x15, rne
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x19, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f20, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x18, x13, x17
fmsub.d f15, f13, f13, f14, rdn
csrrs x18, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x10)
fcvt.d.lu f16, x14, rtz
csrrs x15, fflags, x0
feq.s x20, f17, f20
csrrs x16, fflags, x0
fence.i
fence.i
fence.i
fnmsub.s f13, f15, f14, f20, rne
csrrs x13, fflags, x0
csrrci x19, instret, 28
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
remuw x18, x19, x17
c.li x16, -22
fcvt.s.wu f13, x17, rdn
csrrs x17, fflags, x0
ori x15, x20, 1932
fsub.s f18, f18, f16, rup
csrrs x14, fflags, x0
li x9, 2415919032
sh x19, 13(x9)
fcvt.d.wu f15, x14
csrrs x19, fflags, x0
c.addi16sp sp, 16
sll x19, x14, x16
fli.s f18, 2.5
csrrs x20, fflags, x0
fence.i
li x11, 2415919068
fsw f18, 14(x11)
csrrs x15, fflags, x0
c.lui x14, 0x2
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x17, x16
fli.s f20, inf
csrrs x16, fflags, x0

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
