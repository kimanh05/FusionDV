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
li x13, 0xcfe74972c66b98bf
li x14, 0x3b71a9fb99446911
li x15, 0x9c68bc81454fb1e9
li x16, 0x360a5aff5674db15
li x17, 0x769314cd8a9862bd
li x18, 0xe9b11fe7c319a7eb
li x19, 0x66f1800755ebcd1f
li x20, 0xcaf183c4b22aac70
li x8, 0xf95183535dd463ac
fmv.d.x f13, x8
li x8, 0xa02533717786b72f
fmv.d.x f14, x8
li x8, 0x12a53d5f8bb5d7d1
fmv.d.x f15, x8
li x8, 0xa531b729c1d7a65c
fmv.d.x f16, x8
li x8, 0xac8b27e43096318a
fmv.d.x f17, x8
li x8, 0x11b7eb926dddda18
fmv.d.x f18, x8
li x8, 0x7ccd8cdc7aa01350
fmv.d.x f19, x8
li x8, 0x41f5baf3849acaab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8344bf6dbd80bab3
sd x10, 0(x9)
li x10, 0xe457ead2555ce948
sd x10, 8(x9)
li x10, 0x258120edc4fc67e8
sd x10, 16(x9)
li x10, 0x63dfabed45a4e078
sd x10, 24(x9)
li x10, 0x5589d4dab6789bb5
sd x10, 32(x9)
li x10, 0xd97624984e70b3cc
sd x10, 40(x9)
li x10, 0xea0950bd31423f74
sd x10, 48(x9)
li x10, 0xdfe7f7867b777a40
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
csrrci x13, dpc, 8
fround.s f13, f15, dyn
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x16, x18, 50
remu x18, x19, x20
li x10, 2415919043
lw x16, 8(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x17, 18
li x11, 2415919072
c.lw x14, 8(x11)
fsgnjn.s f19, f18, f15
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x14
remw x18, x18, x13
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 1(x11)
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rne
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x16, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x15
fsgnjx.d f17, f16, f20
csrrs x14, fflags, x0
fnmadd.d f13, f17, f13, f17, rdn
csrrs x19, fflags, x0
fence.i
li x2, 2415919072
c.swsp x20, 8(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x17, x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 8(sp)
fli.s f19, 32768.0
csrrs x19, fflags, x0
li x8, 2415919067
fsw f20, 5(x8)
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x14
ori x15, x16, -587
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fmv.d.x f14, x16
csrrs x14, fflags, x0
c.addi16sp sp, 16
remw x15, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919040
flw f17, 11(x10)
csrrs x19, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 15(x12)
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
ori x16, x13, 563
fadd.d f20, f17, f20, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence.i
fence.i
fmax.d f16, f18, f18
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4207634124 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3019726510 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnj.d f16, f16, f13
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f13, x17
csrrs x14, fflags, x0
fminm.s f16, f16, f17
csrrs x15, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x17
sra x17, x13, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x16, f14, f18
csrrs x15, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 10(x11)
csrrs x16, fflags, x0
li x2, 2415919065
c.swsp x13, 12(sp)
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
fmv.x.w x17, f20
csrrs x18, fflags, x0
remw x16, x19, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919050
lhu x17, 3(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, 578
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, rdn
csrrs x14, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 3(x12)
lui x17, 221184
fence.i
c.srli x15, 27
srai x13, x18, 39
fence.i
c.or x13, x15
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.w.x f19, x14
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x13
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x14, -1562
li x18, 5353662828788461093
csrrw x13, cycle, x18
ori x13, x18, 889
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x14
mulw x19, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x19, x19, x13
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x14
c.srai x14, 62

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
