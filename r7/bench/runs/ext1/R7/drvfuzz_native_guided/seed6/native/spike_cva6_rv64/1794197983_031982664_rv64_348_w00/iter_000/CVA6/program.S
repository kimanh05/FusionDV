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
li x13, 0xe081fe836d7f5d06
li x14, 0x4479071cf7513fc5
li x15, 0xfa73cf707878b7e
li x16, 0xd261baa3ddc4b9bf
li x17, 0x768d02089371de00
li x18, 0x3965c451fc196b93
li x19, 0xe79836a3c0e152b
li x20, 0x19c200ea01a573dd
li x8, 0xfafe43f2dcad7c8a
fmv.d.x f13, x8
li x8, 0xb2234c0b4c0c0166
fmv.d.x f14, x8
li x8, 0x6aa30323fb9b6076
fmv.d.x f15, x8
li x8, 0xd3d2139ddf973255
fmv.d.x f16, x8
li x8, 0xd4b6926265d9f9d1
fmv.d.x f17, x8
li x8, 0xfa7770a13573f9ca
fmv.d.x f18, x8
li x8, 0xe9f5ad3b9a2ddc52
fmv.d.x f19, x8
li x8, 0x18396617dbc1c849
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6e16b84b2fd81827
sd x10, 0(x9)
li x10, 0xbba7552de665c0ff
sd x10, 8(x9)
li x10, 0x12219022929b12f0
sd x10, 16(x9)
li x10, 0x47fddcbbb23a9632
sd x10, 24(x9)
li x10, 0xf2498530261dcebb
sd x10, 32(x9)
li x10, 0xadfcec674cda9d44
sd x10, 40(x9)
li x10, 0xde8f75218ea24716
sd x10, 48(x9)
li x10, 0x3e83e7d67e42cc2b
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
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1503710602 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2087103777 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
addiw x15, x15, -759
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x15, x20, x16
c.and x15, x15
fcvtmod.w.d x20, f18, rtz
csrrs x16, fflags, x0
fence.i
fmaxm.d f16, f20, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x20, f16, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x14
li x9, 2415919032
lh x19, 6(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, -15
fsgnjx.s f14, f14, f15
csrrs x17, fflags, x0
csrrci x19, dscratch0, 12
fsgnjn.s f14, f17, f18
csrrs x14, fflags, x0
li x12, 2415919071
ld x17, 0(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 14
fsgnjx.d f20, f15, f14
csrrs x17, fflags, x0
fence.i
c.ebreak
fnmadd.d f16, f13, f18, f20, rmm
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x18, x17
fence.i
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x15
li x12, 2415919033
fsd f15, 6(x12)
csrrs x14, fflags, x0
fmv.x.w x18, f15
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 11
and x16, x20, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x13, 1085
feq.s x17, f15, f16
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rne
csrrs x19, fflags, x0
fli.s f19, 0x1.0p-15
csrrs x15, fflags, x0
fli.d f17, 16.0
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 51
c.srli x13, 35
li x11, 2415919049
c.ld x13, 0(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x16, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
fence.i
fsgnjn.d f13, f16, f16
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
sllw x13, x20, x15
fence.i
li x10, 2415919061
fsd f13, 16(x10)
csrrs x17, fflags, x0
c.li x17, -14
li x16, 2
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, frm, x16
fclass.d x20, f15
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.add x20, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -18
mulw x20, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x19, x19, x19
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, dyn
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srai x13, 29
fmsub.s f14, f18, f16, f15, rmm
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srai x16, x15, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, dyn
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slliw x18, x15, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 7558532232727863058 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 4(sp)
fminm.s f14, f17, f19
csrrs x19, fflags, x0
c.srai x15, 55
fcvt.wu.s x20, f16, rdn
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x17
li x20, -9223372036854775793
csrrc x14, mcause, x20
fence.i
remw x13, x14, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x15, x15, 61
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x9)
divu x16, x18, x19
divw x16, x19, x13
fminm.s f20, f20, f18
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -8176144345203707983 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9168287911661148671 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f16, 0.25
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 3(x11)
li x9, 2415919061
sh x15, 7(x9)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x16, x18, x15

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
