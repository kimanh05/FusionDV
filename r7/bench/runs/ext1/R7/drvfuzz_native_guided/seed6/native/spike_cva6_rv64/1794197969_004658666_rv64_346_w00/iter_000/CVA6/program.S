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
li x13, 0xb9feb0efa613538e
li x14, 0x67fbfd1798621742
li x15, 0xe04c5492618272c3
li x16, 0x537f3ffe8ecb7242
li x17, 0x3dffe17980235993
li x18, 0xd82caf6bfbf555fb
li x19, 0xe7700ae15d642d0b
li x20, 0xaafac8f7475627fb
li x8, 0x712fc6e45fa49a3a
fmv.d.x f13, x8
li x8, 0x65a0f087dfed93b4
fmv.d.x f14, x8
li x8, 0x287d8d247c574443
fmv.d.x f15, x8
li x8, 0x5296d12906bc7ef6
fmv.d.x f16, x8
li x8, 0xb5e84528de021d39
fmv.d.x f17, x8
li x8, 0x77f28bdf9f796c7
fmv.d.x f18, x8
li x8, 0xf13148d8e8d8f63e
fmv.d.x f19, x8
li x8, 0x4ad2b707b2aa8460
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7e24fa87a90da1b8
sd x10, 0(x9)
li x10, 0xc210b28cd888d9c4
sd x10, 8(x9)
li x10, 0xcee7fda9d97383b0
sd x10, 16(x9)
li x10, 0x26e90e1752fd8aa5
sd x10, 24(x9)
li x10, 0xd85c30754929401a
sd x10, 32(x9)
li x10, 0x63cb117eea276787
sd x10, 40(x9)
li x10, 0x6b1c788b66f87a20
sd x10, 48(x9)
li x10, 0xcda4bebdcac3bcfd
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
fnmsub.d f20, f17, f18, f13, rup
csrrs x20, fflags, x0
c.addw x14, x15
addi x15, x17, 1211
fence.i
fmax.d f16, f18, f18
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sll x20, x15, x18
csrrci x17, dscratch1, 9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
subw x13, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrsi x19, time, 27
c.addi16sp sp, 16
fsgnjn.d f20, f19, f19
csrrs x16, fflags, x0
fli.s f20, 1.0
csrrs x15, fflags, x0
fsgnj.d f20, f20, f18
csrrs x13, fflags, x0
divuw x17, x14, x18
fsgnjn.d f16, f14, f14
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f19, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f19, f14, f14
csrrs x15, fflags, x0
li x11, 2415919043
fsd f19, 9(x11)
csrrs x15, fflags, x0
li x11, 2415919055
lhu x20, 6(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.l.s x17, f20, dyn
csrrs x20, fflags, x0
fsgnj.s f16, f16, f19
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x13, x13
fcvt.w.s x13, f18, rtz
csrrs x17, fflags, x0
xori x17, x17, -563
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x20, x20
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 1(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x13, x17, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x19
fence.i
srli x15, x14, 11
remw x19, x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x20, x13, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x15
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 8(x10)
li x8, 2415919043
fsw f20, 16(x8)
csrrs x18, fflags, x0
mulhsu x18, x15, x14
fence.i
mulhu x19, x13, x16
mulw x14, x13, x19
remu x18, x19, x13
fminm.d f19, f17, f20
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f18, f16, f16
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 44
fround.s f18, f17, dyn
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
fence.i
fence.i
csrrci x15, dpc, 29
c.lui x20, 0x16
fsqrt.s f20, f19, dyn
csrrs x18, fflags, x0
fmaxm.d f14, f17, f20
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x10)
fnmadd.d f14, f19, f16, f19, dyn
csrrs x18, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 14(x9)
li x10, 2415919065
fld f18, 4(x10)
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 0(x11)
csrrs x16, fflags, x0
fsgnjx.s f18, f16, f19
csrrs x20, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 12(sp)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 11(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x19
c.andi x15, -7
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
fcvt.l.s x19, f16, dyn
csrrs x15, fflags, x0
fmul.s f16, f19, f16, dyn
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 25
c.and x15, x13
fmsub.s f17, f14, f17, f20, dyn
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x20, x15
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 10(x9)
csrrs x20, fflags, x0
fence.i
fnmsub.s f15, f20, f16, f14, rup
csrrs x16, fflags, x0
csrrci x17, dpc, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x17, x14, x17
li x11, 2415919045
fsw f15, 8(x11)
csrrs x19, fflags, x0
li x8, 2415919052
fld f17, 12(x8)
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x16, x16, -1429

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
