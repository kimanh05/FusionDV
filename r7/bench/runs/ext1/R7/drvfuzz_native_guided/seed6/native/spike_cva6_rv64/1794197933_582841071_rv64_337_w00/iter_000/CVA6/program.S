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
li x13, 0x6e6c4d787eda200b
li x14, 0xe809657412c900b3
li x15, 0xa8dd08783f6908f2
li x16, 0x62bc8e010429fb1a
li x17, 0xaad615f7815e920b
li x18, 0x59b560f704e9df0c
li x19, 0x9445b32f6af59d5b
li x20, 0xb70c09d6de332d09
li x8, 0xae35e38099bca951
fmv.d.x f13, x8
li x8, 0xa609db880ae92911
fmv.d.x f14, x8
li x8, 0xe90a06ed9403ef23
fmv.d.x f15, x8
li x8, 0xbeebfda798887bf7
fmv.d.x f16, x8
li x8, 0x349e559ca879f8d5
fmv.d.x f17, x8
li x8, 0x123231f6d3b48adc
fmv.d.x f18, x8
li x8, 0xec371e054a81c9e5
fmv.d.x f19, x8
li x8, 0xe55b5db9ec871eb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x354fa4d79f2fec0
sd x10, 0(x9)
li x10, 0x59306f5157d69c36
sd x10, 8(x9)
li x10, 0x91927a192376090c
sd x10, 16(x9)
li x10, 0x9827b97dc0375f72
sd x10, 24(x9)
li x10, 0xab0a6e4ef4e12ab2
sd x10, 32(x9)
li x10, 0xbb4ef4d9a6cb2ff6
sd x10, 40(x9)
li x10, 0x1f5234d524428e5b
sd x10, 48(x9)
li x10, 0x53123ea7338bdac2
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
fli.d f15, 0x1.0p-3
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x17, x13, x13
sraw x19, x16, x16
fcvt.s.wu f13, x16, dyn
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
li x2, 2415919058
c.ldsp x17, 8(sp)
fmadd.s f20, f13, f17, f13, rne
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4711405026807651331 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -857785010619521863 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.s x14, f15, rne
csrrs x17, fflags, x0
fcvt.s.wu f13, x20, dyn
csrrs x15, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 16(sp)
c.sub x15, x13
sraiw x14, x16, 0
fence.i
fcvt.l.d x20, f17, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f18, f17, f15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x13
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x18
li x12, 2415919037
sb x14, 11(x12)
c.addiw x18, -18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x15, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x18, x19, 1898
fnmsub.s f18, f20, f20, f17, dyn
csrrs x20, fflags, x0
fmadd.s f13, f13, f13, f19, dyn
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, 13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f15, f19, rmm
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f17, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulh x17, x14, x17
fcvt.lu.d x14, f18, rdn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.w f19, x18
csrrs x16, fflags, x0
c.subw x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmax.d f14, f15, f19
csrrs x17, fflags, x0
froundnx.d f13, f16, rmm
csrrs x19, fflags, x0
fsgnjn.d f16, f13, f13
csrrs x18, fflags, x0
li x8, 2415919065
c.sd x13, 8(x8)
li x8, 2415919045
sb x18, 15(x8)
fminm.s f18, f19, f16
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
c.and x13, x14
fcvt.d.l f13, x18, dyn
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x15, x20
fle.d x17, f20, f20
csrrs x20, fflags, x0
mulhsu x18, x17, x15
fli.s f13, 0.375
csrrs x14, fflags, x0
li x20, -4616040134238181936
csrrs x19, mscratch, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fle.d x17, f15, f15
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x15, 10
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x20, x13
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x19, x13, x19
fmv.x.w x19, f13
csrrs x18, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)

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
