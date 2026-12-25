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
li x13, 0x842298ca994040a1
li x14, 0xc7c8bfafbd4e644
li x15, 0xe11c667459d170b2
li x16, 0x869162a4af8eda5d
li x17, 0x44b1a1ac770d7798
li x18, 0xcab25ed9cd676ea2
li x19, 0xb8675770a079258c
li x20, 0x58aa7fa08d944cfe
li x8, 0xc487d246a0dde39e
fmv.d.x f13, x8
li x8, 0xdf0fcb41003590d7
fmv.d.x f14, x8
li x8, 0xe2f8d72df5c527d8
fmv.d.x f15, x8
li x8, 0xedb49f6daaf9c7e4
fmv.d.x f16, x8
li x8, 0x1c4e7e8d5fd37185
fmv.d.x f17, x8
li x8, 0xfc239be4565cb1cc
fmv.d.x f18, x8
li x8, 0x636d181efc2c6d03
fmv.d.x f19, x8
li x8, 0xeabb4629798c3dcb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x28d6c1d1da24890a
sd x10, 0(x9)
li x10, 0x8100d279338d1e5f
sd x10, 8(x9)
li x10, 0xb35b3af2a8b40ef3
sd x10, 16(x9)
li x10, 0x6e2bcc7604b9832e
sd x10, 24(x9)
li x10, 0x600bc540e6b7787e
sd x10, 32(x9)
li x10, 0x22f24db100302f11
sd x10, 40(x9)
li x10, 0xfb7e7b9c8eb3c96b
sd x10, 48(x9)
li x10, 0xaebc2e0bff78ce8b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fence.i
flt.s x15, f20, f14
csrrs x18, fflags, x0
li x15, 4
csrrs x15, frm, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rtz
csrrs x14, fflags, x0
c.sub x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2422613600 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2415592382 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f18, f18, f18
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x17, x20
c.li x13, -7
fcvt.wu.d x15, f16, rmm
csrrs x17, fflags, x0
divw x20, x20, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, rtz
csrrs x18, fflags, x0
fclass.s x16, f16
csrrs x17, fflags, x0
li x11, 2415919035
fsd f20, 15(x11)
csrrs x13, fflags, x0
fclass.d x20, f15
csrrs x16, fflags, x0
fround.d f15, f14, dyn
csrrs x15, fflags, x0
fsgnjx.s f16, f15, f19
csrrs x16, fflags, x0
srli x13, x16, 19
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, rmm
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.xor x14, x13
li x18, 1107986644
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x18, dcsr, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x16, 22
flt.s x19, f20, f17
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x15, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x16, x17, x20
andi x17, x15, -907
li x2, 2415919067
c.lwsp x14, 4(sp)
fcvt.lu.d x18, f19, rne
csrrs x15, fflags, x0
fcvt.s.lu f14, x13, dyn
csrrs x18, fflags, x0
fmv.w.x f18, x18
csrrs x16, fflags, x0
li x9, 2415919033
lw x15, 1(x9)
fcvt.l.s x16, f13, dyn
csrrs x14, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x18, x19, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x16, x15
fence.i
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 9
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 15(x10)
csrrs x17, fflags, x0
addi x14, x17, -1686
fnmsub.s f17, f13, f13, f20, dyn
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, dyn
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x18, x17
fsqrt.d f17, f19, dyn
csrrs x16, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 9(x12)
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
c.slli x14, 25
fence.i
fence.i
fence.i
c.lui x13, 0xa
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919050
sw x17, 0(x9)
srli x17, x18, 8
xori x15, x13, 326
li x11, 2415919042
lb x16, 15(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x13
mulhsu x16, x17, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x17, x15
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.d f14, f13, f15, f14, rmm
csrrs x18, fflags, x0
fli.s f20, 0x1.0p-15
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x19, x17
fence.i
fsub.s f13, f14, f14, dyn
csrrs x17, fflags, x0
divu x14, x19, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.slli x15, 27
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2228778503025719241 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -8493336631205766411 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f15, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x14, fflags, x0
csrrwi x13, dscratch0, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x14, f18
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 6
remu x18, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3047794808778926551 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4928370323858032719 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919054
c.sw x14, 12(x11)
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x18
c.and x14, x14
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 11(x9)
fminm.d f18, f19, f13
csrrs x17, fflags, x0
c.ebreak
c.srli x13, 56
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0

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
