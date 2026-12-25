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
li x13, 0x2617a6c41e4132a1
li x14, 0xbc46810faee36bd6
li x15, 0xdd54fde2d110d633
li x16, 0x635b18922af3b3d
li x17, 0x7914d4bebb4fd6c
li x18, 0xaaa683d3b1aea291
li x19, 0xd233407458badfc6
li x20, 0xe8e4c7688aabc818
li x8, 0xb759aa412dce4b3f
fmv.d.x f13, x8
li x8, 0x3e9945093ec06e2b
fmv.d.x f14, x8
li x8, 0x88ab9fc9dcb8d090
fmv.d.x f15, x8
li x8, 0xe828396d3341cc5c
fmv.d.x f16, x8
li x8, 0x4d8e661a4fd49738
fmv.d.x f17, x8
li x8, 0x74cdeffd438bd306
fmv.d.x f18, x8
li x8, 0x62c37a1aa0f90b2e
fmv.d.x f19, x8
li x8, 0x73dc2edafd58e81c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7a1b00b9a7f28d72
sd x10, 0(x9)
li x10, 0x6dd7a75add50e0f6
sd x10, 8(x9)
li x10, 0xcf0886cdc151efbf
sd x10, 16(x9)
li x10, 0x1ab084d48940f21
sd x10, 24(x9)
li x10, 0xc0d841a00285adcd
sd x10, 32(x9)
li x10, 0x89460a44c9dcbec3
sd x10, 40(x9)
li x10, 0xef609c893eeadbfc
sd x10, 48(x9)
li x10, 0xe1e1899f0a1e9320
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
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x16
c.addiw x18, -20
subw x16, x19, x13
fcvt.l.s x14, f17, dyn
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fsqrt.d f16, f16, rup
csrrs x17, fflags, x0
or x19, x17, x18
fmsub.s f18, f16, f13, f19, dyn
csrrs x15, fflags, x0
fence.i
fminm.d f13, f14, f15
csrrs x18, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 3(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x17, x19, -29
fcvt.d.s f19, f20
csrrs x19, fflags, x0
fli.d f14, 0.4375
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulh x20, x16, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x13, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x15, -1467
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x16
li x9, 2415919060
c.ld x14, 8(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
fcvt.s.lu f15, x13, rup
csrrs x17, fflags, x0
fltq.d x20, f17, f18
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x14, 1748
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -5234970706970298323 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -5880206635017805210 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
mulh x18, x17, x19
mulh x17, x18, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x14, dyn
csrrs x17, fflags, x0
c.li x14, -12
li x13, 2602387917344337014
csrrw x15, dscratch0, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x17
fence.i
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x17, x14
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x18, x20
fmax.s f18, f17, f13
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x19, dyn
csrrs x18, fflags, x0
srai x14, x17, 36
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x16, 0xffffd
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
add x15, x18, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x20, x16, x17
fmsub.s f15, f13, f17, f15, dyn
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -1
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 11(x8)
fcvt.wu.d x19, f19, dyn
csrrs x15, fflags, x0
li x18, -7036681572036649236
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x20, time, x18
fcvt.w.d x15, f19, dyn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x19, x15, 7
li x2, 2415919047
c.ldsp x16, 8(sp)
fence.i
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x12)
fence.i
rem x17, x20, x20
fmadd.d f19, f13, f13, f14, dyn
csrrs x18, fflags, x0
lui x19, 892928
li x11, 2415919041
sh x15, 14(x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x11, 2415919035
lbu x19, 2(x11)
divw x18, x17, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3677813087 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1019312917 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f17, f18, f16, f20, rtz
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x14, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -1585577994728199177 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 6458931104483793161 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.d f14, f13, rdn
csrrs x14, fflags, x0
fcvt.w.s x19, f20, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f19, f20, f14, f20, rtz
csrrs x17, fflags, x0
feq.s x18, f19, f17
csrrs x16, fflags, x0
fsqrt.d f17, f14, dyn
csrrs x17, fflags, x0
sraw x16, x18, x20
fleq.d x15, f14, f16
csrrs x20, fflags, x0
fence.i
fsqrt.d f13, f16, rdn
csrrs x16, fflags, x0
fnmsub.s f15, f17, f15, f16, rdn
csrrs x20, fflags, x0
fclass.s x17, f16
csrrs x16, fflags, x0
c.ebreak
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 3
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x15, dyn
csrrs x17, fflags, x0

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
