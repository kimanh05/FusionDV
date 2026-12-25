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
li x13, 0x610b6f0273bc6298
li x14, 0xf7b393c0b8dd9a5c
li x15, 0x6abd7b33d368700b
li x16, 0x76d351eb94d97a78
li x17, 0x98ae43298946b5ca
li x18, 0x5c5e1df3b5639121
li x19, 0x9b1ee82b603732e7
li x20, 0xc61ae8a8f5c13153
li x8, 0x42cb6a5eebe6275e
fmv.d.x f13, x8
li x8, 0x18a76325f03a4919
fmv.d.x f14, x8
li x8, 0x87034f74cb962d30
fmv.d.x f15, x8
li x8, 0xd2e6cd32599de1ab
fmv.d.x f16, x8
li x8, 0x2b6d8a6d1fcf3ad1
fmv.d.x f17, x8
li x8, 0xefa74c756f1772aa
fmv.d.x f18, x8
li x8, 0xce6c72713e5f194
fmv.d.x f19, x8
li x8, 0x519d065bfc2524fb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x190ac7d180d3987d
sd x10, 0(x9)
li x10, 0x40c84aa42970f783
sd x10, 8(x9)
li x10, 0x1cc1c248de1a5535
sd x10, 16(x9)
li x10, 0x4776ee36e08dd589
sd x10, 24(x9)
li x10, 0x5c07e71e120820ba
sd x10, 32(x9)
li x10, 0x652b7b189713a6f2
sd x10, 40(x9)
li x10, 0x4336f5e8ce26bcc3
sd x10, 48(x9)
li x10, 0xbd0ef921249b04b6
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
fmv.w.x f18, x15
csrrs x15, fflags, x0
fence.i
fmsub.d f13, f14, f15, f20, rmm
csrrs x19, fflags, x0
fminm.s f15, f13, f17
csrrs x15, fflags, x0
li x8, 2415919052
lhu x15, 0(x8)
c.xor x13, x14
fence.i
divuw x16, x17, x20
fence.i
add x14, x13, x17
addi x19, x15, 84
fminm.s f19, f17, f18
csrrs x17, fflags, x0
div x18, x13, x15
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
mulhu x20, x15, x13
fle.s x16, f19, f18
csrrs x16, fflags, x0
fence.i
fmv.x.d x18, f13
csrrs x16, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 2(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f19, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x20, x14, x18
fmadd.d f17, f18, f17, f14, rup
csrrs x19, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 6(x12)
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x14, x17
fclass.d x16, f19
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x16, x18
fli.s f13, 65536.0
csrrs x18, fflags, x0
fminm.d f19, f18, f18
csrrs x20, fflags, x0
csrrci x13, dcsr, 3
feq.d x19, f15, f20
csrrs x20, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ori x13, x19, -1733
div x18, x13, x18
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 7(x11)
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f17, 16.0
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
addw x20, x18, x16
fsgnjx.s f20, f19, f20
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x16
c.slli x19, 61
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x20, fflags, x0
and x19, x17, x13
div x17, x18, x13
remw x16, x14, x16
c.nop
c.addw x13, x15
fsgnj.s f14, f13, f18
csrrs x19, fflags, x0
fle.s x14, f15, f17
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x9)
fcvt.d.lu f18, x19, rtz
csrrs x20, fflags, x0
fmv.x.w x14, f13
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1606249957558179075 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -5094153925306030552 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.d.s f15, f20
csrrs x17, fflags, x0
c.and x14, x13
c.and x13, x15
fsgnjx.d f15, f19, f18
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 23
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x14, f14, f16
csrrs x16, fflags, x0
fleq.d x20, f13, f15
csrrs x13, fflags, x0
remu x15, x15, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x18, x19, 41
fminm.s f18, f15, f16
csrrs x14, fflags, x0
li x8, 2415919067
fsd f16, 0(x8)
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fltq.d x18, f17, f20
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x20, x14, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x18, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f14, f19, f20
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 0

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
