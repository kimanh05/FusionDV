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
li x13, 0xafa97911b877c02
li x14, 0x5d8aba75aa51da1f
li x15, 0xf1efdafa954e6aea
li x16, 0x1c11fb8f3aa98e94
li x17, 0xd2aa4e5dc6c83b80
li x18, 0x107791efa200692c
li x19, 0xd416ec6637911553
li x20, 0xe0f3dad93a0c5a63
li x8, 0x97324972d69381c5
fmv.d.x f13, x8
li x8, 0xb9c272d1bf42271c
fmv.d.x f14, x8
li x8, 0xbc94ebbe701a24d8
fmv.d.x f15, x8
li x8, 0x25316ec9f14741e5
fmv.d.x f16, x8
li x8, 0xd1bef9d7a58ab940
fmv.d.x f17, x8
li x8, 0x5f48c9667710f129
fmv.d.x f18, x8
li x8, 0x6ab5a37a00963f30
fmv.d.x f19, x8
li x8, 0x627f44749c74fe9f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xea688b9af7a7b34b
sd x10, 0(x9)
li x10, 0x687e9db802f5d54b
sd x10, 8(x9)
li x10, 0xf77ae127bed153df
sd x10, 16(x9)
li x10, 0x92886a879884ad9
sd x10, 24(x9)
li x10, 0xd8c734e70ff14fca
sd x10, 32(x9)
li x10, 0x56cd388a57eed36d
sd x10, 40(x9)
li x10, 0x90716fc386203145
sd x10, 48(x9)
li x10, 0x12d81e2363984d7a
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
mulhsu x13, x17, x14
fcvt.w.s x14, f14, rdn
csrrs x13, fflags, x0
fcvt.s.w f17, x14, rmm
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x18, fflags, x0
mulhu x16, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.subw x13, x13
remu x19, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
add x13, x14, x15
li x13, 18
li x13, 0 # SDModel boundary_value: integer boundary operand
csrrs x15, fflags, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x14, x13
li x15, 24
csrrw x15, mcause, x15
divu x16, x18, x15
c.slli x16, 58
fnmadd.d f17, f18, f15, f13, rne
csrrs x15, fflags, x0
fcvt.l.s x20, f17, dyn
csrrs x14, fflags, x0
fence.i
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x15, -29
sraw x17, x15, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x16, x20
c.nop
li x2, 2415919042
c.ldsp x16, 16(sp)
rem x17, x15, x17
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 16(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x17, f13, f15
csrrs x19, fflags, x0
fdiv.d f17, f20, f19, dyn
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x20, x19
li x12, 2415919037
sh x17, 0(x12)
li x2, 2415919039
c.lwsp x19, 4(sp)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 8(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
addi x16, x18, -688
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 11
fence.i
fence.i
li x8, 2415919059
sb x17, 10(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
subw x16, x16, x14
fcvt.d.wu f18, x19
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rup
csrrs x19, fflags, x0
li x12, 2415919036
lbu x15, 7(x12)
fmul.d f16, f15, f13, dyn
csrrs x14, fflags, x0
csrrwi x17, mscratch, 14
li x13, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x13, -1666
fmaxm.d f13, f17, f18
csrrs x19, fflags, x0
fcvt.w.s x14, f14, rup
csrrs x13, fflags, x0
li x2, 2415919037
c.swsp x20, 12(sp)
li x11, 2415919033
fsd f17, 7(x11)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.wu.d x14, f19, rmm
csrrs x17, fflags, x0
remu x15, x17, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
srliw x20, x18, 31
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 0(x8)
fle.d x17, f19, f14
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x18
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3189338806 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 548344463 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 5(x11)
csrrs x17, fflags, x0
li x17, 780478414280044300
csrrw x19, dscratch1, x17
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 1 # SDModel boundary_value: integer boundary operand
sraiw x18, x17, 3
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x20
c.andi x14, 28
fmaxm.d f17, f19, f13
csrrs x17, fflags, x0
li x2, 2415919060
c.lwsp x14, 12(sp)
lui x15, 36864
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 10(x8)
csrrs x20, fflags, x0
remu x19, x14, x20
sraiw x15, x19, 0
sub x15, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fle.d x17, f16, f18
csrrs x16, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
fmadd.s f19, f17, f20, f19, dyn
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x13, fflags, x0
fmaxm.s f18, f14, f16
csrrs x18, fflags, x0
fnmsub.s f16, f13, f16, f13, rtz
csrrs x13, fflags, x0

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
