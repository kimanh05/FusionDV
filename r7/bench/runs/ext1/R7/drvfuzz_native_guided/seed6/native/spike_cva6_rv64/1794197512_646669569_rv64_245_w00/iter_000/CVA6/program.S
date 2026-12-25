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
li x13, 0xb66525e7d4e763be
li x14, 0xddec3514d29cc70e
li x15, 0xbfb2f726cf9a67c
li x16, 0x983de001831e7426
li x17, 0x99c3b091771b5acb
li x18, 0x77cf2df9056a25b0
li x19, 0x1ed7ec1c32f881fc
li x20, 0x6e6d0815dc0e879c
li x8, 0xb3e76317ad0ae1f3
fmv.d.x f13, x8
li x8, 0x1e9a99ef6a830c6f
fmv.d.x f14, x8
li x8, 0x7bd4aba46bbb3c75
fmv.d.x f15, x8
li x8, 0xe5b67a312873d3aa
fmv.d.x f16, x8
li x8, 0x9fe56ea0a56a91ec
fmv.d.x f17, x8
li x8, 0xfdaef795f75d6115
fmv.d.x f18, x8
li x8, 0xa25f13c218790371
fmv.d.x f19, x8
li x8, 0xad52bc2ff34a98c7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7120931692380acb
sd x10, 0(x9)
li x10, 0x94b69c20bc5bea15
sd x10, 8(x9)
li x10, 0xd89c69ee4e64f2c
sd x10, 16(x9)
li x10, 0x61e179adfcf26a77
sd x10, 24(x9)
li x10, 0x8e3aad4484d28718
sd x10, 32(x9)
li x10, 0x81e5c1505a47781d
sd x10, 40(x9)
li x10, 0x57e1d476a6e825b7
sd x10, 48(x9)
li x10, 0xcc81e1bec365e19e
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
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 2415919040
flw f15, 0(x8)
csrrs x14, fflags, x0
fdiv.d f16, f15, f20, rup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
sub x20, x19, x19
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x19, x18
c.srli x14, 48
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 3(x8)
fdiv.s f15, f18, f18, rtz
csrrs x13, fflags, x0
ori x20, x20, -692
divw x16, x13, x13
fcvtmod.w.d x20, f15, rtz
csrrs x14, fflags, x0
fence.i
fence.i
c.ebreak
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x20
fcvt.s.lu f15, x16, rdn
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x16, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 17
fround.d f15, f15, rmm
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x17
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x11)
divu x14, x16, x18
mulhu x13, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x14, x20, x16
li x12, 2415919064
sh x14, 14(x12)
fence.i
mulhsu x16, x16, x13
fltq.s x15, f17, f16
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x17, fflags, x0
froundnx.d f18, f16, dyn
csrrs x14, fflags, x0
c.or x13, x13
fcvt.lu.d x17, f17, rtz
csrrs x18, fflags, x0
fdiv.d f16, f19, f14, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f16, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x17, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addiw x19, 28
fmadd.s f16, f16, f14, f14, rtz
csrrs x13, fflags, x0
c.addw x14, x14
fence.i
c.andi x14, 14
fence ior, irw
fmin.s f18, f16, f18
csrrs x15, fflags, x0
mulhsu x19, x15, x15
li x16, 6806917396220941279
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrs x13, cycle, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 0(x8)
csrrs x19, fflags, x0
slt x16, x18, x15
fence io, ior
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, rmm
csrrs x18, fflags, x0
fence.i
fleq.d x19, f14, f16
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x9)
fcvtmod.w.d x18, f16, rtz
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x11, 2415919070
c.sd x15, 0(x11)
fleq.s x19, f14, f16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x15
fence.i
fsub.d f15, f13, f17, rtz
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 0(x12)
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, rtz
csrrs x17, fflags, x0
fle.s x13, f13, f17
csrrs x16, fflags, x0
feq.s x15, f20, f20
csrrs x19, fflags, x0
xori x15, x15, -268
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x15, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x13, x14
li x10, 2415919066
fld f20, 14(x10)
csrrs x16, fflags, x0
fcvt.s.lu f20, x19, rtz
csrrs x14, fflags, x0
fence.i
fcvt.lu.d x16, f17, dyn
csrrs x16, fflags, x0
fcvt.wu.s x18, f20, dyn
csrrs x18, fflags, x0
mulw x15, x20, x14
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand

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
