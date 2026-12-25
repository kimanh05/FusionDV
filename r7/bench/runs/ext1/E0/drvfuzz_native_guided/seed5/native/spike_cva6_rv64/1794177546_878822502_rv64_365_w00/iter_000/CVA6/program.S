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
li x13, 0xa42cf2afafff3098
li x14, 0xd2ceadcaf3ca5bd6
li x15, 0x6bb1e5befad89c3e
li x16, 0xcd199646c9e7ca10
li x17, 0xeff285d55cd50e24
li x18, 0xa9bd87f05629b020
li x19, 0x4f97b2e879823729
li x20, 0xea615098bd6283eb
li x8, 0xe9083bbd786c77ba
fmv.d.x f13, x8
li x8, 0xc17e0007ca456766
fmv.d.x f14, x8
li x8, 0x74ea020fccd4facf
fmv.d.x f15, x8
li x8, 0x3a346a9b595e798a
fmv.d.x f16, x8
li x8, 0x726ddc0ed21c8bc9
fmv.d.x f17, x8
li x8, 0x8e1ccc909fe9ea26
fmv.d.x f18, x8
li x8, 0xfd8635aee6af84ad
fmv.d.x f19, x8
li x8, 0xcc7b547be4419c00
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x52c047c0007904a6
sd x10, 0(x9)
li x10, 0x1277ac450a40aac1
sd x10, 8(x9)
li x10, 0x1edfe0bb442369ff
sd x10, 16(x9)
li x10, 0xaa0131f7bd1b153b
sd x10, 24(x9)
li x10, 0x9a546b790c9de608
sd x10, 32(x9)
li x10, 0x4f08f2722528ecb6
sd x10, 40(x9)
li x10, 0x2a414cb5112f10ba
sd x10, 48(x9)
li x10, 0x2fc76a96dd58533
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
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 5(x8)
divw x19, x19, x15
fmax.s f18, f18, f19
csrrs x19, fflags, x0
c.lui x18, 0x2
fcvt.l.d x16, f17, rdn
csrrs x16, fflags, x0
fmaxm.s f13, f18, f16
csrrs x16, fflags, x0
csrrci x18, cycle, 17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x17, x17
fence.i
fsub.d f14, f18, f13, dyn
csrrs x19, fflags, x0
fcvt.wu.s x17, f14, rdn
csrrs x20, fflags, x0
fence.i
fence.i
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x18, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x18
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 6(x12)
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x19
fence.tso
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x17
fmsub.d f17, f14, f15, f15, rup
csrrs x18, fflags, x0
divw x15, x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x18, x17, x20
divu x13, x20, x14
fence.i
sub x17, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x17, x16, x18
c.xor x15, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x20, x15, -1058
fcvt.w.s x15, f16, dyn
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f17, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f13, f19, f17, f17, rup
csrrs x13, fflags, x0
li x20, -2043281026653489264
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrs x16, time, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
add x20, x13, x15
fcvt.s.lu f14, x13, dyn
csrrs x20, fflags, x0
fence.i
flt.s x13, f20, f16
csrrs x19, fflags, x0
fdiv.s f20, f16, f14, dyn
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f15, f20, f15
csrrs x20, fflags, x0
fmul.s f19, f14, f14, rup
csrrs x20, fflags, x0
fminm.s f13, f13, f14
csrrs x13, fflags, x0
csrrwi x20, fcsr, 0
fsgnjn.d f14, f14, f14
csrrs x18, fflags, x0
li x10, 2415919072
fld f17, 11(x10)
csrrs x18, fflags, x0
fcvt.lu.s x15, f15, dyn
csrrs x19, fflags, x0
sll x14, x20, x13
c.andi x15, -13
fmin.s f19, f14, f13
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 12(x11)
fsqrt.s f14, f16, dyn
csrrs x16, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x13
fnmsub.d f18, f16, f15, f13, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
li x10, 2415919047
lb x20, 0(x10)
fence.i
fclass.d x14, f14
csrrs x19, fflags, x0
subw x20, x16, x19
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x20, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x14, x16
li x2, 2415919055
c.sdsp x15, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7823900785251157514 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3579680099406940625 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919048
c.swsp x14, 4(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x17, x13
fli.s f13, 0x1.0p-3
csrrs x18, fflags, x0
c.li x17, 24
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f20, f17, f17, f17, rtz
csrrs x20, fflags, x0
srli x15, x19, 43
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, 1498
c.or x13, x14
fsub.d f13, f14, f14, rmm
csrrs x20, fflags, x0
fltq.s x13, f19, f15
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x16, x17, x13
c.slli x19, 7
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f20, f13, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)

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
