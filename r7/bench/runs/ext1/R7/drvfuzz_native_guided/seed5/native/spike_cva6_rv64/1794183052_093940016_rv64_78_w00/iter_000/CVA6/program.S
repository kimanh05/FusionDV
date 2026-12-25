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
li x13, 0xd6156bff1f2d80a
li x14, 0xd318f6b7b7fd945c
li x15, 0x7778a80815e54d91
li x16, 0x88f9f2848cb3ff89
li x17, 0x4e34fb130e745051
li x18, 0x76cab02a0ef1d5a8
li x19, 0x40f49c65d45156b8
li x20, 0x938af2c28c4fb1ee
li x8, 0xd945dab504d6f24f
fmv.d.x f13, x8
li x8, 0xad01ccacbd1a9a7b
fmv.d.x f14, x8
li x8, 0x62cd165c2cde42a7
fmv.d.x f15, x8
li x8, 0xd02d88c3a1992b64
fmv.d.x f16, x8
li x8, 0x26b6f55bcb36643
fmv.d.x f17, x8
li x8, 0xafb3e1ebf8338922
fmv.d.x f18, x8
li x8, 0xf4e71bfe67007f06
fmv.d.x f19, x8
li x8, 0xe31cbbab4ff80c42
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9f70e77e79f466e
sd x10, 0(x9)
li x10, 0xb89fb22a5ecbbd82
sd x10, 8(x9)
li x10, 0x473d99980fdd607
sd x10, 16(x9)
li x10, 0x971ede58e6cc6cd0
sd x10, 24(x9)
li x10, 0x55fe3f10e399c7c7
sd x10, 32(x9)
li x10, 0xa125c8e1b81988ca
sd x10, 40(x9)
li x10, 0xcc658f7c85ace4de
sd x10, 48(x9)
li x10, 0x684d27d58d277cb1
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
li x15, 1 # SDModel boundary_value: integer boundary operand
c.slli x15, 41
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919059
sb x15, 9(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x17, x13, 41
fsgnjx.s f18, f14, f13
csrrs x14, fflags, x0
fcvt.wu.s x15, f17, rmm
csrrs x20, fflags, x0
fence.i
fcvt.d.w f14, x18
csrrs x13, fflags, x0
c.addiw x18, -21
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 12(x9)
csrrs x14, fflags, x0
fmin.s f14, f16, f17
csrrs x15, fflags, x0
fli.d f19, 0x1.0p-7
csrrs x13, fflags, x0
divu x13, x16, x15
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, dyn
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srai x15, 38
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919045
c.ldsp x16, 0(sp)
sltu x14, x15, x18
fmaxm.d f15, f16, f15
csrrs x13, fflags, x0
remw x19, x16, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x14
fmv.d.x f15, x13
csrrs x15, fflags, x0
fmv.x.w x15, f14
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
addi x18, x19, -1806
and x15, x13, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919038
lhu x18, 11(x12)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
andi x17, x13, -194
csrrci x13, mcause, 6
sra x15, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 5(x11)
csrrs x17, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
srliw x15, x18, 0
fli.d f16, 0x1.0p-16
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8563968726982195544 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 887653294403012305 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 7(x12)
c.addi x20, -8
remuw x13, x14, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.d x15, f19, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.d x14, f16
csrrs x17, fflags, x0
fcvt.l.d x13, f14, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x15, x18
c.xor x14, x13
li x2, 2415919036
c.ldsp x17, 16(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x18, x18
c.li x17, 29
sub x18, x20, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x19, x19, 310
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2247477358203651954 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x18, x15, x15
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f17, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x18, f13, f16
csrrs x20, fflags, x0
fence.i
li x14, 45
csrrc x13, fcsr, x14
c.sub x14, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fence.i
fmsub.s f18, f13, f14, f15, dyn
csrrs x17, fflags, x0
c.lui x18, 0xfffe7
remw x14, x13, x15
fcvt.s.l f19, x18, rmm
csrrs x13, fflags, x0
li x10, 2415919063
c.sw x15, 12(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 0(x8)
fence.i
fminm.d f15, f18, f16
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, rmm
csrrs x19, fflags, x0
c.nop
li x2, 2415919042
c.sdsp x20, 8(sp)
mulhu x18, x13, x14
li x8, 2415919059
sd x19, 9(x8)
c.subw x15, x13
li x17, 1107932100
csrrs x18, dcsr, x17
fleq.s x15, f17, f13
csrrs x13, fflags, x0
fmadd.d f20, f14, f17, f18, rne
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -857271887453517913 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -8144166869598061510 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x8)
mulw x15, x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f17, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919054
sb x13, 11(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup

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
