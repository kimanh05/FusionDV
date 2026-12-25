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
li x13, 0xf51ab7f7cbcf61ad
li x14, 0xe4a59d4d5f446526
li x15, 0x8f4e61d5d8cdbf01
li x16, 0x13440c8328b8d1b7
li x17, 0xf7e6953e870d606b
li x18, 0x25f10ac388fe8d5b
li x19, 0x3a556e0f7cb1012e
li x20, 0x24c8a1b6e43f65d
li x8, 0xfe9457b902f7cf35
fmv.d.x f13, x8
li x8, 0x2351ce101aa6729a
fmv.d.x f14, x8
li x8, 0x34dd18bf862339ee
fmv.d.x f15, x8
li x8, 0x24fe1572caf31b9e
fmv.d.x f16, x8
li x8, 0x8f54b0ea95efcdf5
fmv.d.x f17, x8
li x8, 0x8be0788621ff3f79
fmv.d.x f18, x8
li x8, 0x8d0958b85bd1d360
fmv.d.x f19, x8
li x8, 0x922273fafc52079f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x674f88edb5b521de
sd x10, 0(x9)
li x10, 0xbd9930148185a424
sd x10, 8(x9)
li x10, 0xec941ecea9ad9e70
sd x10, 16(x9)
li x10, 0xce3c979d2cfb218f
sd x10, 24(x9)
li x10, 0x58c8e8a631390bff
sd x10, 32(x9)
li x10, 0xd3db5470c6e90293
sd x10, 40(x9)
li x10, 0xf942ad817325b8c3
sd x10, 48(x9)
li x10, 0x86e5d09843eefcf8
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
fence.i
c.sub x13, x14
fclass.s x20, f15
csrrs x16, fflags, x0
fminm.d f15, f17, f14
csrrs x13, fflags, x0
fleq.s x13, f14, f13
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 12(x11)
fcvt.wu.s x13, f16, dyn
csrrs x15, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x9)
c.mv x19, x16
fence.i
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f20, f18, f19
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x13, x13, x19
fsgnjn.s f18, f16, f16
csrrs x13, fflags, x0
divuw x15, x18, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x17, fflags, x0
fence.i
fleq.d x18, f15, f16
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.d x14, f18, rtz
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 8(sp)
remu x17, x15, x18
fence.i
fnmsub.d f20, f15, f20, f14, rdn
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f15, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 15(x11)
fround.d f20, f15, rdn
csrrs x13, fflags, x0
fmaxm.d f15, f16, f16
csrrs x19, fflags, x0
fclass.d x18, f14
csrrs x18, fflags, x0
li x12, 2415919049
c.sw x15, 16(x12)
mulhu x18, x17, x15
li x2, 2415919038
c.lwsp x15, 12(sp)
subw x13, x16, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x19
mulh x20, x16, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
sll x17, x15, x19
slli x15, x18, 43
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x19
c.li x13, -12
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x18
fnmadd.d f16, f13, f14, f15, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919044
c.ld x13, 16(x9)
fmv.x.d x19, f14
csrrs x17, fflags, x0
fmv.x.d x16, f13
csrrs x13, fflags, x0
add x19, x14, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x20
fence.tso
fnmsub.s f17, f20, f16, f18, rdn
csrrs x20, fflags, x0
fleq.d x16, f14, f19
csrrs x14, fflags, x0
and x15, x14, x18
remu x14, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 1
remw x17, x15, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 15(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slti x17, x17, 1812
fli.d f18, 1.0
csrrs x18, fflags, x0
fence.i
fence.i
fcvt.w.s x20, f14, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
divuw x18, x18, x19
c.addi16sp sp, 16
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x14, fflags, x0
subw x18, x16, x16
csrrci x17, dscratch1, 1
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x16, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.s f14, f19, rne
csrrs x16, fflags, x0
fsgnjn.s f13, f19, f19
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup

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
