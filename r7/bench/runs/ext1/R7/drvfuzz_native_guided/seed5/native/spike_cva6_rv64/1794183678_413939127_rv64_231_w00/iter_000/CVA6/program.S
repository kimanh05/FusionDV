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
li x13, 0x36ca23467344797b
li x14, 0xb27c31275170ef88
li x15, 0x6f9a6cff29b80141
li x16, 0xb53be60d958f1cff
li x17, 0x43e668f720c004fc
li x18, 0x24fbc518a2cf27af
li x19, 0xee31172e785b03bb
li x20, 0xfbf5ab48fbf7eae9
li x8, 0xb4b0f77521ff862e
fmv.d.x f13, x8
li x8, 0x15d31e2fe5b9e7eb
fmv.d.x f14, x8
li x8, 0x96ebf15020923e2f
fmv.d.x f15, x8
li x8, 0xce952def24399d0a
fmv.d.x f16, x8
li x8, 0xca3c338bfc0f4268
fmv.d.x f17, x8
li x8, 0x8f463d448d1d63d9
fmv.d.x f18, x8
li x8, 0xf2e193f5624d1708
fmv.d.x f19, x8
li x8, 0x76daab62a0da706e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfcf2010c451e7f65
sd x10, 0(x9)
li x10, 0x47ca859902180514
sd x10, 8(x9)
li x10, 0x266e4d39f5b66f69
sd x10, 16(x9)
li x10, 0xff13e9510152dc06
sd x10, 24(x9)
li x10, 0x22e149e58b89eb97
sd x10, 32(x9)
li x10, 0xfc5981b364de93bb
sd x10, 40(x9)
li x10, 0xfa4f2b38bd451585
sd x10, 48(x9)
li x10, 0x2664e68c79cd0bd2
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
fcvt.s.w f20, x18, rdn
csrrs x19, fflags, x0
c.and x14, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x17
fence.i
fcvt.w.d x20, f14, rup
csrrs x14, fflags, x0
fltq.d x18, f20, f15
csrrs x13, fflags, x0
c.li x15, -13
fence.tso
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.li x20, -25
fcvt.d.lu f16, x19, rdn
csrrs x19, fflags, x0
srliw x14, x20, 29
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x14
or x14, x14, x20
divu x19, x16, x14
li x9, 2415919062
sh x17, 10(x9)
srl x15, x18, x17
fence.i
div x14, x14, x14
c.andi x15, 8
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x17, -1303
fli.s f19, 2.0
csrrs x18, fflags, x0
fence.i
c.and x13, x14
fence.i
fnmsub.d f18, f20, f20, f15, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f20, f17, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x20, instret, 24
c.srai x13, 31
fcvt.s.wu f14, x17, dyn
csrrs x15, fflags, x0
divu x14, x17, x20
fmaxm.s f14, f15, f17
csrrs x13, fflags, x0
fence.i
div x17, x17, x16
srli x14, x19, 28
c.slli x14, 28
li x13, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f18, f14, f13
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f14, f19, f17, f16, rdn
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x14
fltq.d x13, f16, f14
csrrs x17, fflags, x0
li x11, 2415919063
fld f19, 11(x11)
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x16
fence.i
sltu x15, x18, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x18, x15, 17
remu x16, x20, x14
c.lui x20, 0xfffe9
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 14(x9)
c.sub x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sraiw x19, x20, 20
fence.i
li x10, 2415919032
c.sd x15, 8(x10)
li x2, 2415919060
c.swsp x15, 16(sp)
c.xor x13, x13
div x17, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sraw x13, x19, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srai x14, x15, 36
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x20, x13
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x14, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x16, 13
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x13, x16
li x20, -9223372036854775781
csrrs x15, mcause, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x19, x20
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x9)
li x10, 2415919042
lb x17, 16(x10)
remw x16, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x18, f16
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f18, f14, f15, dyn
csrrs x16, fflags, x0
c.addw x13, x15
fcvt.l.d x15, f15, rtz
csrrs x15, fflags, x0
fnmadd.d f16, f15, f19, f19, dyn
csrrs x14, fflags, x0
c.and x15, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, dyn
csrrs x13, fflags, x0
csrrwi x18, dpc, 16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, rdn
csrrs x16, fflags, x0
fcvt.s.lu f15, x16, rtz
csrrs x14, fflags, x0
fcvtmod.w.d x20, f19, rtz
csrrs x19, fflags, x0
fence.i
fmadd.s f13, f18, f13, f13, rdn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup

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
