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
li x13, 0xbcd050bff23874f4
li x14, 0x8c856743352137a0
li x15, 0x5c4cb1672e77967b
li x16, 0xc739013c60a636e4
li x17, 0x4b4d313533d470f8
li x18, 0x860b022ff030e1a3
li x19, 0xd8ef318ce140fdeb
li x20, 0x5a2ea3a1d6c365c4
li x8, 0x1a500a53eee881be
fmv.d.x f13, x8
li x8, 0xca86e2504bcedf19
fmv.d.x f14, x8
li x8, 0x50a6812c9c888a30
fmv.d.x f15, x8
li x8, 0xa75dca1111c2c1a5
fmv.d.x f16, x8
li x8, 0x27e1ba069faa266f
fmv.d.x f17, x8
li x8, 0x21549e86382c97ce
fmv.d.x f18, x8
li x8, 0xe7fcee5672f3e8d7
fmv.d.x f19, x8
li x8, 0x2eb672ab366b848
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc06aefc32795fa03
sd x10, 0(x9)
li x10, 0xa8490f6a96efcbde
sd x10, 8(x9)
li x10, 0xcf16ab61b986a7aa
sd x10, 16(x9)
li x10, 0x71ac9e07892f06d0
sd x10, 24(x9)
li x10, 0xba36e526004607d4
sd x10, 32(x9)
li x10, 0xd2f65a6a9a6ae566
sd x10, 40(x9)
li x10, 0x20a3a78e93b9bec1
sd x10, 48(x9)
li x10, 0x1bfbc3309d63685c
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f15, f13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.w f15, x20, rdn
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x20, x17, 10
fleq.s x16, f16, f18
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x20, x17
fsgnj.d f19, f15, f16
csrrs x13, fflags, x0
fence.i
fnmadd.d f13, f13, f16, f20, rmm
csrrs x17, fflags, x0
c.ebreak
mulh x15, x15, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x18, x15, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, dyn
csrrs x17, fflags, x0
c.nop
fence.i
fmax.s f17, f20, f17
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x19, x20, x15
li x2, 2415919069
c.lwsp x20, 8(sp)
fmsub.s f20, f15, f16, f19, dyn
csrrs x14, fflags, x0
fence.i
fcvt.s.w f20, x15, rtz
csrrs x20, fflags, x0
fence.i
fnmsub.s f20, f16, f16, f13, rup
csrrs x19, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addi x15, x17, 482
mulh x15, x20, x18
fcvt.wu.d x17, f15, dyn
csrrs x18, fflags, x0
remuw x20, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x16, f19, f16
csrrs x17, fflags, x0
fcvt.s.wu f14, x16, dyn
csrrs x13, fflags, x0
rem x20, x14, x19
li x2, 2415919061
c.ldsp x19, 16(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fsgnjx.d f18, f14, f14
csrrs x14, fflags, x0
fcvt.lu.d x20, f18, dyn
csrrs x18, fflags, x0
fmv.x.w x13, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x13, 0x1a
csrrci x19, mcause, 8
fence.i
c.xor x15, x15
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srai x17, x19, 22
flt.s x20, f17, f17
csrrs x13, fflags, x0
fminm.d f18, f15, f18
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 0(x9)
li x8, 2415919052
c.lw x15, 4(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x18, x17, 45
c.xor x15, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x20, f19, rne
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x15, x15
mulw x13, x20, x14
slli x19, x15, 51
c.mv x15, x19
c.andi x14, -31
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x14, 391
fmadd.d f14, f14, f15, f20, rdn
csrrs x14, fflags, x0
fround.s f15, f16, dyn
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x15, x17, -2039
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, rne
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x18
fadd.d f13, f19, f16, rdn
csrrs x20, fflags, x0
rem x14, x14, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
or x18, x14, x19
c.lui x14, 0xffff1
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x14, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x9)
li x18, -9223372036854775803
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x15, mcause, x18
fence.i
remuw x20, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f14, f19, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x17, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x16
fsgnj.s f14, f16, f19
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 625624157 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 21285619 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 10(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, dyn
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
