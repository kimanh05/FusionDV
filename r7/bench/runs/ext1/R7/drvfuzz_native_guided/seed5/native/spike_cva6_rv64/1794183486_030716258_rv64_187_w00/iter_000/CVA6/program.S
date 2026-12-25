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
li x13, 0x46a98fddd413351d
li x14, 0x53f89b5fc751ee93
li x15, 0x93c5312608bc1aaf
li x16, 0xa27012c5e9fb8dfa
li x17, 0x27b89503100167a9
li x18, 0xdd07b39fa47ab5
li x19, 0xa6246056ef5b7bf1
li x20, 0x44b88db40a495d7a
li x8, 0x1098cb0026c93f9b
fmv.d.x f13, x8
li x8, 0x5a1b513cc01cc72f
fmv.d.x f14, x8
li x8, 0xf461921d0b0ab869
fmv.d.x f15, x8
li x8, 0x7438669ea0ce124
fmv.d.x f16, x8
li x8, 0x53f8cd74634aa937
fmv.d.x f17, x8
li x8, 0xf8c6b8576b5cbf02
fmv.d.x f18, x8
li x8, 0x622b172f33f613fa
fmv.d.x f19, x8
li x8, 0x9536763e9e83779e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcb7fbdabf13b74c1
sd x10, 0(x9)
li x10, 0x5afa4bedfd2bbd03
sd x10, 8(x9)
li x10, 0xda961c93cd86ffdf
sd x10, 16(x9)
li x10, 0x9dd41d8681db81af
sd x10, 24(x9)
li x10, 0x4242cc07d74e8735
sd x10, 32(x9)
li x10, 0x430ec70d0cb96675
sd x10, 40(x9)
li x10, 0x24671b326807048e
sd x10, 48(x9)
li x10, 0x123bd8c23947727a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -4
fence.i
li x10, 2415919033
sb x16, 14(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, dyn
csrrs x15, fflags, x0
fcvt.w.s x16, f15, rmm
csrrs x13, fflags, x0
fround.d f14, f13, rdn
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x17
fcvt.lu.s x17, f15, rne
csrrs x19, fflags, x0
c.sub x14, x14
c.slli x14, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rdn
csrrs x16, fflags, x0
div x18, x15, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x15, x20, x15
fence.i
fence.tso
fmin.d f14, f13, f13
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srli x13, x17, 12
fsgnjx.d f13, f16, f16
csrrs x19, fflags, x0
fmv.d.x f18, x16
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f13, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.d x19, f15, f19
csrrs x15, fflags, x0
fmv.x.w x17, f17
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x13
li x10, 2415919065
fld f20, 11(x10)
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sub x15, x16, x18
c.or x13, x15
c.or x14, x13
fclass.d x18, f13
csrrs x20, fflags, x0
addw x15, x18, x16
fmadd.s f16, f18, f16, f13, rup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x16, -2416482628844922568
csrrs x15, dscratch0, x16
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 6(x12)
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 11(x10)
csrrs x17, fflags, x0
remw x13, x14, x18
fdiv.d f20, f17, f17, dyn
csrrs x20, fflags, x0
li x13, 21
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrs x20, fflags, x13
fmax.d f14, f18, f19
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x14, x17, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rne
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x14, dcsr, 15
c.and x13, x15
fmsub.d f18, f15, f18, f17, dyn
csrrs x14, fflags, x0
csrrwi x18, dscratch0, 17
srli x19, x17, 0
fround.s f16, f14, rdn
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x15, 1219
fence.i
divuw x13, x16, x16
fence.i
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x14, x18
fmv.d.x f16, x19
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
csrrci x14, fflags, 7
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 5(x10)
csrrs x16, fflags, x0
fcvt.w.s x17, f20, rmm
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
div x18, x19, x20
fleq.d x16, f16, f15
csrrs x14, fflags, x0
c.nop
c.addiw x14, 16
fence.i
lui x13, 348160
fadd.d f20, f17, f17, rtz
csrrs x15, fflags, x0
fence.i
fmul.s f15, f15, f20, rup
csrrs x20, fflags, x0
li x10, 2415919059
c.sw x15, 4(x10)
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x13, x18
fltq.s x19, f19, f16
csrrs x16, fflags, x0
mulh x17, x18, x15
divuw x20, x14, x19
froundnx.s f14, f19, dyn
csrrs x14, fflags, x0
fence.i
c.mv x15, x20
fsqrt.s f15, f16, dyn
csrrs x20, fflags, x0
csrrci x14, dpc, 25
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x19, x18
li x9, 2415919038
c.sd x14, 16(x9)
fadd.d f15, f19, f19, rmm
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f19, f13, f20
csrrs x17, fflags, x0
sra x13, x13, x15
fence.tso
fmax.s f13, f20, f19
csrrs x14, fflags, x0
addw x17, x20, x18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup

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
