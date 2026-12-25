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
li x13, 0x349d40c3dfd52f29
li x14, 0x3117cd945f92bb48
li x15, 0x8fec5b4da014bc9e
li x16, 0x9fb9fee063b9189e
li x17, 0x744b3ce5c4cc7183
li x18, 0x5567043e6d107c04
li x19, 0xd05fc543239c7055
li x20, 0xbb9eba51c67f7b1a
li x8, 0x5ec346647e4b8b27
fmv.d.x f13, x8
li x8, 0x192f0bbb187a1538
fmv.d.x f14, x8
li x8, 0x43a6c67262041f80
fmv.d.x f15, x8
li x8, 0x16dd0af0b4123e2e
fmv.d.x f16, x8
li x8, 0xd725560111bee5a9
fmv.d.x f17, x8
li x8, 0x3629c05af516f41b
fmv.d.x f18, x8
li x8, 0x191dec2c33cdd0ed
fmv.d.x f19, x8
li x8, 0xb8ca7b805f9f8043
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4897cf61aee525da
sd x10, 0(x9)
li x10, 0xf7da59ecb711e79b
sd x10, 8(x9)
li x10, 0x193586fad868c130
sd x10, 16(x9)
li x10, 0xca1de5a4f8ece60c
sd x10, 24(x9)
li x10, 0xe9b1f2518c405ca6
sd x10, 32(x9)
li x10, 0x67669fac787bdc09
sd x10, 40(x9)
li x10, 0xc85a9fd2f7e41aa5
sd x10, 48(x9)
li x10, 0x95e261d826b8501a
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
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -24
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x17
fmul.s f16, f15, f13, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919050
c.sd x15, 16(x12)
li x11, 2415919044
lbu x14, 0(x11)
srli x15, x17, 12
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x16
div x18, x18, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x19
fence.i
fmaxm.d f13, f17, f14
csrrs x16, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 4(sp)
flt.d x13, f19, f13
csrrs x19, fflags, x0
fsub.s f18, f18, f15, dyn
csrrs x15, fflags, x0
fsgnjn.s f18, f17, f16
csrrs x18, fflags, x0
fround.d f14, f15, rmm
csrrs x16, fflags, x0
fleq.d x19, f20, f17
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4765105828558956882 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f20, f15, f19
csrrs x14, fflags, x0
li x8, 2415919041
lw x19, 7(x8)
fence.i
fence.i
c.ebreak
li x19, 9218401879639309746
csrrc x15, mtval2, x19
li x8, 2415919061
lwu x13, 6(x8)
fmv.x.w x16, f18
csrrs x15, fflags, x0
slti x16, x13, 661
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x17, x20
c.nop
fence.i
mulhu x14, x14, x14
fsqrt.d f19, f14, rup
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 4(x8)
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x17
fence.i
li x10, 2415919069
sw x18, 0(x10)
li x11, 2415919042
c.sw x15, 16(x11)
c.li x20, -14
fadd.s f15, f19, f20, rne
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, rne
csrrs x13, fflags, x0
srl x19, x14, x18
li x12, 2415919043
fld f17, 2(x12)
csrrs x15, fflags, x0
li x11, 2415919068
c.sd x14, 0(x11)
sraw x13, x13, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x13
addiw x16, x16, 1436
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f20, f16, f14
csrrs x17, fflags, x0
c.and x14, x14
fence.i
c.addw x15, x15
fltq.s x18, f19, f20
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
fence.i
lui x20, 520192
remu x16, x20, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x13, x18, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x16, dyn
csrrs x20, fflags, x0
fli.s f16, 2.5
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
srli x16, x17, 48
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x14, x18
froundnx.d f19, f20, rdn
csrrs x17, fflags, x0
fence or, iw
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.s f17, f18
csrrs x17, fflags, x0
li x11, 2415919040
fsw f19, 9(x11)
csrrs x17, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 1(x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x15, x17
fsub.s f16, f15, f16, rup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x13
c.slli x20, 56
fcvt.wu.d x15, f14, rup
csrrs x16, fflags, x0
fence.i
fence.i
remu x14, x19, x17
fence.i
fmv.w.x f20, x13
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 29
fadd.s f19, f19, f19, rdn
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.s f17, f17
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x20, x19, 1772
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3995123334 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1637632091 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x17
fli.s f18, 0.75
csrrs x16, fflags, x0
divuw x17, x14, x16
fround.d f13, f14, dyn
csrrs x17, fflags, x0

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
