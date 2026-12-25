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
li x13, 0x662bd4a9ce8bab6b
li x14, 0x5e926ebd63f98851
li x15, 0x51acd70e038d5b52
li x16, 0x38b6721c98932a24
li x17, 0x6f646ff9ffa6464e
li x18, 0xf9eff40da81b6369
li x19, 0x6b0df9f66b80d236
li x20, 0xa9516950fda25419
li x8, 0x2b96ae752030a18a
fmv.d.x f13, x8
li x8, 0x7599eee7001ade45
fmv.d.x f14, x8
li x8, 0x7efa421958d3c517
fmv.d.x f15, x8
li x8, 0x9f2679c2a094ad90
fmv.d.x f16, x8
li x8, 0x211898fde125c237
fmv.d.x f17, x8
li x8, 0x5d28dfc6bfd4896e
fmv.d.x f18, x8
li x8, 0xddaa451bd92ce725
fmv.d.x f19, x8
li x8, 0x730b0a7fe4bb81d0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1bc531afc6fd09a6
sd x10, 0(x9)
li x10, 0xa0436c5fb0e7055
sd x10, 8(x9)
li x10, 0x5187ebfff72c1759
sd x10, 16(x9)
li x10, 0x4dcf763878f16fbe
sd x10, 24(x9)
li x10, 0xe7f541b7e5c5628a
sd x10, 32(x9)
li x10, 0x6d70ab51be8cbb4e
sd x10, 40(x9)
li x10, 0x3abe73c161ef225e
sd x10, 48(x9)
li x10, 0xf207d73f1f540050
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f18, f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x18
c.and x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 31
fence.i
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 16(x12)
divw x16, x20, x19
fcvt.d.l f13, x18, rtz
csrrs x15, fflags, x0
c.and x14, x14
fence.i
fmv.w.x f18, x20
csrrs x14, fflags, x0
fcvt.d.w f13, x17
csrrs x18, fflags, x0
li x14, -9223372036854775802
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, mcause, x14
srliw x20, x18, 6
fence.tso
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
fence.i
li x2, 2415919057
c.swsp x18, 0(sp)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x15
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x12, 2415919064
c.sw x13, 16(x12)
li x12, 2415919070
sw x19, 10(x12)
remw x13, x18, x16
fence.i
fadd.s f14, f19, f15, dyn
csrrs x17, fflags, x0
fmadd.d f16, f17, f13, f20, rne
csrrs x15, fflags, x0
fli.s f17, 32768.0
csrrs x15, fflags, x0
fmul.s f17, f17, f19, dyn
csrrs x13, fflags, x0
fsgnjn.s f19, f18, f19
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fence.tso
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x20, x14, 1774
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919033
c.swsp x16, 0(sp)
fcvt.d.lu f15, x13, dyn
csrrs x17, fflags, x0
fnmsub.d f18, f18, f19, f20, rmm
csrrs x13, fflags, x0
fcvt.w.s x20, f18, dyn
csrrs x17, fflags, x0
fmax.s f14, f20, f19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x18, x13, x17
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjx.s f13, f20, f14
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fmin.s f14, f18, f17
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
sub x16, x18, x18
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x17
csrrs x19, fflags, x0
fcvt.d.w f17, x15
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x18, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fence r, ow
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x15, x17, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rmm
csrrs x17, fflags, x0
fmv.w.x f19, x15
csrrs x19, fflags, x0
fnmsub.s f15, f17, f15, f18, dyn
csrrs x19, fflags, x0
fence.i
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x18, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 11(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 57
fminm.s f13, f13, f15
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x13, x20
fli.s f15, 0x1.0p-15
csrrs x18, fflags, x0
li x19, -9186004834884532367
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval2, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x16
fcvt.s.l f17, x17, rtz
csrrs x19, fflags, x0
fsgnj.d f19, f20, f15
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x19, x14, x19
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x19, x20
fsgnj.s f17, f18, f15
csrrs x15, fflags, x0
mulhsu x19, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x13, 909312
feq.d x20, f18, f14
csrrs x16, fflags, x0
fround.d f16, f18, rne
csrrs x15, fflags, x0
li x11, 2415919066
sb x14, 7(x11)
c.xor x14, x14
remu x16, x19, x20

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
