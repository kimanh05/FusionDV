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
li x13, 0x7671daece585aa2b
li x14, 0xb62230b85ce9ba76
li x15, 0x14defacde7a5a7cb
li x16, 0x58003212e3bc22
li x17, 0xda1ac04dbd5bf194
li x18, 0x7694f06537c56f70
li x19, 0xfe3f2b95289a755c
li x20, 0x376b6d1e59d2815a
li x8, 0x63eb7232f7b474bf
fmv.d.x f13, x8
li x8, 0xbe6b6ad4e51c3191
fmv.d.x f14, x8
li x8, 0xd67c220aeb3dca31
fmv.d.x f15, x8
li x8, 0x44406dadb9473764
fmv.d.x f16, x8
li x8, 0x30671bb5515ae8f7
fmv.d.x f17, x8
li x8, 0x854998c257c229df
fmv.d.x f18, x8
li x8, 0xb2cc251e8fed565f
fmv.d.x f19, x8
li x8, 0xa113cc7808267572
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x15b80c7255453a62
sd x10, 0(x9)
li x10, 0x8242b1d13944363d
sd x10, 8(x9)
li x10, 0xe202659fb406a70a
sd x10, 16(x9)
li x10, 0x9aff054bc284dc21
sd x10, 24(x9)
li x10, 0x4f41d0f4ab863822
sd x10, 32(x9)
li x10, 0xc568accc2712ddc5
sd x10, 40(x9)
li x10, 0xc796756e8fee8fd
sd x10, 48(x9)
li x10, 0xd3b593ccc2be93ac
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
fcvt.d.lu f20, x13, rmm
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rtz
csrrs x19, fflags, x0
c.ebreak
srli x14, x13, 6
mulhsu x16, x18, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, dyn
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x18, x19
fsqrt.d f17, f19, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x17
fmul.d f14, f13, f16, rne
csrrs x20, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 6(x9)
c.addi x17, 15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
slli x20, x16, 38
fence.i
fence.i
srl x15, x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x13, -153
fence.i
fround.s f15, f18, rup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -1329157646111945427 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 652874386857073027 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divu x17, x18, x14
csrrwi x20, mcause, 1
c.li x17, 0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f20, f16, f16, rtz
csrrs x15, fflags, x0
sll x18, x19, x13
li x16, 91
csrrw x15, fcsr, x16
li x9, 2415919059
c.sw x14, 0(x9)
fround.s f15, f14, rtz
csrrs x20, fflags, x0
fleq.d x14, f13, f14
csrrs x15, fflags, x0
fence.i
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x12)
li x11, 2415919069
lh x13, 7(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, 1760
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x17, f13, f16
csrrs x16, fflags, x0
fmaxm.d f18, f13, f20
csrrs x20, fflags, x0
c.subw x14, x14
srliw x20, x18, 9
c.li x16, -18
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x17
fnmsub.s f16, f19, f19, f13, rmm
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x15, 7
c.xor x15, x13
li x9, 2415919034
c.ld x14, 16(x9)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x14, x19
fmax.d f13, f15, f14
csrrs x14, fflags, x0
addiw x20, x20, -159
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2686454409 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 612345325 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f13, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x18, f13, f17
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, rup
csrrs x20, fflags, x0
fence.i
c.lui x16, 0x1c
froundnx.s f13, f20, rtz
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
or x19, x15, x14
fsub.s f14, f20, f18, dyn
csrrs x13, fflags, x0
c.srli x13, 22
fnmsub.s f20, f18, f18, f19, dyn
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x16
c.and x15, x14
li x9, 2415919060
fld f13, 0(x9)
csrrs x15, fflags, x0
fence.i
li x19, 1
csrrw x18, frm, x19
c.ebreak
fle.s x18, f19, f19
csrrs x14, fflags, x0
fsgnjx.d f15, f16, f16
csrrs x19, fflags, x0
fcvt.s.lu f17, x19, rup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x18, x14, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x16, x19, x13
li x14, 0
csrrw x13, fflags, x14
li x11, 2415919035
lbu x20, 3(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x13, x14, x16
sll x18, x20, x18
fcvt.s.wu f15, x19, dyn
csrrs x16, fflags, x0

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
