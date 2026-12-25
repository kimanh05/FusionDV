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
li x13, 0x2026c09ca7fad3e
li x14, 0x8bad6f2a85902c9b
li x15, 0xf4c2df02e00fcc64
li x16, 0x71515e66f7b0c721
li x17, 0xbe79484c74d50e04
li x18, 0xfd558decfcf7a9fd
li x19, 0x77d7e16ca59b426c
li x20, 0x5aa4b9fc32ff7221
li x8, 0x99136cf3e9a43c23
fmv.d.x f13, x8
li x8, 0x7562dd32b444b228
fmv.d.x f14, x8
li x8, 0xa54765d2836fd0e2
fmv.d.x f15, x8
li x8, 0xa3edd606c69c56d3
fmv.d.x f16, x8
li x8, 0xfb4a1726a2059065
fmv.d.x f17, x8
li x8, 0xb5f70fd3ef28c1b6
fmv.d.x f18, x8
li x8, 0xe8255aa06c6a1019
fmv.d.x f19, x8
li x8, 0x426aaa30b6c1989f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3347a553f6196a85
sd x10, 0(x9)
li x10, 0x9bfda656a84e0532
sd x10, 8(x9)
li x10, 0xf3bf075bd68e9376
sd x10, 16(x9)
li x10, 0xc1f0661025c3a0ed
sd x10, 24(x9)
li x10, 0xb95c9ccef252e85c
sd x10, 32(x9)
li x10, 0x59ff650d0e095eed
sd x10, 40(x9)
li x10, 0x1ee7feb3f99a063d
sd x10, 48(x9)
li x10, 0xe2e0e3f496ec0158
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x9, 2415919041
fld f13, 8(x9)
csrrs x20, fflags, x0
fminm.d f18, f20, f16
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x17, x15
fcvt.s.lu f18, x15, dyn
csrrs x14, fflags, x0
csrrci x13, dscratch0, 23
fmv.x.w x15, f16
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x16, fflags, x0
fltq.d x13, f15, f13
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, dyn
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x2, 2415919038
c.lwsp x19, 4(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x17, x18
fminm.s f16, f15, f18
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f20, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmv.d.x f17, x16
csrrs x16, fflags, x0
divuw x20, x16, x15
fence.i
fence io, iorw
div x20, x13, x19
fclass.d x19, f14
csrrs x15, fflags, x0
c.lui x14, 0xffff4
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -18
li x11, 2415919033
flw f18, 12(x11)
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x20
fmsub.d f15, f14, f14, f20, rup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.d x16, f13
csrrs x16, fflags, x0
fence.i
c.slli x20, 28
mulh x19, x16, x15
fsgnjx.s f18, f17, f16
csrrs x15, fflags, x0
fence.i
fsqrt.d f19, f18, rmm
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x20, x17, 6
fleq.s x18, f15, f13
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.d x14, f19, f20
csrrs x13, fflags, x0
fence.i
fence.i
li x19, 1141548120
csrrs x17, dcsr, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x18
c.subw x15, x14
c.sub x15, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x14, x19, x14
fcvt.d.s f14, f16
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 0(x10)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x17
feq.s x15, f20, f20
csrrs x16, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrs x19, frm, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x16, x14, 569
fli.s f16, 0.625
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x16, x20, x14
fmv.w.x f16, x18
csrrs x19, fflags, x0
c.srai x15, 35
c.lui x17, 0x11
fmaxm.d f17, f16, f19
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x14
li x13, -1030139265859514347
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x18, cycle, x13
fminm.s f14, f18, f20
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
add x14, x19, x19
c.li x16, -5
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x16, x19
fence.i
fleq.d x15, f20, f20
csrrs x17, fflags, x0
fence.i
mulhu x15, x13, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
fence.i
li x8, 2415919059
fsw f20, 7(x8)
csrrs x16, fflags, x0
fence.tso
fcvt.lu.d x19, f18, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033
flw f13, 15(x9)
csrrs x17, fflags, x0
li x19, -2872095219283011891
csrrw x18, mtval, x19
li x11, 2415919041
sh x17, 3(x11)
remw x13, x17, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)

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
