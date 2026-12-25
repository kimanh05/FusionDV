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
li x13, 0xebe1a38fe16db1c8
li x14, 0xf073cdfab2e405ca
li x15, 0xe7e6f6f83feb8624
li x16, 0x8f6fe738b8cbca4
li x17, 0x8e81a1d47d360026
li x18, 0x3fcbc353d2436046
li x19, 0x4121c7d7bc8b1159
li x20, 0x34fb76de6fb71f94
li x8, 0x15cbd9ac119e4183
fmv.d.x f13, x8
li x8, 0x7e4058e94ea62af5
fmv.d.x f14, x8
li x8, 0x5641b9214874dcf0
fmv.d.x f15, x8
li x8, 0x5d2fe61c31ec78d7
fmv.d.x f16, x8
li x8, 0x538836909c58c80a
fmv.d.x f17, x8
li x8, 0x899e6e6a1386c951
fmv.d.x f18, x8
li x8, 0x6d4b3073d8ffb671
fmv.d.x f19, x8
li x8, 0x5093b32059cc87bb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbb0bcac0a73ad092
sd x10, 0(x9)
li x10, 0xd6d0e4eefe259cf3
sd x10, 8(x9)
li x10, 0x83139f2400c7438f
sd x10, 16(x9)
li x10, 0x5db85b9ce3a3b1ef
sd x10, 24(x9)
li x10, 0x7c845940f7c9fe43
sd x10, 32(x9)
li x10, 0xd876b09f2a473ad1
sd x10, 40(x9)
li x10, 0x7221e62b661cc8bb
sd x10, 48(x9)
li x10, 0x20f6cedc42620cf8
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
li x2, 2415919061
c.ldsp x17, 0(sp)
flt.s x16, f13, f17
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x14, 0x1b
fsub.s f18, f16, f17, rtz
csrrs x15, fflags, x0
fence.i
froundnx.s f19, f16, dyn
csrrs x18, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f18, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x8)
fmv.w.x f19, x14
csrrs x17, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 3(x9)
c.srai x15, 13
remuw x14, x20, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 6
c.mv x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7391021277407647651 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -8077945109231328149 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x15, x15
mulh x16, x16, x13
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f14, f16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x16, 12
fcvt.l.d x20, f19, dyn
csrrs x15, fflags, x0
li x16, 22
csrrc x13, mcause, x16
c.ebreak
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x19
li x11, 2415919042
fld f18, 14(x11)
csrrs x13, fflags, x0
fence.i
fcvt.d.s f18, f20
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
andi x19, x19, 639
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x14
fltq.d x15, f18, f18
csrrs x13, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x15, x16
subw x19, x19, x18
fence.i
li x11, 2415919033
lhu x14, 8(x11)
fltq.s x18, f14, f16
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f13, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.d f20, f19, dyn
csrrs x19, fflags, x0
c.or x15, x15
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 15(x11)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x20
fclass.s x13, f15
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
rem x19, x14, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x13, x20
addiw x20, x15, 1498
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f16, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x13, x14, -1884
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x14
c.addw x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.subw x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f17, 3.0
csrrs x15, fflags, x0
fence o, io
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919045
c.ld x15, 0(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x14
csrrs x19, fflags, x0
fence.i
fsgnjx.d f16, f19, f19
csrrs x20, fflags, x0
fminm.d f13, f17, f16
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f17, f19, f17, f15, dyn
csrrs x16, fflags, x0
fence.i
srli x20, x15, 57
divuw x18, x13, x19
c.or x15, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x15, x15
fmax.s f16, f13, f20
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
srai x20, x20, 0
fsgnj.s f17, f18, f18
csrrs x18, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x20, x18, 18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand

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
