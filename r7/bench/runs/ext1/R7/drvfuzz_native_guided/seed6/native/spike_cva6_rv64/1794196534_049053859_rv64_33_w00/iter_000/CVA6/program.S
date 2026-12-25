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
li x13, 0x56e7020dc4c19907
li x14, 0x2700e4c9ad66e724
li x15, 0xf01a43ea0adb0fc8
li x16, 0x60d3e0a53256d6db
li x17, 0xf1faa3e4b81dc2a6
li x18, 0x819074ada42fb416
li x19, 0xe092b3d5f24d998
li x20, 0xcaedcf763d02e1ed
li x8, 0x35ad62a924dcb73c
fmv.d.x f13, x8
li x8, 0xd84f73086f9c612e
fmv.d.x f14, x8
li x8, 0xce3cbefaf1dbe528
fmv.d.x f15, x8
li x8, 0x6265bb1e1ee76ca2
fmv.d.x f16, x8
li x8, 0x5925471c4dbc8084
fmv.d.x f17, x8
li x8, 0xdd95300fb691954d
fmv.d.x f18, x8
li x8, 0xb2daa9e45091d3a8
fmv.d.x f19, x8
li x8, 0xba0d374a40464dfd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2d8db6a7c425a520
sd x10, 0(x9)
li x10, 0xf129038bbd58190a
sd x10, 8(x9)
li x10, 0xd39eb75e58eebe76
sd x10, 16(x9)
li x10, 0x9cc70543cf6dffb3
sd x10, 24(x9)
li x10, 0x72f87c4086207003
sd x10, 32(x9)
li x10, 0xb15658962c9cf4ec
sd x10, 40(x9)
li x10, 0x7846d4a0e973c766
sd x10, 48(x9)
li x10, 0x2e64fbb034a11144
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
srlw x13, x16, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x15, fflags, x0
fle.s x15, f15, f19
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, rne
csrrs x19, fflags, x0
froundnx.s f14, f18, dyn
csrrs x16, fflags, x0
mulw x17, x14, x19
mulhsu x20, x19, x15
divuw x13, x18, x19
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
fsub.s f13, f15, f17, rmm
csrrs x18, fflags, x0
fsgnjn.d f14, f19, f20
csrrs x17, fflags, x0
fminm.d f20, f14, f16
csrrs x18, fflags, x0
fmv.x.w x16, f20
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1480827773 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2778844552 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x20, f13, rmm
csrrs x18, fflags, x0
li x19, -4557574395424503514
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrs x20, mscratch, x19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, rmm
csrrs x20, fflags, x0
c.addiw x19, -15
remuw x15, x19, x19
c.nop
li x12, 2415919046
sw x15, 12(x12)
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x13
fence.i
fence.i
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f19, f17, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.w.x f14, x15
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 3
c.li x16, 6
li x11, 2415919068
fsw f17, 7(x11)
csrrs x17, fflags, x0
fmin.d f18, f17, f15
csrrs x15, fflags, x0
sraiw x13, x16, 12
fence.i
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 9(x10)
fmul.s f17, f16, f16, dyn
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rne
csrrs x18, fflags, x0
csrrci x20, mtval2, 12
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -6520516353610567489 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3715002506585490720 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6853070181696857695 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x17, mscratch, 10
fnmsub.s f19, f17, f18, f13, dyn
csrrs x14, fflags, x0
c.mv x17, x17
fsqrt.d f16, f18, rdn
csrrs x20, fflags, x0
fence.i
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 24
fence.i
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x15
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, -1105
rem x20, x14, x19
li x11, 2415919061
lh x17, 5(x11)
fmaxm.s f19, f18, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x16, 20
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fadd.s f20, f16, f16, rup
csrrs x15, fflags, x0
c.addw x13, x15
fle.d x18, f18, f18
csrrs x13, fflags, x0
c.srli x14, 39
fnmsub.d f13, f14, f13, f15, dyn
csrrs x15, fflags, x0
c.xor x14, x13
c.subw x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x20, x17, -398
fmv.x.d x19, f14
csrrs x20, fflags, x0
fence.i
fli.d f19, 0x1.0p-15
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x15, x18, -1692
mulh x19, x16, x19
remw x13, x13, x15
feq.s x20, f20, f14
csrrs x20, fflags, x0
c.lui x20, 0x19
fmsub.s f19, f19, f19, f17, dyn
csrrs x15, fflags, x0
fsgnjn.s f13, f13, f20
csrrs x16, fflags, x0
fmaxm.d f17, f14, f14
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x15, x15
fdiv.d f14, f16, f13, dyn
csrrs x15, fflags, x0
fltq.s x13, f15, f20
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x8)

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
