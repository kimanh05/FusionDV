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
li x13, 0x587dc5a82534eb01
li x14, 0x92f2f3d24caa7666
li x15, 0xcbe632833c597a5c
li x16, 0x405e54155f9755f8
li x17, 0xe11697c4350def18
li x18, 0xaaeb236b9bbb35e
li x19, 0xd5469754ca2e5da8
li x20, 0x813bd625c59e59f8
li x8, 0x8ecc847794b2a3f0
fmv.d.x f13, x8
li x8, 0xc9b24fdfb0b5cc6
fmv.d.x f14, x8
li x8, 0x61efb348b7b3474
fmv.d.x f15, x8
li x8, 0x80499114bfe3e2c8
fmv.d.x f16, x8
li x8, 0x95931083ea74b588
fmv.d.x f17, x8
li x8, 0x19ea61f175c32501
fmv.d.x f18, x8
li x8, 0xaa1ee1f532b01fb6
fmv.d.x f19, x8
li x8, 0x8d239957c747645d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5e6354517f880d53
sd x10, 0(x9)
li x10, 0x277c6ff73b06c6ee
sd x10, 8(x9)
li x10, 0x44e08c56647d6e2c
sd x10, 16(x9)
li x10, 0x5d944d8893a2b8bd
sd x10, 24(x9)
li x10, 0x751b0730207785cb
sd x10, 32(x9)
li x10, 0xed32adf5fdeee9f3
sd x10, 40(x9)
li x10, 0x9fe5756ab5281fff
sd x10, 48(x9)
li x10, 0x2f35b6f43c01291f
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
remuw x18, x18, x13
c.or x14, x14
fcvt.s.lu f19, x18, rtz
csrrs x16, fflags, x0
fence.i
fence.i
remuw x19, x18, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 8
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f14, 8.0
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x9)
li x10, 2415919051
fsd f16, 10(x10)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f16, 0.75
csrrs x19, fflags, x0
fminm.s f16, f13, f14
csrrs x18, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 9(x9)
fmaxm.d f16, f16, f14
csrrs x15, fflags, x0
li x11, 2415919072
flw f15, 7(x11)
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x13
fmax.s f18, f19, f16
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x17, x18, x15
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x15
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.l f15, x19, rup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 0(x8)
csrrs x15, fflags, x0
fclass.s x17, f13
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x15, x18, 37
li x14, -6479022716127815394
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval2, x14
csrrci x14, fflags, 27
fence.i
fmaxm.s f16, f18, f17
csrrs x14, fflags, x0
srai x17, x17, 62
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919046
c.sd x14, 8(x8)
fence.i
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 11(x9)
li x18, -9223372036854775793
csrrs x20, mcause, x18
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 2(x12)
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 2
srli x18, x19, 14
csrrci x15, mcause, 2
fround.s f15, f14, rup
csrrs x15, fflags, x0
li x8, 2415919069
lw x14, 6(x8)
remu x17, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 8(x8)
csrrs x15, fflags, x0
li x12, 2415919038
c.sw x13, 4(x12)
rem x14, x16, x19
fence.i
fmadd.d f15, f15, f14, f18, rtz
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -9
slliw x13, x14, 7
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 15(x12)
fmadd.d f13, f14, f13, f15, dyn
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x13, x16, x17
fence.i
c.or x15, x14
sra x18, x14, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x20, x17
li x9, 2415919055
lbu x20, 15(x9)
mulh x17, x17, x14
c.li x16, 15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, dyn
csrrs x16, fflags, x0
fence.i
fmin.d f13, f15, f20
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x14
fence.i
fence.i
mul x13, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.xor x13, x15
li x11, 2415919040
fld f14, 2(x11)
csrrs x15, fflags, x0
li x2, 2415919058
c.sdsp x15, 8(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x18, -12
addiw x15, x14, -1047
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x15
flt.d x13, f15, f15
csrrs x20, fflags, x0
fround.d f20, f16, rtz
csrrs x19, fflags, x0
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.d f17, f16, f18, dyn
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sra x16, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f15, x15
csrrs x15, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 4(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.d f13, f14, f17
csrrs x13, fflags, x0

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
