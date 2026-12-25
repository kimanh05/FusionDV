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
li x13, 0xd38c48825ecf27ee
li x14, 0xb68551eab0f5c84f
li x15, 0x6ef4b4096b54c22
li x16, 0x533a9eb74bca5a1a
li x17, 0x17921cdd3cbd67a3
li x18, 0xa8324e9d2121d195
li x19, 0xfe4963a3de1b74ad
li x20, 0xd052c772a082c771
li x8, 0xc148a372d5cdc964
fmv.d.x f13, x8
li x8, 0x348de3852008ca1e
fmv.d.x f14, x8
li x8, 0xb81f151450a9de02
fmv.d.x f15, x8
li x8, 0xc29236fa2bd38b02
fmv.d.x f16, x8
li x8, 0x18334c00cdf636c
fmv.d.x f17, x8
li x8, 0x60e7d76b8b256186
fmv.d.x f18, x8
li x8, 0xdb683e312f50ebc8
fmv.d.x f19, x8
li x8, 0x5189028fd698e43c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x222adc546829da07
sd x10, 0(x9)
li x10, 0x37d5051478932180
sd x10, 8(x9)
li x10, 0x91805981a3f8ce6
sd x10, 16(x9)
li x10, 0xdea9d71c69d69c9f
sd x10, 24(x9)
li x10, 0xfd876abd867e4f08
sd x10, 32(x9)
li x10, 0xde5c409a312b0416
sd x10, 40(x9)
li x10, 0xf045135fa5e3a72a
sd x10, 48(x9)
li x10, 0x556dfced63474a09
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
c.subw x13, x13
fli.s f17, 2.5
csrrs x16, fflags, x0
li x8, 2415919044
sb x20, 15(x8)
li x17, 3836396976683825763
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval, x17
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 16(x9)
csrrwi x15, mtval2, 10
srl x20, x18, x13
xor x18, x20, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x18
fcvt.s.lu f18, x19, rup
csrrs x18, fflags, x0
srlw x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 1(x8)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x17, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
add x16, x13, x17
fcvt.l.d x20, f20, rmm
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x17, fflags, x0
fleq.d x20, f14, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x18, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.s x17, f13, f17
csrrs x20, fflags, x0
li x19, 25
csrrs x14, mcause, x19
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 13(x11)
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x20, x20, 1323
remuw x13, x17, x13
fcvt.d.w f18, x16
csrrs x13, fflags, x0
fcvtmod.w.d x19, f17, rtz
csrrs x15, fflags, x0
fence.i
fence.i
fence.i
c.slli x13, 26
flt.d x20, f19, f18
csrrs x16, fflags, x0
csrrci x17, dscratch0, 4
fsub.s f20, f18, f18, rdn
csrrs x15, fflags, x0
fminm.s f16, f14, f15
csrrs x14, fflags, x0
flt.s x15, f13, f14
csrrs x15, fflags, x0
fnmsub.s f20, f18, f13, f18, dyn
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x18, x19
li x8, 2415919032
c.ld x13, 16(x8)
fence.i
srliw x16, x18, 30
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 42
li x10, 2415919044
flw f15, 4(x10)
csrrs x15, fflags, x0
sub x13, x17, x17
li x10, 2415919051
flw f14, 0(x10)
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1157999010091415058 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4989000932898877779 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x16
fmax.d f13, f16, f19
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x17
fcvt.s.w f19, x19, rdn
csrrs x13, fflags, x0
mulhu x18, x13, x20
c.addw x13, x14
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x14, x20
fmul.s f20, f14, f18, rdn
csrrs x18, fflags, x0
fence.i
remw x18, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.d f15, f16, f15, rne
csrrs x15, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
fence.i
fnmadd.s f13, f15, f15, f20, rtz
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x14, x13
c.nop
fsgnjx.d f15, f13, f14
csrrs x20, fflags, x0
fmsub.s f14, f20, f16, f20, rne
csrrs x18, fflags, x0
fle.s x14, f19, f13
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
divu x15, x17, x19
li x9, 2415919048
c.ld x13, 16(x9)
fcvt.l.d x17, f15, dyn
csrrs x19, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 9(x11)
fence.i
fclass.d x17, f15
csrrs x20, fflags, x0
fence.i
c.li x13, -28
fmv.w.x f19, x18
csrrs x18, fflags, x0
fmsub.s f19, f18, f20, f16, rmm
csrrs x18, fflags, x0
fnmadd.s f18, f16, f19, f13, rtz
csrrs x16, fflags, x0
li x19, 5500829599364312444
csrrc x13, dpc, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.mv x20, x18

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
