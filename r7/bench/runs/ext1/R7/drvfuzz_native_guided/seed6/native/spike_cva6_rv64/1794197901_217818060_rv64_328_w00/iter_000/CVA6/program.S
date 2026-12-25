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
li x13, 0x5b0a8c410d685763
li x14, 0xe66f9b9caa5a4304
li x15, 0xbeae98f89ea459d7
li x16, 0xdb701d7c45f0096
li x17, 0xcfa856a2b8fd6c37
li x18, 0xfc4092d0351cb512
li x19, 0xe2184d1c5ad8093c
li x20, 0xbb9dfac9fdf8a7ef
li x8, 0x7cf8efcb4f76ab9f
fmv.d.x f13, x8
li x8, 0xdf90ea0799db72f8
fmv.d.x f14, x8
li x8, 0x38935a010f20c179
fmv.d.x f15, x8
li x8, 0xc4b3eb2cb7d4d121
fmv.d.x f16, x8
li x8, 0xd9432743f23454b4
fmv.d.x f17, x8
li x8, 0xd01638cc30e0628c
fmv.d.x f18, x8
li x8, 0xa6ea67e9404af665
fmv.d.x f19, x8
li x8, 0x273955bd99b13d8f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5819806174ddc6bc
sd x10, 0(x9)
li x10, 0x4a171350da21ca64
sd x10, 8(x9)
li x10, 0xbf0abf480d6756d1
sd x10, 16(x9)
li x10, 0x3a962e92c943cca1
sd x10, 24(x9)
li x10, 0x40f1aa20bd81ef4d
sd x10, 32(x9)
li x10, 0xf9f49fad91d9c838
sd x10, 40(x9)
li x10, 0x342bdecb79b258d7
sd x10, 48(x9)
li x10, 0xc1da3402697b1f19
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
fcvt.d.lu f15, x15, rup
csrrs x14, fflags, x0
fmaxm.d f16, f14, f16
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.s x18, f16, dyn
csrrs x17, fflags, x0
li x8, 2415919063
c.sd x15, 16(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fence.i
div x13, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
rem x19, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x17
feq.s x20, f14, f13
csrrs x13, fflags, x0
fence.i
sll x18, x13, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
fence.i
fcvt.l.d x13, f15, rup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, dyn
csrrs x18, fflags, x0
divu x13, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.s f18, f15, f13, rne
csrrs x19, fflags, x0
fence.i
li x12, 2415919062
c.sw x15, 12(x12)
fence.i
fence.i
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f16, f15, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2347727791864235186
csrrs x13, instret, x15
remu x14, x20, x14
addiw x20, x19, -273
c.addw x15, x15
c.li x18, -22
feq.s x19, f13, f13
csrrs x18, fflags, x0
fmv.x.d x14, f20
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x13, 30
fsqrt.d f15, f14, rne
csrrs x13, fflags, x0
sra x17, x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919064
c.sw x14, 8(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x14, x14, 1108
divu x17, x18, x20
fcvt.d.w f20, x20
csrrs x19, fflags, x0
fcvt.d.wu f16, x15
csrrs x16, fflags, x0
fence.i
fadd.s f20, f13, f13, rup
csrrs x14, fflags, x0
fnmsub.s f14, f20, f17, f20, rdn
csrrs x13, fflags, x0
fmv.x.w x17, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.d f16, f18, f17, rtz
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x16
fence.i
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 13(x10)
addw x18, x14, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f17, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x15, x19
c.srai x14, 62
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f19, f19, f13
csrrs x18, fflags, x0
fmin.s f16, f18, f13
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
fnmsub.s f17, f20, f16, f20, rup
csrrs x18, fflags, x0
fmadd.s f14, f14, f14, f19, dyn
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x16, x17, 446
srai x13, x15, 13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x2, 2415919042
c.lwsp x14, 0(sp)
froundnx.d f18, f20, rne
csrrs x20, fflags, x0
li x11, 2415919035
c.sd x15, 8(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fsgnjn.s f18, f18, f18
csrrs x17, fflags, x0
csrrsi x20, instret, 26
fsgnj.s f19, f17, f18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
fclass.d x13, f14
csrrs x15, fflags, x0
li x14, 0
csrrw x17, fflags, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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
