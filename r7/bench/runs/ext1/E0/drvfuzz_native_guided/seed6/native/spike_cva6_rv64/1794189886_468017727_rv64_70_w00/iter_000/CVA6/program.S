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
li x13, 0x173ecf1108d6f59c
li x14, 0xee3681e48aa26d58
li x15, 0xc65f1a0b5c7c1ca0
li x16, 0x8f843713057a29b7
li x17, 0x60a32888f547c412
li x18, 0x96223ee7577a4165
li x19, 0x4ceaadb516521656
li x20, 0x56c5b12fd08bdbb5
li x8, 0xbff9e02d0661627
fmv.d.x f13, x8
li x8, 0x21bf9fa94af95094
fmv.d.x f14, x8
li x8, 0xca4e7b018330cf0e
fmv.d.x f15, x8
li x8, 0x485a1e97a494e096
fmv.d.x f16, x8
li x8, 0x8025bcc1933433e7
fmv.d.x f17, x8
li x8, 0x622275d84f51eb90
fmv.d.x f18, x8
li x8, 0xc4a3410bdda61dff
fmv.d.x f19, x8
li x8, 0xf6e1d5caa9480b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x472c346fc45ba6ee
sd x10, 0(x9)
li x10, 0xcc0da6f1d5ead413
sd x10, 8(x9)
li x10, 0x80243ac539e48d0b
sd x10, 16(x9)
li x10, 0xbbe7c099257bf6bd
sd x10, 24(x9)
li x10, 0x33f3f8645cf8a2b8
sd x10, 32(x9)
li x10, 0x838a6c71be166b79
sd x10, 40(x9)
li x10, 0x68999028f6f92884
sd x10, 48(x9)
li x10, 0x889899a26ba0dcc7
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
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x13, dyn
csrrs x17, fflags, x0
fmadd.s f14, f17, f13, f19, rne
csrrs x13, fflags, x0
fmv.d.x f13, x17
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x15
li x17, -1097939105734680302
csrrs x17, instret, x17
fcvt.wu.s x16, f19, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x16
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 13(x11)
csrrs x20, fflags, x0
fminm.s f16, f19, f18
csrrs x20, fflags, x0
fmul.s f18, f17, f15, rup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x13, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x16
c.mv x17, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x13, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x16, x14, x13
remw x14, x14, x20
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 3(x8)
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fence.i
c.lui x14, 0xfffe1
fsgnjn.s f19, f13, f13
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addi x20, x15, -630
div x13, x15, x19
fmul.d f14, f16, f14, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f17, f18, f19
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x19, x14
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
sltiu x16, x17, 1480
fleq.s x20, f16, f14
csrrs x17, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x8)
li x10, 2415919046
c.lw x14, 4(x10)
fence.i
fmv.w.x f20, x13
csrrs x16, fflags, x0
fence.i
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x15
li x19, -2368201958883282541
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x19, cycle, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.s x14, f17, rdn
csrrs x20, fflags, x0
fcvtmod.w.d x13, f16, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.d.x f14, x19
csrrs x17, fflags, x0
fmul.s f15, f19, f18, dyn
csrrs x17, fflags, x0
sub x18, x16, x17
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x9)
srli x18, x15, 9
fence.i
mulhsu x19, x17, x14
sll x19, x17, x14
fence.i
csrrci x20, mtval2, 4
rem x20, x19, x14
fcvt.lu.d x13, f20, rtz
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
fence.i
fnmadd.s f18, f18, f19, f20, rup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x20
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 15(x11)
fdiv.s f20, f15, f15, rup
csrrs x16, fflags, x0
fmadd.d f15, f13, f17, f17, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4218944120 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3230132897 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
divuw x19, x16, x17
fmin.d f19, f14, f16
csrrs x15, fflags, x0
c.or x14, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 16(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
xor x13, x19, x19
c.addi x15, 23
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x20
csrrs x17, fflags, x0
feq.s x14, f16, f17
csrrs x14, fflags, x0
li x19, 5829689473447767259
csrrw x16, dscratch1, x19
fleq.s x16, f15, f13
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.d f13, f20, f19
csrrs x18, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 6(x10)
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 13(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x11)
fminm.d f17, f13, f16
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand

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
