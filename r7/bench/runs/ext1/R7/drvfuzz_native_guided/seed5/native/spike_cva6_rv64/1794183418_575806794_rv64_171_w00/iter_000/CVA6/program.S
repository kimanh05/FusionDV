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
li x13, 0xdb6507976bd87149
li x14, 0x9f229b4d39683c91
li x15, 0x19a8a45f17410093
li x16, 0xcfc128204278cb06
li x17, 0x50d10983b391de9b
li x18, 0xb8372142770aece5
li x19, 0xf123e464bc84e88e
li x20, 0xfd8120b5d53c913
li x8, 0xccc39a0fd8a020e9
fmv.d.x f13, x8
li x8, 0x9817e2c7790cc4ea
fmv.d.x f14, x8
li x8, 0x2cc7682d211bc08f
fmv.d.x f15, x8
li x8, 0x8d782b3f43f05ddd
fmv.d.x f16, x8
li x8, 0x55f1418b587b083a
fmv.d.x f17, x8
li x8, 0x51d55a5ecdcb32e9
fmv.d.x f18, x8
li x8, 0x6dfb40c0dfa30c34
fmv.d.x f19, x8
li x8, 0xf94f3cc3832c0630
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdac1a0f2978fd0e7
sd x10, 0(x9)
li x10, 0x81af70929f568768
sd x10, 8(x9)
li x10, 0x60206f6241ec5ae9
sd x10, 16(x9)
li x10, 0xe59ab20338240f21
sd x10, 24(x9)
li x10, 0x3d9055f076e5b753
sd x10, 32(x9)
li x10, 0xe6dcd4a4fb0e191d
sd x10, 40(x9)
li x10, 0xefe087fec316f2ca
sd x10, 48(x9)
li x10, 0x563f59e16a1d4276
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
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f18, x13, dyn
csrrs x16, fflags, x0
fmax.d f13, f15, f14
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x14, x14
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fround.d f14, f17, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x16
li x9, 2415919055
ld x18, 6(x9)
li x9, 2415919071
ld x13, 14(x9)
fmaxm.d f13, f13, f18
csrrs x17, fflags, x0
fsgnj.d f13, f19, f18
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x19, x13, -2045
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, rne
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x19, fflags, 20
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
slli x19, x19, 42
c.addw x13, x15
sltiu x19, x14, 1266
slt x18, x13, x17
li x20, 8590852551820368052
csrrw x14, mtval2, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x16, x18, x18
c.ebreak
sraw x18, x13, x15
fcvt.lu.d x14, f15, rne
csrrs x15, fflags, x0
fence.i
fcvt.s.l f16, x18, dyn
csrrs x13, fflags, x0
li x8, 2415919063
fsw f17, 14(x8)
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x19
srli x16, x14, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x20, 3
fsgnj.s f19, f17, f16
csrrs x16, fflags, x0
fcvt.d.lu f14, x17, rup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x15, -1316
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x19
lui x16, 901120
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x17, 30
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f16, f17, rtz
csrrs x20, fflags, x0
c.andi x15, 6
li x10, 2415919049
lbu x14, 10(x10)
rem x18, x14, x14
c.addw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.lu f20, x16, rtz
csrrs x16, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
fence.i
li x15, 3
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x13, frm, x15
fsgnj.d f13, f14, f14
csrrs x13, fflags, x0
c.lui x19, 0xc
li x2, 2415919069
c.swsp x18, 12(sp)
fle.s x17, f16, f13
csrrs x19, fflags, x0
mulw x17, x20, x16
fence.i
fdiv.s f15, f18, f17, rne
csrrs x17, fflags, x0
li x19, -8555401925075406924
csrrc x19, dpc, x19
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x16, cycle, 13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, rup
csrrs x13, fflags, x0
mul x20, x20, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 0(x11)
csrrs x19, fflags, x0
li x10, 2415919071
c.sd x14, 8(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 0(x8)
fnmsub.s f14, f16, f16, f17, dyn
csrrs x16, fflags, x0
fence.i
mulw x15, x16, x16
sraw x15, x18, x18
fence.i
li x10, 2415919034
lb x19, 6(x10)
fsgnjn.s f18, f19, f15
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ori x13, x20, -93
fcvt.d.s f17, f19
csrrs x20, fflags, x0
fence.i
fle.s x20, f14, f16
csrrs x19, fflags, x0
li x12, 2415919046
flw f13, 14(x12)
csrrs x18, fflags, x0
li x2, 2415919067
c.lwsp x17, 4(sp)
c.lui x20, 0x3
subw x15, x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 0(x8)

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
