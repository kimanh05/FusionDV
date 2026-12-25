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
li x13, 0x7e841fcedf592993
li x14, 0xf0aa49f670b014d4
li x15, 0x2cd19afd16b4a5d0
li x16, 0xdc2285e29343d612
li x17, 0xafe88910387de006
li x18, 0x605d323e0b9a7888
li x19, 0x1e82f6b7f12e2904
li x20, 0xf714c1e64588a1dd
li x8, 0x1ea0b0f7ad2b7cb0
fmv.d.x f13, x8
li x8, 0x5b11f792462da64e
fmv.d.x f14, x8
li x8, 0x5b253f298701e7
fmv.d.x f15, x8
li x8, 0xe5cd804e1a76960e
fmv.d.x f16, x8
li x8, 0x13ee5c7bbc940134
fmv.d.x f17, x8
li x8, 0xf4d49c158bda7dd6
fmv.d.x f18, x8
li x8, 0x2add20651469b530
fmv.d.x f19, x8
li x8, 0xf0a0953e7248de8e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb161362a04e82460
sd x10, 0(x9)
li x10, 0xa8a243702bea3aac
sd x10, 8(x9)
li x10, 0x115d40d19b848109
sd x10, 16(x9)
li x10, 0x446646f76644fe24
sd x10, 24(x9)
li x10, 0xa110b1bf7ad5c8b3
sd x10, 32(x9)
li x10, 0xd9903b63083bfdcc
sd x10, 40(x9)
li x10, 0x45a03ffd1feebfb1
sd x10, 48(x9)
li x10, 0xf914124cded71b0d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
c.andi x15, 17
li x12, 2415919044
sh x18, 10(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.s f19, f19, f16
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x14, fflags, x0
fleq.s x18, f18, f20
csrrs x17, fflags, x0
sltu x15, x20, x16
mulw x17, x16, x13
fcvt.d.wu f16, x14
csrrs x19, fflags, x0
andi x15, x17, -209
c.xor x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f15, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x20, x17, x20
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x19, x17
c.li x20, -19
fltq.d x16, f14, f20
csrrs x17, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x12)
remuw x15, x14, x19
fadd.d f16, f19, f13, dyn
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, 12
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 8(x9)
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 6(x12)
fcvt.d.l f18, x20, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
xori x16, x19, 1017
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 16(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x19, x14, 1315
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
srai x16, x15, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f17, f18, f16, f13, rne
csrrs x13, fflags, x0
li x10, 2415919064
fsw f18, 10(x10)
csrrs x14, fflags, x0
mulh x16, x16, x18
fmul.s f13, f19, f19, rup
csrrs x20, fflags, x0
fsgnj.s f17, f15, f19
csrrs x20, fflags, x0
fence.i
c.subw x13, x14
fsgnj.d f15, f15, f15
csrrs x19, fflags, x0
divuw x13, x16, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x18, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x18, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x15, x13
c.srai x14, 7
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x14, rne
csrrs x17, fflags, x0
fmv.w.x f14, x17
csrrs x15, fflags, x0
li x2, 2415919052
c.ldsp x17, 0(sp)
fence.i
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x13
rem x20, x20, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 306728894 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3557734544 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.s f16, 0.3125
csrrs x17, fflags, x0
c.ebreak
fence.i
fence.i
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 16(x12)
fcvt.l.s x17, f19, rdn
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x15, x14, x13
li x8, 2415919063
c.lw x13, 0(x8)
fround.d f20, f17, rup
csrrs x15, fflags, x0
li x11, 2415919044
fsd f17, 1(x11)
csrrs x17, fflags, x0
li x10, 2415919060
flw f18, 0(x10)
csrrs x16, fflags, x0
fminm.d f14, f16, f14
csrrs x19, fflags, x0
c.add x19, x20
fcvt.s.w f16, x19, rne
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919059
ld x16, 16(x9)
fcvtmod.w.d x13, f15, rtz
csrrs x17, fflags, x0
fmaxm.d f15, f16, f14
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f18, f19, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
c.li x17, 1
mul x19, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f13, f18 # Post data-sensitive cleanup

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
