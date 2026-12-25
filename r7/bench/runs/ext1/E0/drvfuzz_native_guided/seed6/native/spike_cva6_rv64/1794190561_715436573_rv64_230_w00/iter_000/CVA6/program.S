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
li x13, 0x4736a4dff2f1b37
li x14, 0x3931ae3573fbd1b8
li x15, 0x5760d8983ecf0dcd
li x16, 0xd06804e77bf042b9
li x17, 0xe078bff7378790f4
li x18, 0xfcf0770f4c80c036
li x19, 0xcc4abffd6a7f3c8e
li x20, 0xb427d90071ba0d31
li x8, 0x25f61fe5afc6b8bf
fmv.d.x f13, x8
li x8, 0x41dad0d9e15e8949
fmv.d.x f14, x8
li x8, 0xd72c4bd0378d0bf7
fmv.d.x f15, x8
li x8, 0x35b6a2cd410ac383
fmv.d.x f16, x8
li x8, 0x937d621eb857dd27
fmv.d.x f17, x8
li x8, 0x70fceb23d6bce678
fmv.d.x f18, x8
li x8, 0xde5b57d195fd8da8
fmv.d.x f19, x8
li x8, 0x79f5338773ec1b22
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x289e6f7c3257740d
sd x10, 0(x9)
li x10, 0x7a680abe4b37d16d
sd x10, 8(x9)
li x10, 0xbff101901be3c9b4
sd x10, 16(x9)
li x10, 0xdb01b6f7d6c127e3
sd x10, 24(x9)
li x10, 0x581047f7ba886c28
sd x10, 32(x9)
li x10, 0x95acc26c9006247
sd x10, 40(x9)
li x10, 0x4a59f5cef436e334
sd x10, 48(x9)
li x10, 0xfd7df9e9085d975b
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
c.subw x15, x13
fence.i
fcvt.d.l f17, x14, dyn
csrrs x14, fflags, x0
fsgnjn.s f20, f19, f20
csrrs x17, fflags, x0
fmv.w.x f15, x14
csrrs x19, fflags, x0
fcvt.l.d x13, f17, dyn
csrrs x15, fflags, x0
subw x16, x14, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x19, x14
srli x13, x16, 57
fsqrt.s f15, f13, dyn
csrrs x15, fflags, x0
fmv.x.d x14, f20
csrrs x20, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 13(x12)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x13, x20
fence.i
fround.d f17, f13, rup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f17, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulw x16, x16, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x13
sll x15, x13, x19
mulhu x19, x16, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x15, 32
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x15
c.lui x18, 0x15
fence.i
c.li x17, -26
csrrsi x18, mtval2, 11
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 9
fmaxm.d f13, f20, f13
csrrs x18, fflags, x0
mulw x15, x13, x16
addiw x17, x20, -589
c.xor x14, x13
fence.i
fsgnj.d f19, f14, f18
csrrs x17, fflags, x0
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 16(x10)
li x10, 2415919069
sd x17, 12(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x15, x20
fadd.d f18, f13, f17, rmm
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fence.i
li x2, 2415919055
c.lwsp x17, 0(sp)
fence.i
mulhu x19, x13, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f17, f16, f16
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x14, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x15, fflags, 16
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x19
li x20, -4523792138293846173
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x13, time, x20
li x12, 2415919052
sh x16, 4(x12)
fadd.s f13, f14, f16, rup
csrrs x18, fflags, x0
fence.i
fcvt.d.lu f20, x15, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f19, 128.0
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x17, x17
fsqrt.d f15, f13, rtz
csrrs x18, fflags, x0
fsgnj.s f14, f14, f20
csrrs x15, fflags, x0
csrrci x16, instret, 19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x15
divuw x19, x19, x20
fsgnjn.s f17, f18, f14
csrrs x14, fflags, x0
fmul.d f20, f16, f16, rmm
csrrs x15, fflags, x0
li x10, 2415919072
sd x17, 15(x10)
li x11, 2415919061
c.lw x13, 8(x11)
froundnx.d f16, f16, rdn
csrrs x16, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 6(x10)
csrrs x15, fflags, x0
fsqrt.s f15, f20, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x13, fflags, x0
sra x16, x16, x20
c.li x15, -4
flt.d x14, f16, f19
csrrs x15, fflags, x0
fmv.w.x f13, x18
csrrs x14, fflags, x0
srlw x17, x18, x15
c.srai x14, 54
fcvt.s.l f18, x14, dyn
csrrs x17, fflags, x0
li x2, 2415919055
c.lwsp x13, 0(sp)
li x10, 2415919067
ld x17, 11(x10)
slli x16, x16, 52
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f19, f15, f20
csrrs x15, fflags, x0
fle.s x20, f15, f18
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup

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
