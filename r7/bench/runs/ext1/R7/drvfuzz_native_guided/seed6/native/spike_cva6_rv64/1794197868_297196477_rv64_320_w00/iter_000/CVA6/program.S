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
li x13, 0x5f733e545b5e41f6
li x14, 0x59da483d1480319b
li x15, 0xc8757722589b4c79
li x16, 0xb99e45a9b4887b00
li x17, 0xe6280675b02a1d94
li x18, 0x5d1cc875f390a253
li x19, 0xf0e9c3fc827c458
li x20, 0xe77b1c307afb87a5
li x8, 0x4ca97f3136e01a8f
fmv.d.x f13, x8
li x8, 0x2ff0a52e4f63d48d
fmv.d.x f14, x8
li x8, 0x8dfe32a06a30e524
fmv.d.x f15, x8
li x8, 0xd8ef050e8f77ea27
fmv.d.x f16, x8
li x8, 0x8ed3e700250300c8
fmv.d.x f17, x8
li x8, 0x795c118b108a6ad
fmv.d.x f18, x8
li x8, 0x42feefdec95cb955
fmv.d.x f19, x8
li x8, 0x9cf08d8718a1d93d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7aa5b78ca9ced72
sd x10, 0(x9)
li x10, 0x713b2cbec6a357da
sd x10, 8(x9)
li x10, 0x53fc1043911abc16
sd x10, 16(x9)
li x10, 0x4f477233c1512528
sd x10, 24(x9)
li x10, 0xe2068493b47cf6ce
sd x10, 32(x9)
li x10, 0xfb1dc84c54da39a8
sd x10, 40(x9)
li x10, 0xe96b074beb1949a3
sd x10, 48(x9)
li x10, 0x8609b6aa48b10134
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
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 14(x10)
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x15, rtz
csrrs x20, fflags, x0
fence.i
divu x17, x16, x17
add x14, x13, x17
fence.i
fli.s f14, 4.0
csrrs x17, fflags, x0
fcvt.s.d f17, f18, dyn
csrrs x17, fflags, x0
c.ebreak
fadd.s f18, f20, f20, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919063
c.ldsp x15, 16(sp)
fmaxm.s f16, f19, f20
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mul x16, x17, x16
fmsub.d f14, f16, f13, f15, rne
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f18, f18, f20, rmm
csrrs x17, fflags, x0
fsub.d f19, f14, f15, dyn
csrrs x13, fflags, x0
fleq.d x16, f14, f17
csrrs x15, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, rup
csrrs x15, fflags, x0
mulhu x16, x18, x14
c.li x19, 3
fsqrt.d f20, f15, dyn
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x13, fflags, x0
c.lui x19, 0xfffee
sltiu x18, x15, 294
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x14, fflags, x0
fence.i
li x13, 4
csrrs x13, frm, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, rmm
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x13, x18
c.or x15, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x20
li x15, -2004652876195688919
csrrc x15, cycle, x15
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x13
addiw x14, x14, 1192
fsub.s f15, f17, f18, rne
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x9, 2415919068
lh x20, 13(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
sltu x18, x16, x17
li x17, 7469510092797038255
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, time, x17
fence.i
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x16, x16, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 27
sraw x17, x13, x19
fcvt.s.lu f20, x13, rtz
csrrs x15, fflags, x0
divuw x15, x20, x17
csrrwi x20, mtval, 16
rem x18, x19, x16
csrrwi x19, mtval2, 23
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
xori x19, x20, -505
fltq.s x17, f17, f15
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -8087879465194544150 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6962110338835996658 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmsub.s f16, f19, f14, f14, dyn
csrrs x17, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x18
fence.i
fmadd.s f14, f16, f17, f13, rtz
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x16
c.and x15, x14
fdiv.d f17, f19, f14, dyn
csrrs x19, fflags, x0
fround.s f19, f13, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.d f20, f13, f13, rdn
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 0(x10)
fmul.d f15, f19, f19, rmm
csrrs x19, fflags, x0
fmax.s f14, f13, f18
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x18
ori x18, x13, 598
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
fence.i
or x19, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x18, 143360
fmsub.d f16, f13, f13, f15, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x17, x18, x14
srl x15, x16, x17
li x8, 2415919032
flw f20, 16(x8)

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
