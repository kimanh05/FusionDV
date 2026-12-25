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
li x13, 0xccbeb82366718c0e
li x14, 0xf09d09eefbba6658
li x15, 0xe1c38dc73ca8a41b
li x16, 0x6d758981d885e488
li x17, 0xc615b0555ab0e13
li x18, 0xc68efe724397d4b7
li x19, 0x2a92457f97bd8775
li x20, 0x9a9121796055ea77
li x8, 0xfd51e9183d46d776
fmv.d.x f13, x8
li x8, 0xcd208b051f473c18
fmv.d.x f14, x8
li x8, 0x8c288d61a812e2c3
fmv.d.x f15, x8
li x8, 0x72eef2517e8c8aff
fmv.d.x f16, x8
li x8, 0xa2dfa94b983f09e5
fmv.d.x f17, x8
li x8, 0x5af158e3bb1e3c62
fmv.d.x f18, x8
li x8, 0x491668a54f32add0
fmv.d.x f19, x8
li x8, 0xcbd3b6711af4be30
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xacaeea6b92bd309a
sd x10, 0(x9)
li x10, 0x124aa52eaabdbf06
sd x10, 8(x9)
li x10, 0xd8ffd37645ea504e
sd x10, 16(x9)
li x10, 0xfc674f21af06bbaf
sd x10, 24(x9)
li x10, 0x5c2184d002c22e1
sd x10, 32(x9)
li x10, 0x2e0c91eb1cdc24c8
sd x10, 40(x9)
li x10, 0x317e816312d73886
sd x10, 48(x9)
li x10, 0xe1f2a314344fc076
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
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2046972205 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1871022621 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919069
c.ldsp x13, 16(sp)
fleq.d x15, f18, f18
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, rup
csrrs x14, fflags, x0
add x19, x14, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x16, x19
csrrsi x13, dcsr, 4
li x11, 2415919038
lw x17, 10(x11)
fmul.d f13, f13, f14, dyn
csrrs x19, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 11(x10)
csrrs x18, fflags, x0
fcvt.lu.d x16, f20, rmm
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
fadd.s f20, f17, f16, rdn
csrrs x15, fflags, x0
srliw x13, x16, 30
rem x15, x16, x19
fli.s f13, inf
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, -23
fnmsub.d f19, f16, f20, f19, dyn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x19, x13, x20
fence.i
fltq.d x14, f18, f15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919058
lbu x15, 8(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
c.slli x13, 35
froundnx.s f20, f16, dyn
csrrs x19, fflags, x0
li x2, 2415919052
c.ldsp x18, 8(sp)
fsgnjn.s f20, f20, f13
csrrs x20, fflags, x0
fence.i
fadd.s f20, f14, f17, dyn
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x16
fminm.d f16, f15, f17
csrrs x17, fflags, x0
fcvt.d.l f14, x14, dyn
csrrs x14, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x17
srl x14, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f16, f14, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x15, 49
mul x17, x20, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rtz
csrrs x14, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x14, x13
fence.i
csrrci x13, frm, 4
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 6(x9)
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 8(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fence.i
c.and x14, x14
remu x20, x16, x19
li x8, 2415919066
sb x19, 0(x8)
sraiw x20, x17, 20
div x18, x16, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x10)
divw x20, x13, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x20, x13, x18
mulh x13, x17, x20
fmul.d f19, f18, f18, rne
csrrs x14, fflags, x0
fle.s x18, f20, f20
csrrs x16, fflags, x0
mul x15, x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 30
fminm.d f19, f19, f13
csrrs x15, fflags, x0
fminm.s f16, f18, f20
csrrs x13, fflags, x0
li x12, 2415919068
c.lw x13, 16(x12)
li x18, 5438072813485962655
csrrw x19, instret, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 4714516052581912847
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x14, cycle, x19
mul x17, x13, x14
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x14
c.srai x15, 24
li x18, 1 # SDModel boundary_value: integer boundary operand
addw x17, x18, x15
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.d f15, f18, f20, f16, dyn
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, -28
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4237103317982337909 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6987092268881123296 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
add x14, x13, x19
flt.d x20, f18, f18
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f15, f20, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 23
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x16, x20
fmaxm.s f14, f14, f16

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
