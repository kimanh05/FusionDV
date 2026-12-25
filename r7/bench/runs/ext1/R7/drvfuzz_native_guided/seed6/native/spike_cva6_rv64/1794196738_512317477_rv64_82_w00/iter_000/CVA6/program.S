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
li x13, 0x76c60b3ca5775abe
li x14, 0x5ae998f36128f598
li x15, 0x5c87c09274658662
li x16, 0xf71b29852417dacb
li x17, 0xf8b70188b612aaf2
li x18, 0x7c088288e5a15389
li x19, 0xb023812d1ca2540a
li x20, 0x6c7ed8e917c4ebbf
li x8, 0xdfc0fd1b5fda9bd2
fmv.d.x f13, x8
li x8, 0xc5270fa73c33e75a
fmv.d.x f14, x8
li x8, 0xc1dca11423e1ba31
fmv.d.x f15, x8
li x8, 0x4e995e88ebed7ac6
fmv.d.x f16, x8
li x8, 0xe03b02fcf024db6b
fmv.d.x f17, x8
li x8, 0xf4b69016c5e3f3de
fmv.d.x f18, x8
li x8, 0x31d57a6053ee5871
fmv.d.x f19, x8
li x8, 0xabbcc566e600abf7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x993e13722712d8f
sd x10, 0(x9)
li x10, 0x778164f9843c9fb9
sd x10, 8(x9)
li x10, 0x1c108ce84822a651
sd x10, 16(x9)
li x10, 0xce440562632c0590
sd x10, 24(x9)
li x10, 0xff0d13be573184d6
sd x10, 32(x9)
li x10, 0xf6dd98265a1525f1
sd x10, 40(x9)
li x10, 0xaaa44fb090483d3
sd x10, 48(x9)
li x10, 0x423a4ea8715d8a43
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
fsgnjx.s f15, f14, f18
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x14, x14, 15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x15
li x18, 0
csrrc x16, frm, x18
fence.i
mulhu x17, x16, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 49
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
addiw x17, x13, -1518
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5656396223501512834 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -185778909427361583 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f17, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f14, f17, f13
csrrs x14, fflags, x0
fence.i
fence.i
lui x14, 90112
fmv.x.d x13, f19
csrrs x20, fflags, x0
feq.s x19, f14, f18
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x19, x17, x17
c.addi16sp sp, 16
fsgnjx.s f17, f20, f18
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x14, x13, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x18
fadd.d f15, f18, f17, rtz
csrrs x13, fflags, x0
addiw x19, x20, 1455
c.or x15, x15
fmadd.d f17, f16, f16, f20, rup
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, 22
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 1(x11)
rem x17, x20, x16
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
srlw x18, x20, x13
rem x13, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f19, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
sub x16, x15, x15
li x10, 2415919069
sh x18, 14(x10)
fround.s f19, f17, dyn
csrrs x18, fflags, x0
c.addi16sp sp, 16
li x9, 2415919068
c.ld x15, 0(x9)
sub x17, x18, x17
li x2, 2415919042
c.swsp x14, 4(sp)
li x11, 2415919044
fsd f13, 16(x11)
csrrs x13, fflags, x0
fmv.x.d x19, f18
csrrs x14, fflags, x0
fcvt.w.s x19, f18, dyn
csrrs x14, fflags, x0
fround.d f16, f15, rdn
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 0(sp)
fence.i
fminm.d f15, f16, f14
csrrs x17, fflags, x0
fence.i
fmv.x.w x16, f19
csrrs x18, fflags, x0
c.addi x20, 11
c.srai x15, 61
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x13, f16, f19
csrrs x16, fflags, x0
fcvt.s.l f20, x14, dyn
csrrs x19, fflags, x0
fmaxm.s f16, f15, f18
csrrs x15, fflags, x0
divw x14, x19, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
sllw x20, x19, x13
csrrwi x18, fflags, 12
divw x15, x14, x17
fmin.s f15, f13, f17
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, rmm
csrrs x16, fflags, x0
csrrsi x16, frm, 22
fence.i
froundnx.d f20, f20, rtz
csrrs x19, fflags, x0
li x9, 2415919072
lbu x19, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.lu f14, x20, dyn
csrrs x16, fflags, x0
fence.i
c.xor x14, x13
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmv.x.d x15, f14
csrrs x19, fflags, x0
fence.i
c.sub x13, x15
fmadd.s f17, f20, f19, f20, rup
csrrs x18, fflags, x0
csrrsi x18, mscratch, 25
csrrwi x18, dcsr, 12
fnmadd.d f14, f18, f18, f13, dyn
csrrs x19, fflags, x0
froundnx.s f18, f20, rdn
csrrs x14, fflags, x0
fmv.x.d x15, f17
csrrs x18, fflags, x0
mulhu x15, x13, x20
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x12)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 249683782 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1142903497 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x20, x15, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x19, x19, x13
fle.s x13, f14, f14
csrrs x19, fflags, x0
li x14, -3802430202754041675
csrrc x18, dscratch0, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, dyn # Post data-sensitive cleanup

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
