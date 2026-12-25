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
li x13, 0x1d4ee2315a807ca1
li x14, 0x610d51f3b5f34225
li x15, 0xeb916ba90cde35c2
li x16, 0x8401efbbdec55f8e
li x17, 0x8b2a7f7918abb6bf
li x18, 0x3fa51db2c7ebf761
li x19, 0x876fcd6f10388521
li x20, 0x565a819d289df77d
li x8, 0x359f5ed67c45f70f
fmv.d.x f13, x8
li x8, 0x875268e8deacb50b
fmv.d.x f14, x8
li x8, 0xa037c680da031297
fmv.d.x f15, x8
li x8, 0xf2057aec1fd1254c
fmv.d.x f16, x8
li x8, 0x2bd8f3038c3a4a8f
fmv.d.x f17, x8
li x8, 0xbf8826be4d279e03
fmv.d.x f18, x8
li x8, 0x4f95208657c322af
fmv.d.x f19, x8
li x8, 0xd47e23f2be3f8ae1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8b4ba54ea9d6b148
sd x10, 0(x9)
li x10, 0x1ffa021274e77b44
sd x10, 8(x9)
li x10, 0x8b842ee3f65dfad8
sd x10, 16(x9)
li x10, 0x22278800c2cbc90b
sd x10, 24(x9)
li x10, 0x9274b347a5e22af7
sd x10, 32(x9)
li x10, 0xde9f24c96308ccde
sd x10, 40(x9)
li x10, 0xfeba2eb9d1c5fe78
sd x10, 48(x9)
li x10, 0xa4fd54927eee2d69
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -20
fclass.s x14, f18
csrrs x14, fflags, x0
li x15, 29
csrrw x18, mcause, x15
fcvt.wu.d x17, f14, dyn
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x16, fflags, x0
fcvt.w.d x13, f16, rdn
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f13, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.d x15, f19
csrrs x16, fflags, x0
sraw x15, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, rtz
csrrs x18, fflags, x0
fmin.s f13, f14, f13
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x15, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x17, x20
mulhu x13, x18, x18
fsqrt.d f19, f19, rup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
c.addw x13, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x19, fflags, x0
rem x17, x19, x18
remw x18, x18, x16
fsqrt.d f17, f13, dyn
csrrs x18, fflags, x0
fltq.d x17, f20, f16
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 33
mulhu x16, x18, x20
li x11, 2415919071
fsw f17, 14(x11)
csrrs x15, fflags, x0
fsgnj.s f18, f19, f19
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x16, -97
li x15, -677858114323264503
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x19, dscratch1, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 16(x9)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 34
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.d f16, f13, f13
csrrs x18, fflags, x0
li x9, 2415919060
sw x20, 14(x9)
mulh x13, x15, x14
fence.i
li x9, 2415919068
lw x20, 13(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x15, dyn
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xor x17, x17, x18
divu x16, x17, x19
c.li x17, 27
fcvt.s.l f20, x17, rmm
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x15, x19
c.addi x14, 15
fcvt.lu.d x20, f20, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x16, -15
fmv.d.x f15, x13
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 16
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 4(x11)
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 13(x12)
fence rw, rw
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x15, x15, x19
fdiv.s f17, f17, f20, dyn
csrrs x15, fflags, x0
li x13, -642589876964603815
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, cycle, x13
fence.i
mul x13, x14, x18
feq.s x14, f15, f15
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x15, x14
fence.i
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x19, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x19, x16, x17
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 8(x10)
flt.s x15, f17, f15
csrrs x19, fflags, x0
fmul.d f17, f20, f15, dyn
csrrs x16, fflags, x0
c.nop
fcvt.s.lu f17, x14, dyn
csrrs x19, fflags, x0
or x18, x13, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, rne
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x16, fflags, x0
fence.i
divu x18, x18, x16
fnmadd.s f19, f13, f13, f13, rtz
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x16, x17
fence.i
fcvt.s.wu f15, x13, dyn
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x15, x15
rem x18, x14, x18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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
