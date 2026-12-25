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
li x13, 0xfa05814c07fc8fef
li x14, 0x262a90ec5792578e
li x15, 0x9ea52ef3e6240ad3
li x16, 0x7f1bac574a636822
li x17, 0xb89c6ba02b24683b
li x18, 0x9f19ba389e7b9acf
li x19, 0x13923cb66bb779b1
li x20, 0xd9765197e5f0a10e
li x8, 0x81a0ee5137c1858e
fmv.d.x f13, x8
li x8, 0x4dc99db5f21e1c58
fmv.d.x f14, x8
li x8, 0xaf17ba6a164ba756
fmv.d.x f15, x8
li x8, 0x57a5b068bc956d0c
fmv.d.x f16, x8
li x8, 0x97d35126d7f8b658
fmv.d.x f17, x8
li x8, 0xd36a1606d9a39b07
fmv.d.x f18, x8
li x8, 0xa3072abe902316a9
fmv.d.x f19, x8
li x8, 0x57d0370991b9c9ae
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef05c496bd5e4e33
sd x10, 0(x9)
li x10, 0x3b05ca34599ff6c0
sd x10, 8(x9)
li x10, 0xef0d4a11409ec3c1
sd x10, 16(x9)
li x10, 0x6bdfc61392d6ea77
sd x10, 24(x9)
li x10, 0xa553a5c2716349a8
sd x10, 32(x9)
li x10, 0x35ce51de46e3e1f6
sd x10, 40(x9)
li x10, 0x2b110bc8f39df3de
sd x10, 48(x9)
li x10, 0x6bcca95a00e0f648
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
li x11, 2415919065
fsw f15, 13(x11)
csrrs x15, fflags, x0
fcvt.d.wu f16, x14
csrrs x17, fflags, x0
c.and x15, x14
fence.i
divu x16, x18, x15
fcvt.lu.d x16, f14, rdn
csrrs x15, fflags, x0
fmaxm.s f13, f15, f13
csrrs x14, fflags, x0
fence.i
li x9, 2415919070
fsd f13, 8(x9)
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence r, ior
c.lui x15, 0xffff9
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, 4
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x15, x20
fence.i
li x13, 156
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x18, fcsr, x13
fle.d x17, f20, f15
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x16, 34
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x20, x15
li x12, 2415919058
flw f16, 2(x12)
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x13, x15
fminm.d f20, f19, f14
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, dyn
csrrs x18, fflags, x0
li x9, 2415919046
fld f17, 9(x9)
csrrs x15, fflags, x0
fcvt.w.d x16, f18, rup
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919067
fsw f13, 8(x10)
csrrs x19, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x16, fflags, x0
rem x17, x19, x19
fsqrt.d f20, f15, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x16, f16, f17
csrrs x15, fflags, x0
fsqrt.d f14, f14, dyn
csrrs x17, fflags, x0
li x13, 5030774424580499581
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrc x13, time, x13
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x14
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x19, x16, x16
rem x19, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x18, frm, 7
mulh x14, x15, x13
flt.d x14, f14, f16
csrrs x13, fflags, x0
fli.d f18, 0x1.0p-16
csrrs x15, fflags, x0
fcvt.lu.d x15, f18, dyn
csrrs x17, fflags, x0
remuw x15, x19, x13
fcvt.l.d x15, f17, rmm
csrrs x20, fflags, x0
fsgnjn.d f19, f18, f20
csrrs x14, fflags, x0
li x2, 2415919044
c.ldsp x18, 8(sp)
ori x14, x19, -1839
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 7(x9)
csrrs x15, fflags, x0
sll x20, x20, x14
fmax.s f17, f13, f14
csrrs x16, fflags, x0
fleq.s x15, f20, f19
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x20
mulw x17, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
fence.i
c.andi x13, -25
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f18, f14, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f19, x18, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x20, x15, -1628
li x8, 2415919056
flw f20, 9(x8)
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 7(x10)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x19, x13
c.srai x13, 43
fcvt.l.d x16, f14, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x14, x20, x17
li x8, 2415919053
lb x13, 3(x8)
li x15, -3495402101781412651
csrrc x15, cycle, x15
c.mv x16, x19
fcvt.w.s x19, f20, rmm
csrrs x15, fflags, x0
andi x13, x18, -1350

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
