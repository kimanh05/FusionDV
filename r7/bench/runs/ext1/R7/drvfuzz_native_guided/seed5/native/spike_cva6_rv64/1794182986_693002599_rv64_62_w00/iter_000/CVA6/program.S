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
li x13, 0xc9a8134b0774c187
li x14, 0x7078d9d312c8eab1
li x15, 0x8eca00b01214df4d
li x16, 0xa2f1cf3d89d7f5e3
li x17, 0xda46aa0f12d2a8b5
li x18, 0xac7733519dc0b18c
li x19, 0xe82b562328c6c105
li x20, 0x2e205e1d65f5e855
li x8, 0x1eabcf9fd7156aa
fmv.d.x f13, x8
li x8, 0xcd6069f9e0b5a00a
fmv.d.x f14, x8
li x8, 0x369d6d5c893a8fa1
fmv.d.x f15, x8
li x8, 0xbae4997c8eb74bb0
fmv.d.x f16, x8
li x8, 0x8ea5bd1b9c7ce903
fmv.d.x f17, x8
li x8, 0xe1265c818ed68332
fmv.d.x f18, x8
li x8, 0x8f17cfe94ba40cb2
fmv.d.x f19, x8
li x8, 0x9f2a98f27e1ea23e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1b569d78e3d5ccb9
sd x10, 0(x9)
li x10, 0xff5add3ad079e6f3
sd x10, 8(x9)
li x10, 0x438ab174a85ab2b4
sd x10, 16(x9)
li x10, 0xc59121d78f5509ed
sd x10, 24(x9)
li x10, 0xf380cea71f92ee55
sd x10, 32(x9)
li x10, 0x32300e09d248ffb9
sd x10, 40(x9)
li x10, 0x68386bd72025b56a
sd x10, 48(x9)
li x10, 0x5d62c253cb922b6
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
fence.i
rem x13, x16, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fcvt.wu.d x20, f14, rmm
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, dyn
csrrs x19, fflags, x0
fsgnjn.s f16, f14, f16
csrrs x17, fflags, x0
c.slli x18, 24
remu x19, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x18, fflags, x0
fence.i
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x8)
fsqrt.s f19, f13, rne
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.s f18, f17
csrrs x20, fflags, x0
li x9, 2415919032
lhu x14, 2(x9)
ori x20, x18, -289
li x14, -7294643075506838025
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, mtval, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x13, x13
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x14, x16
c.mv x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rtz
csrrs x16, fflags, x0
li x9, 2415919036
lh x15, 0(x9)
srliw x13, x13, 10
fcvt.l.s x15, f16, dyn
csrrs x13, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x13, x16, x19
fence.i
or x13, x15, x16
fli.d f19, 0.5
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
csrrci x16, fflags, 26
andi x19, x20, -512
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x17, f14, f20
csrrs x16, fflags, x0
fmax.s f18, f17, f15
csrrs x18, fflags, x0
fli.s f16, inf
csrrs x16, fflags, x0
lui x16, 630784
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x18
c.andi x13, 24
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 7(x12)
csrrs x18, fflags, x0
divuw x15, x13, x19
fdiv.s f14, f20, f18, rup
csrrs x20, fflags, x0
fminm.d f14, f13, f13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, rdn
csrrs x15, fflags, x0
fence irw, ir
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x17
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x14, f18, rup
csrrs x17, fflags, x0
fsgnj.d f14, f16, f17
csrrs x14, fflags, x0
fence.i
fmv.w.x f18, x16
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addw x13, x13, x18
li x11, 2415919033
fsw f14, 7(x11)
csrrs x14, fflags, x0
fsgnjx.d f13, f13, f14
csrrs x19, fflags, x0
fence.i
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 10(x12)
csrrs x15, fflags, x0
c.or x15, x15
divw x18, x19, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x16, x18
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x16, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 3(x11)
fmv.d.x f15, x14
csrrs x14, fflags, x0
divu x19, x14, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x16, x17
fcvt.d.wu f14, x13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, dyn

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
