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
li x13, 0x7903e202d6f26a6a
li x14, 0x54e44894656f82f0
li x15, 0x8973b57d40710d13
li x16, 0x884f60d7e361aefb
li x17, 0x69a86f2d35065fd3
li x18, 0x4f437f2bd72b0af2
li x19, 0x7a2b6fef011c5a0a
li x20, 0x8a4dc28ca7e62cbe
li x8, 0x8875fd9a349cb5c5
fmv.d.x f13, x8
li x8, 0x2cbf259bb09a4289
fmv.d.x f14, x8
li x8, 0x45f596104b49aa97
fmv.d.x f15, x8
li x8, 0xbc1d50ca8e41e113
fmv.d.x f16, x8
li x8, 0x8d21dbdbdcc52f26
fmv.d.x f17, x8
li x8, 0xf1380596a4ed2dfd
fmv.d.x f18, x8
li x8, 0x51e4bc62450c0bed
fmv.d.x f19, x8
li x8, 0x96486a248f9ff143
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x997b93568a0a6916
sd x10, 0(x9)
li x10, 0xc8f1a030bdd79f43
sd x10, 8(x9)
li x10, 0xa47c502e6d55df71
sd x10, 16(x9)
li x10, 0x2804a6142cc7c04a
sd x10, 24(x9)
li x10, 0x88f5000620db89e5
sd x10, 32(x9)
li x10, 0xcdc0c5dcca6c7de
sd x10, 40(x9)
li x10, 0xd624ddc7ee7bab3
sd x10, 48(x9)
li x10, 0x4a58045ef04e9f03
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x14, fflags, x0
fence.i
divu x13, x20, x16
fcvt.l.d x18, f18, rdn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x17, mscratch, 18
fcvt.lu.s x17, f13, rup
csrrs x13, fflags, x0
c.mv x13, x18
csrrs x16, fflags, x0
fadd.d f16, f19, f16, rne
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x15
fence.i
li x2, 2415919044
c.sdsp x19, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 56
rem x20, x19, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x13, fflags, x0
c.add x18, x16
fdiv.s f16, f17, f13, rdn
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x19, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, dyn
csrrs x20, fflags, x0
mulh x19, x14, x18
srai x18, x18, 7
srli x16, x14, 8
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x14, x16
csrrwi x19, dscratch0, 23
remu x17, x20, x13
c.subw x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrs x15, fflags, x0
csrrs x19, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x19, 1
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, 3
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x17, frm, x17
slti x18, x16, 1242
fcvt.wu.s x17, f15, rne
csrrs x19, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x8)
feq.d x13, f19, f19
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, dyn
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x19, x14, x14
li x13, 0 # SDModel boundary_value: integer boundary operand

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
