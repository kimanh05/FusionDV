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
li x13, 0x8b98eb7b26b69fb2
li x14, 0x6bc3e402bbf290ec
li x15, 0xea831dec34b7ef9
li x16, 0x416535795c802739
li x17, 0x63da5a79b5f7b50f
li x18, 0x948eb165eb9199a0
li x19, 0x88b31cca91ecf205
li x20, 0xf3f0d25c948b9628
li x8, 0x730efb7c6b6c4f89
fmv.d.x f13, x8
li x8, 0xde3535f1864fedf7
fmv.d.x f14, x8
li x8, 0x857741892411381d
fmv.d.x f15, x8
li x8, 0x106c00358487010
fmv.d.x f16, x8
li x8, 0xcdd9e2d964a507ee
fmv.d.x f17, x8
li x8, 0xbb9f227e2d239cc9
fmv.d.x f18, x8
li x8, 0xf3709ab5ccb699cf
fmv.d.x f19, x8
li x8, 0xf39ac834dd1501fb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4eded671dcb92f8
sd x10, 0(x9)
li x10, 0xd48b7dda9dc2df83
sd x10, 8(x9)
li x10, 0x11172686e23f0fe2
sd x10, 16(x9)
li x10, 0x6291932db7221d04
sd x10, 24(x9)
li x10, 0x43cdc10d6f4b5317
sd x10, 32(x9)
li x10, 0x46134cf99f6ee8f1
sd x10, 40(x9)
li x10, 0x9decb77700baa068
sd x10, 48(x9)
li x10, 0xb051a12b7db545f5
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
fmul.d f20, f15, f18, dyn
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 8
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrs x19, fflags, x13
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 26
c.or x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x15, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 652020174 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2845338235 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
c.and x14, x13
fence.i
c.addi x18, -31
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x10)
c.addiw x19, -15
fence.i
fcvt.s.d f16, f17, rdn
csrrs x20, fflags, x0
addiw x19, x17, -1596
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 19
c.add x18, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x14, x17, -1817
csrrci x20, dcsr, 17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x20
slt x20, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.d x16, f13, f13
csrrs x17, fflags, x0
mulw x17, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f18, f17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.wu f20, x15, rdn
csrrs x18, fflags, x0
fence.i
c.xor x14, x14
mulh x20, x18, x20
c.and x14, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x15, -1516
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f18, f16, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x19, f20, f16
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x19, 1968
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x15, x18
fsqrt.s f17, f16, rtz
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
mulw x20, x14, x18
fltq.d x15, f14, f15
csrrs x18, fflags, x0
fminm.s f17, f19, f19
csrrs x13, fflags, x0
fcvt.lu.d x18, f16, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919044
c.sw x14, 8(x12)
li x2, 2415919047
c.sdsp x19, 0(sp)
divw x16, x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919062
c.ldsp x17, 0(sp)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x20, x13, x13
fcvt.s.d f16, f17, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
xor x20, x17, x20
sltiu x19, x14, -105
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 4(x10)
csrrs x14, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 7(x9)
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x13, x20, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x15
remu x17, x20, x16
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 5(x9)
li x2, 2415919049
c.ldsp x13, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919068
flw f19, 16(x8)
csrrs x18, fflags, x0
remw x16, x16, x13
mulw x14, x14, x15
li x16, -999948060910212612
csrrw x16, mtval2, x16
csrrwi x19, instret, 4
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x13, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
subw x18, x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x16, x15, 793
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2527876817198856688
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrw x19, mtval, x19
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x10)
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 10(x11)
fmv.w.x f19, x15
csrrs x20, fflags, x0
fence.i
fli.d f20, 0x1.0p-3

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
