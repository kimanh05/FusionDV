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
li x13, 0xb2c4d226dda3ccff
li x14, 0xf8d04a637389a3f3
li x15, 0xea62311b2c3d5bc7
li x16, 0xa58f696e6c23d6fb
li x17, 0x63c6bd46b86a6adc
li x18, 0x77b7cdba9e421372
li x19, 0xb44a0b1738c79dee
li x20, 0x933d618e5bdb354
li x8, 0xfa596dc20b6675b
fmv.d.x f13, x8
li x8, 0x10d284574a534e00
fmv.d.x f14, x8
li x8, 0x6c48d80c37386b9f
fmv.d.x f15, x8
li x8, 0xa99e4007db22bd18
fmv.d.x f16, x8
li x8, 0xbd0d9f9e509a77b3
fmv.d.x f17, x8
li x8, 0x9aae8dae023a23c1
fmv.d.x f18, x8
li x8, 0xe9ad84600065a577
fmv.d.x f19, x8
li x8, 0x872eb7985b8022ca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb5b6bbe97f44fd92
sd x10, 0(x9)
li x10, 0xfb40b240f70d38a5
sd x10, 8(x9)
li x10, 0x868189d54422b47b
sd x10, 16(x9)
li x10, 0x5c95e49214d09913
sd x10, 24(x9)
li x10, 0xae9be6f598289070
sd x10, 32(x9)
li x10, 0x7dc097f575e69244
sd x10, 40(x9)
li x10, 0xadfb079be2e84491
sd x10, 48(x9)
li x10, 0x48e1f9ece22b524e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 7(x11)
csrrs x20, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x14, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
fence.i
fltq.d x16, f19, f14
csrrs x16, fflags, x0
slliw x18, x19, 23
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919067
ld x14, 10(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 3
froundnx.s f18, f17, dyn
csrrs x15, fflags, x0
fminm.s f16, f18, f14
csrrs x16, fflags, x0
c.li x13, 27
rem x19, x17, x17
li x2, 2415919047
c.swsp x18, 12(sp)
fnmadd.s f19, f14, f18, f15, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
or x16, x19, x13
fence.i
fence.i
c.subw x13, x15
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x13, x17, x19
li x12, 2415919067
sb x15, 9(x12)
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x15, x17
fmv.x.d x20, f19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rdn
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f14, f20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919038
c.sdsp x13, 8(sp)
fnmadd.s f20, f16, f13, f14, dyn
csrrs x16, fflags, x0
fli.s f20, 0.25
csrrs x14, fflags, x0
csrrsi x20, dpc, 13
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 17
rem x17, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9090117591734550591 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -9137871463296844410 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x13, 11
froundnx.d f18, f19, dyn
csrrs x20, fflags, x0
fence.i
fsgnj.d f19, f17, f14
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x14, x17, 41
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x13, x20, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, dyn
csrrs x15, fflags, x0
c.lui x19, 0x7
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x17, x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f17, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slt x17, x19, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x19, 1582
divu x15, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919051
fld f20, 1(x11)
csrrs x19, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
or x13, x13, x14
div x17, x14, x18
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x16
li x8, 2415919053
lw x19, 16(x8)
c.addw x15, x13
feq.d x13, f20, f16
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
flt.s x16, f17, f14
csrrs x18, fflags, x0
subw x19, x19, x19
mulw x19, x16, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x15, f16, f19
csrrs x16, fflags, x0
fence.i
flt.s x14, f17, f13
csrrs x13, fflags, x0
fence.i
fli.s f16, min
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f19, f14, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x20, f14, rtz
csrrs x15, fflags, x0
li x10, 2415919070
c.sw x15, 12(x10)
c.nop
fli.d f18, 8.0
csrrs x17, fflags, x0
fltq.d x13, f17, f19
csrrs x20, fflags, x0
fmaxm.d f20, f14, f17
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x15, x17
xor x15, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.s f18, f19, f14, f14, dyn
csrrs x20, fflags, x0
fsgnjx.s f17, f19, f14
csrrs x16, fflags, x0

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
