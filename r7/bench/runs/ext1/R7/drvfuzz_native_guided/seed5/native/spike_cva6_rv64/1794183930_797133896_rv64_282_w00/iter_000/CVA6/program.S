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
li x13, 0x9fed11ca93b17aae
li x14, 0x6ba4038dd818d62b
li x15, 0xd0deb4d9926e566d
li x16, 0xd1aed1b3e520a8bd
li x17, 0xa2e806765ba9399c
li x18, 0x92a22bc231d828bb
li x19, 0x78dac0ce15a9313
li x20, 0xdade3472868182a3
li x8, 0x95c1ffb41668c5da
fmv.d.x f13, x8
li x8, 0x38c98a3b96503674
fmv.d.x f14, x8
li x8, 0xb4f3112faecc8d70
fmv.d.x f15, x8
li x8, 0x4d2fab74a67e6fef
fmv.d.x f16, x8
li x8, 0x89075c873c70882d
fmv.d.x f17, x8
li x8, 0x7f36d40807c3fd2
fmv.d.x f18, x8
li x8, 0xd05ebf0222ee6ce8
fmv.d.x f19, x8
li x8, 0x906701d11072bc81
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb4c5a16d563d563
sd x10, 0(x9)
li x10, 0x10046b87d0282872
sd x10, 8(x9)
li x10, 0x5f4d2d38e91ef645
sd x10, 16(x9)
li x10, 0x5f44d222b98dfe9f
sd x10, 24(x9)
li x10, 0x6af3f571ec70d501
sd x10, 32(x9)
li x10, 0xc22cd48f157db13c
sd x10, 40(x9)
li x10, 0xa9bce26e326d8a2e
sd x10, 48(x9)
li x10, 0x5f0ab81b3dc30b17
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
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f16, f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x15, x19, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x15, x18
fli.s f18, 0x1.0p-15
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x13, f13, f15
csrrs x14, fflags, x0
fmax.s f17, f18, f15
csrrs x13, fflags, x0
fence.i
fnmsub.d f16, f19, f17, f17, rmm
csrrs x18, fflags, x0
li x20, 3
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x15, frm, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, rmm
csrrs x17, fflags, x0
fence.i
sraw x20, x15, x13
li x2, 2415919066
c.lwsp x15, 8(sp)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x13, x14
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 6(x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x15, x16
csrrsi x16, dscratch0, 22
fcvt.w.d x16, f20, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f18, f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f16, f17, f17, rtz
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
andi x20, x17, 284
sub x18, x18, x17
fcvt.d.l f17, x15, dyn
csrrs x20, fflags, x0
fence.i
fcvtmod.w.d x16, f13, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 40
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x17, time, 1
fmv.w.x f18, x16
csrrs x16, fflags, x0
li x8, 2415919041
lhu x20, 7(x8)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x15, x15
c.ebreak
fcvtmod.w.d x16, f16, rtz
csrrs x13, fflags, x0
remw x17, x13, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x14, x20, x16
fclass.s x14, f20
csrrs x13, fflags, x0
c.nop
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 15(x9)
csrrs x16, fflags, x0
csrrwi x18, mtval2, 27
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x18, 1138
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f17, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.l.s x20, f18, dyn
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 39
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
divu x20, x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.w f19, x14
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
sraw x20, x17, x13
fminm.d f15, f16, f20
csrrs x14, fflags, x0
remw x18, x17, x15
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x16, x14
c.lui x17, 0x16
c.or x14, x13
c.li x16, -3
fmv.d.x f17, x19
csrrs x17, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 10(x11)
divuw x13, x14, x18
fadd.d f18, f20, f15, rtz
csrrs x16, fflags, x0
li x8, 2415919071
sw x18, 3(x8)
li x10, 2415919045
lw x14, 6(x10)
fmv.x.w x16, f14
csrrs x14, fflags, x0
fsgnjx.d f20, f13, f17
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x19, x17
mulw x13, x20, x19
lui x16, 585728
c.ebreak
fle.d x14, f17, f13
csrrs x19, fflags, x0
c.nop
c.nop
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
fadd.d f16, f15, f18, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mul x17, x17, x17
fsgnjn.s f17, f18, f13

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
