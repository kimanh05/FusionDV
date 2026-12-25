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
li x13, 0xa8d697ff3644ad7b
li x14, 0x1ffa473a6e8fb446
li x15, 0x6b20124b7268c329
li x16, 0x72ed5aef90fd32b0
li x17, 0xc95848bd885d1d5c
li x18, 0x14638f863e149f8a
li x19, 0xd91e988eb7c06618
li x20, 0x65e609989961879c
li x8, 0xb1ca0506fd5934f6
fmv.d.x f13, x8
li x8, 0x69e20708279b382f
fmv.d.x f14, x8
li x8, 0x91c51dbcdd15e6a0
fmv.d.x f15, x8
li x8, 0x73269fc748170ee5
fmv.d.x f16, x8
li x8, 0x2d424bee18528331
fmv.d.x f17, x8
li x8, 0x80dbab47410609a
fmv.d.x f18, x8
li x8, 0xf12b2c3c11a8ebf7
fmv.d.x f19, x8
li x8, 0xeaddf6eb017ed522
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd0921d46ef96d6b1
sd x10, 0(x9)
li x10, 0x861669d4c943c7a8
sd x10, 8(x9)
li x10, 0x9723efa0eeff439a
sd x10, 16(x9)
li x10, 0xe0692a067cd1cbd5
sd x10, 24(x9)
li x10, 0x5c29199d43a5addb
sd x10, 32(x9)
li x10, 0x43583eaaae2b15b8
sd x10, 40(x9)
li x10, 0x1cb61cc5b655bad7
sd x10, 48(x9)
li x10, 0x31bd73ae75857c2f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmax.d f20, f13, f13
csrrs x14, fflags, x0
fli.d f20, 0.375
csrrs x15, fflags, x0
fmaxm.d f20, f15, f15
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919064
sb x17, 6(x11)
li x12, 2415919071
c.lw x15, 0(x12)
slt x17, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 0(x11)
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x16, x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 23
mulhsu x16, x17, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x13, x18, x17
fsgnjn.d f18, f13, f19
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sub x14, x14, x15
fence.i
fcvt.l.s x20, f14, rtz
csrrs x14, fflags, x0
fence.i
c.nop
mulh x19, x18, x17
fence.i
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x13
fsgnj.d f17, f18, f18
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x17, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x16
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
mulw x14, x20, x15
li x11, 2415919035
c.sw x15, 12(x11)
or x20, x19, x13
fence.i
mulhu x16, x19, x20
divw x19, x18, x17
fcvt.lu.d x17, f19, dyn
csrrs x16, fflags, x0
fcvt.wu.s x18, f14, rne
csrrs x16, fflags, x0
fence ior, io
fmaxm.s f16, f16, f15
csrrs x14, fflags, x0
fmadd.s f13, f15, f17, f19, rtz
csrrs x14, fflags, x0
li x10, 2415919056
c.lw x14, 0(x10)
remu x17, x14, x13
c.and x15, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f18, f20, f20
csrrs x14, fflags, x0
fmaxm.s f20, f18, f20
csrrs x13, fflags, x0
li x2, 2415919053
c.lwsp x15, 0(sp)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 2(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 1
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x13, x15
csrrsi x19, instret, 26
fmsub.d f14, f15, f17, f17, dyn
csrrs x17, fflags, x0
fence.tso
div x16, x13, x13
fcvt.d.lu f19, x19, rne
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f19, f20, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
addi x15, x15, 453
slt x13, x13, x15
c.ebreak
fence.i
fmaxm.s f13, f15, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 14(x11)
csrrs x14, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 29
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x15, x19
fcvt.wu.s x17, f14, dyn
csrrs x19, fflags, x0
sll x20, x19, x14
fcvt.s.d f14, f13, rtz
csrrs x16, fflags, x0
fmin.s f20, f15, f19
csrrs x18, fflags, x0
csrrsi x17, dscratch1, 26
c.nop
fmul.s f15, f20, f13, rdn
csrrs x17, fflags, x0
fence.i
fcvt.d.s f20, f14
csrrs x17, fflags, x0
li x2, 2415919061
c.lwsp x20, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 3
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x16, fflags, x0
fli.s f18, 1.25
csrrs x17, fflags, x0
fence.i
feq.s x19, f15, f18
csrrs x13, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x15, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulh x16, x17, x20
fdiv.d f15, f17, f17, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x16, dyn
csrrs x15, fflags, x0
li x9, 2415919062
ld x20, 9(x9)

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
