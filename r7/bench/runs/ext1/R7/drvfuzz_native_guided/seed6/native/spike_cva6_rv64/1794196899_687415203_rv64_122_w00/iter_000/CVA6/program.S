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
li x13, 0x5454f08ac8d874b6
li x14, 0xcdedaa15a3925e97
li x15, 0x8f6557add668237a
li x16, 0x6bf7498ee562df32
li x17, 0x1ea1973865546ef3
li x18, 0xe6245a98cb25fe37
li x19, 0xfbe322059ed6e11b
li x20, 0x2fa6694c84ba7bd0
li x8, 0xd34343d26dbfce2d
fmv.d.x f13, x8
li x8, 0xff5b5c82ad67cefd
fmv.d.x f14, x8
li x8, 0x3cab7cc9f119cb5a
fmv.d.x f15, x8
li x8, 0xa5567ceaf24eb331
fmv.d.x f16, x8
li x8, 0xf30b4ccbb084955f
fmv.d.x f17, x8
li x8, 0x1a7005a19f5b11f7
fmv.d.x f18, x8
li x8, 0x65802b3698c7ae58
fmv.d.x f19, x8
li x8, 0xc910843848d996c4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x91d2d64d5df87c63
sd x10, 0(x9)
li x10, 0xdd6b65e13e0dfcc4
sd x10, 8(x9)
li x10, 0x2ddc82b60d99dad0
sd x10, 16(x9)
li x10, 0x67fcb2ba101be066
sd x10, 24(x9)
li x10, 0x1cbf10f316920e90
sd x10, 32(x9)
li x10, 0xcbd08409cdc4c91
sd x10, 40(x9)
li x10, 0xa8ceb212d7ce77cb
sd x10, 48(x9)
li x10, 0x6c1cdafccb748e5d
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
fminm.s f15, f13, f16
csrrs x14, fflags, x0
fcvt.s.w f13, x14, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
remuw x15, x15, x18
li x2, 2415919050
c.ldsp x20, 16(sp)
divw x15, x16, x17
fsub.s f15, f15, f14, dyn
csrrs x17, fflags, x0
fltq.d x16, f17, f16
csrrs x18, fflags, x0
fadd.d f14, f15, f17, rmm
csrrs x20, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 10(x10)
sllw x19, x20, x15
fcvt.d.wu f20, x14
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x13
fmv.w.x f15, x14
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, rmm
csrrs x16, fflags, x0
fmin.d f15, f16, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -28
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, -22
fence.i
fsgnjx.s f14, f18, f13
csrrs x19, fflags, x0
fnmadd.s f17, f18, f16, f14, rtz
csrrs x20, fflags, x0
fmul.s f13, f20, f17, dyn
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x19
fleq.d x15, f17, f19
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x20, x19, x13
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x13
srliw x19, x17, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919061
c.lwsp x13, 12(sp)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x16, x19
fence.i
mul x19, x18, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x16, x14, x17
fleq.d x15, f17, f19
csrrs x19, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x16
fminm.s f20, f19, f16
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fcvt.lu.d x19, f20, dyn
csrrs x14, fflags, x0
c.addw x14, x13
fcvt.d.lu f16, x13, dyn
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x18, -7074034271274301810
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrc x15, time, x18
fdiv.s f18, f14, f17, rmm
csrrs x19, fflags, x0
fsqrt.d f19, f18, rtz
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f17, f14, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fcvt.s.l f13, x19, dyn
csrrs x15, fflags, x0
li x8, 2415919070
flw f20, 10(x8)
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x16
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 5
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x17, x15
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x18, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x20, x17
fadd.s f18, f16, f18, dyn
csrrs x17, fflags, x0
c.slli x15, 40
fsgnjx.s f17, f14, f17
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, rmm
csrrs x19, fflags, x0
fsgnjn.s f20, f15, f14
csrrs x16, fflags, x0
fcvt.d.s f20, f20
csrrs x14, fflags, x0
li x16, -5762054051709321549
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrw x15, mtval, x16
csrrci x15, dcsr, 2
srl x16, x14, x20
fence.i
mulhu x17, x19, x13
addi x15, x13, -112
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
addi x18, x15, -1289
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f13, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fnmsub.s f20, f19, f20, f20, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f19, f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x18, x16, x20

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
