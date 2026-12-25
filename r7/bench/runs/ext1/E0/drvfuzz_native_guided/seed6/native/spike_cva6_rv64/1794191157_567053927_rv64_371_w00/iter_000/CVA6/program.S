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
li x13, 0xfdfad8a56ad491bc
li x14, 0x1a7d8d9ea257b7b8
li x15, 0xd78ec2f35be20a16
li x16, 0x5e88028c4cf92941
li x17, 0xf8a82b9dec11c9d6
li x18, 0xf260bde7ae35e84b
li x19, 0x44cffc2082a5d98d
li x20, 0xe542a4275f0e1992
li x8, 0x69871678799550ff
fmv.d.x f13, x8
li x8, 0x9836c18487be84b3
fmv.d.x f14, x8
li x8, 0xb8010e4d1b9c50b6
fmv.d.x f15, x8
li x8, 0xc129978577ec9d71
fmv.d.x f16, x8
li x8, 0x455927cf513f4abd
fmv.d.x f17, x8
li x8, 0xd3bdeb55f63e81ec
fmv.d.x f18, x8
li x8, 0xf17b1403e1c75714
fmv.d.x f19, x8
li x8, 0xc24b63faee1f1f30
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd0b8ba6e039b191c
sd x10, 0(x9)
li x10, 0x95c8b1c8643777f7
sd x10, 8(x9)
li x10, 0x84c1935161204476
sd x10, 16(x9)
li x10, 0x7a79fc3637469b1a
sd x10, 24(x9)
li x10, 0xf51dd3df5e9db5e3
sd x10, 32(x9)
li x10, 0xac7ebf128f25fca5
sd x10, 40(x9)
li x10, 0x4b192e1ef134ce2a
sd x10, 48(x9)
li x10, 0xe93e96c8cb70d818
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
fcvt.l.s x14, f14, rup
csrrs x13, fflags, x0
srl x17, x18, x13
mulhsu x19, x17, x18
fround.d f17, f20, rdn
csrrs x18, fflags, x0
mul x15, x13, x15
fmsub.s f18, f15, f20, f20, rtz
csrrs x17, fflags, x0
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
fence.i
fence.i
li x9, 2415919051
c.ld x14, 16(x9)
fdiv.d f13, f15, f13, rup
csrrs x14, fflags, x0
remuw x14, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fence irw, ow
fence.i
fcvt.s.w f13, x17, rtz
csrrs x13, fflags, x0
c.slli x15, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x18, x14, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, rmm
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x19, f14, f15
csrrs x13, fflags, x0
fcvt.s.wu f20, x20, rdn
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x18, x20
fdiv.s f13, f20, f14, dyn
csrrs x18, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 15(x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 57
add x17, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 12(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fltq.d x15, f19, f17
csrrs x16, fflags, x0
feq.s x17, f19, f19
csrrs x18, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x10)
li x2, 2415919054
c.swsp x14, 12(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x18
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2498415079 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2461807829 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.andi x15, -14
mulw x13, x20, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x13, x15, x13
fcvt.d.lu f15, x16, rdn
csrrs x15, fflags, x0
c.nop
fence.i
or x16, x19, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x16, 15
c.nop
c.sub x13, x15
fcvt.wu.s x18, f13, rtz
csrrs x16, fflags, x0
divw x17, x19, x17
fnmsub.s f17, f14, f14, f20, dyn
csrrs x19, fflags, x0
andi x17, x14, -1448
fleq.s x15, f17, f14
csrrs x13, fflags, x0
fcvt.d.lu f14, x20, dyn
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x20
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x13
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x18, x20
slt x20, x14, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 16(sp)
slliw x13, x19, 8
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1731541258 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4063937814 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f14, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x15, 1209
mulw x19, x16, x18
remuw x16, x16, x14
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x20
fcvt.lu.d x18, f16, dyn
csrrs x20, fflags, x0
c.addi x18, 15
li x2, 2415919071
c.sdsp x17, 16(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x18, x14
c.sub x15, x14
fli.s f13, 0.625
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x15, x20, 107
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 6
fcvt.d.l f14, x13, rmm
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 26
fadd.d f20, f20, f17, rmm
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x18
csrrs x18, fflags, x0
fcvt.d.wu f16, x17
csrrs x19, fflags, x0
c.slli x20, 56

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
