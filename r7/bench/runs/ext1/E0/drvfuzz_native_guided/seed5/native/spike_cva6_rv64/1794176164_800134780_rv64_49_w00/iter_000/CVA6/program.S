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
li x13, 0x15657e77f8d1c0fd
li x14, 0x255a1cbe45b7d3bd
li x15, 0xeadcb98f7fd6444a
li x16, 0x196455b368a9e5b0
li x17, 0x9ee6179d11ebc52b
li x18, 0x61c74432f9abf1e0
li x19, 0x267d2739f82da6ee
li x20, 0x1e404b763fa200c9
li x8, 0x14248ed225e67052
fmv.d.x f13, x8
li x8, 0xe8c68fc22785a96d
fmv.d.x f14, x8
li x8, 0xb61e964eaab7e52f
fmv.d.x f15, x8
li x8, 0xc03b18f2f74cd641
fmv.d.x f16, x8
li x8, 0x97cb7fdd49920e87
fmv.d.x f17, x8
li x8, 0xec0f129db0a81bfa
fmv.d.x f18, x8
li x8, 0x80efde62d6f2be5d
fmv.d.x f19, x8
li x8, 0x5b4dc83deba3175e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xca29eed44686273f
sd x10, 0(x9)
li x10, 0x862affcbb7f2b28
sd x10, 8(x9)
li x10, 0xfbd5f762be374371
sd x10, 16(x9)
li x10, 0x2b6d5d754975a349
sd x10, 24(x9)
li x10, 0x2eab42b88c00df3c
sd x10, 32(x9)
li x10, 0xe235f72f1295da96
sd x10, 40(x9)
li x10, 0xf340a54a70f0b058
sd x10, 48(x9)
li x10, 0x903b883a20fbe10e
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
li x10, 2415919070
ld x16, 12(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f16, f15, f17, rtz
csrrs x14, fflags, x0
fcvt.s.d f16, f19, dyn
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
c.addiw x16, 13
froundnx.s f14, f16, dyn
csrrs x15, fflags, x0
c.slli x15, 11
slt x13, x18, x14
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x19
subw x13, x14, x16
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f13, f17, f20, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f16, f20, f17, rup
csrrs x15, fflags, x0
c.sub x13, x14
fence.i
remu x20, x20, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x18, fflags, x0
fmul.s f15, f20, f20, dyn
csrrs x19, fflags, x0
fcvt.s.d f16, f13, dyn
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 16(x9)
fround.s f16, f16, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
rem x18, x15, x15
divw x15, x15, x20
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 2(x11)
mulhu x18, x20, x19
fli.s f13, 32768.0
csrrs x13, fflags, x0
fround.s f13, f17, dyn
csrrs x17, fflags, x0
fmaxm.d f15, f18, f17
csrrs x19, fflags, x0
fsgnjn.d f16, f13, f17
csrrs x13, fflags, x0
fcvt.w.d x15, f15, dyn
csrrs x18, fflags, x0
fence.i
divw x15, x20, x13
feq.s x18, f20, f15
csrrs x13, fflags, x0
c.li x17, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f19, f16, f19
csrrs x14, fflags, x0
fcvt.w.d x18, f17, rmm
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
mulhsu x16, x13, x18
fminm.d f15, f18, f19
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x19, x13, x19
li x20, -324812961066030986
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x19, time, x20
c.nop
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, rmm
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 7
fence.i
c.mv x14, x17
fence o, iw
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x11, 2415919063
lwu x19, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, 18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
addw x13, x19, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, rdn
csrrs x17, fflags, x0
remu x15, x14, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x9)
mulh x19, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 5406352953392893508 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919062
lwu x15, 3(x8)
xori x16, x19, -876
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x13, x14
fdiv.s f20, f14, f20, rmm
csrrs x14, fflags, x0
c.slli x20, 19
fadd.s f19, f18, f19, rne
csrrs x15, fflags, x0
fcvt.l.s x18, f17, rmm
csrrs x15, fflags, x0
add x15, x13, x18
addiw x18, x16, -1202
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919071
lwu x15, 6(x11)
li x13, 4731240145010148196
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, dpc, x13
fle.d x13, f14, f14
csrrs x13, fflags, x0
fadd.s f15, f19, f13, dyn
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
