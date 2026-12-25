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
li x13, 0x580565a128eb29a0
li x14, 0x545d725fc33b16c8
li x15, 0x8f063d9179656fab
li x16, 0x4adde3ced74a1756
li x17, 0x4e1332f8a2ecb5f1
li x18, 0x7d1d5b1f2742527
li x19, 0xa7e900f03e5d1a05
li x20, 0x7210a1df1c36aa71
li x8, 0x39965eb98374126c
fmv.d.x f13, x8
li x8, 0x43f5df3012e42d20
fmv.d.x f14, x8
li x8, 0x512394f76633f906
fmv.d.x f15, x8
li x8, 0xd7192c87f9903b84
fmv.d.x f16, x8
li x8, 0x998aa8428a22b0f4
fmv.d.x f17, x8
li x8, 0x44e68831f706898c
fmv.d.x f18, x8
li x8, 0xe9d10c4317c91bce
fmv.d.x f19, x8
li x8, 0x35784cce1eb6792a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb9c58f727dcf1970
sd x10, 0(x9)
li x10, 0xa30fd1f5498b5ba2
sd x10, 8(x9)
li x10, 0xfbc796253af95c4c
sd x10, 16(x9)
li x10, 0x686456e9ee104533
sd x10, 24(x9)
li x10, 0xc886a6605c3ecc7c
sd x10, 32(x9)
li x10, 0x31527e1f00069c08
sd x10, 40(x9)
li x10, 0xc301dbf7a4b1623d
sd x10, 48(x9)
li x10, 0xdf6ac3ef08976ccf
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
sll x20, x16, x20
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 15(x12)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.w x18, f19
csrrs x18, fflags, x0
fsgnjx.s f18, f20, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
div x13, x13, x19
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 8(x9)
fnmsub.d f20, f16, f19, f14, dyn
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 40
fcvt.s.d f18, f17, rtz
csrrs x19, fflags, x0
fltq.s x15, f20, f18
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x17, fflags, x0
c.mv x17, x18
fence.i
c.nop
fence.i
fcvt.w.d x20, f17, rne
csrrs x15, fflags, x0
froundnx.s f16, f13, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f14, f18, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraw x15, x20, x20
c.li x13, 7
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 14(x10)
csrrs x13, fflags, x0
csrrci x15, mscratch, 10
fcvt.wu.d x20, f19, rtz
csrrs x13, fflags, x0
fnmadd.s f19, f20, f20, f16, dyn
csrrs x13, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x12)
fence.i
c.srai x13, 51
li x9, 2415919049
fsd f15, 2(x9)
csrrs x17, fflags, x0
fcvtmod.w.d x13, f15, rtz
csrrs x17, fflags, x0
sub x16, x16, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x17, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x17
fmv.x.w x18, f16
csrrs x16, fflags, x0
fcvt.wu.s x19, f19, dyn
csrrs x14, fflags, x0
fmin.d f18, f19, f15
csrrs x18, fflags, x0
addiw x16, x15, 52
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
or x20, x18, x19
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 2(x8)
fnmsub.s f16, f14, f15, f19, rdn
csrrs x18, fflags, x0
mulhsu x19, x15, x19
c.srai x14, 21
fcvt.l.s x16, f20, dyn
csrrs x17, fflags, x0
fmsub.d f20, f20, f17, f20, dyn
csrrs x19, fflags, x0
fltq.s x18, f18, f16
csrrs x13, fflags, x0
fminm.d f15, f15, f14
csrrs x19, fflags, x0
li x2, 2415919068
c.lwsp x20, 12(sp)
csrrci x15, dpc, 3
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x16, fflags, x0
fence.i
fli.s f19, 0.75
csrrs x19, fflags, x0
flt.s x19, f20, f17
csrrs x17, fflags, x0
mulh x19, x19, x13
fleq.d x13, f19, f18
csrrs x19, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2216604826 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3350188431 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x11, 2415919063
sh x20, 3(x11)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x12)
fleq.s x16, f17, f19
csrrs x20, fflags, x0
fmadd.d f13, f16, f20, f18, dyn
csrrs x15, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x14, -325
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x16, x13
lui x16, 528384
c.xor x13, x13
li x2, 2415919033
c.swsp x20, 16(sp)
fltq.d x14, f20, f16
csrrs x20, fflags, x0
fltq.s x16, f20, f19
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x20, fflags, x0
fli.s f19, 0.3125
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x13
div x19, x19, x19
fence.i
fmv.d.x f14, x14
csrrs x13, fflags, x0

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
