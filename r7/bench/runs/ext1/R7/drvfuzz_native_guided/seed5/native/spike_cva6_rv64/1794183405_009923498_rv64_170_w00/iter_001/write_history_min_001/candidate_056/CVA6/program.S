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
li x13, 0x98d897cf0dae8ee9
li x14, 0xd296f68546cb2d64
li x15, 0xfb552ba91b59bd9d
li x16, 0x939aff6183a764b2
li x17, 0x9c16f294fe4f86ef
li x18, 0x7165dd09367607a1
li x19, 0xe01c2aa51ea98729
li x20, 0xa9524335991c678c
li x8, 0x3d708f026215ba8a
fmv.d.x f13, x8
li x8, 0xb4b509cb6e3cfd57
fmv.d.x f14, x8
li x8, 0xd0895b9a7ddfe176
fmv.d.x f15, x8
li x8, 0x4d594fadc498b007
fmv.d.x f16, x8
li x8, 0x4b19d24cbb668695
fmv.d.x f17, x8
li x8, 0x1021251546298531
fmv.d.x f18, x8
li x8, 0x8dc1bf0edd76f465
fmv.d.x f19, x8
li x8, 0x2e9e8ac456c1e1cb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7c881fbcd73b7130
sd x10, 0(x9)
li x10, 0x40ea6087f0a4db4a
sd x10, 8(x9)
li x10, 0x3be4844c535a02b5
sd x10, 16(x9)
li x10, 0xd2fbe5a99b4024f2
sd x10, 24(x9)
li x10, 0xaf6966961c79d88a
sd x10, 32(x9)
li x10, 0xd865736f777addb6
sd x10, 40(x9)
li x10, 0x598c592260dcfa92
sd x10, 48(x9)
li x10, 0xdcd0a6a9b00f8ab0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrs x14, fflags, x0
li x9, 2415919065
lh x16, 2(x9)
fcvt.s.d f18, f16, rne
csrrs x14, fflags, x0
fence.i
sltu x19, x15, x19
fence.i
fence.i
fence.i
lui x19, 106496
c.ebreak
li x12, 2415919067
fld f14, 0(x12)
csrrs x20, fflags, x0
csrrsi x16, dcsr, 6
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x13
fsub.d f16, f15, f17, dyn
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x8)
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x20, x16
csrrs x16, fflags, x0
csrrs x13, fflags, x0
fence.i
mulw x19, x15, x15
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2906423231 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 859797700 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fsgnjn.d f18, f16, f20
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x20, x15, x14
remw x20, x16, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x18, x19
fcvt.s.w f15, x14, rdn
csrrs x14, fflags, x0
li x9, 2415919037
c.ld x14, 0(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, 22
srli x17, x18, 63
div x14, x15, x16
divw x14, x15, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x14
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x17, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fsgnjn.d f17, f15, f15
csrrs x19, fflags, x0
c.srli x15, 41
fcvt.lu.s x13, f14, dyn
csrrs x14, fflags, x0
ori x13, x13, 1205
c.addiw x14, 12
divuw x19, x19, x13
fsqrt.s f15, f15, dyn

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
