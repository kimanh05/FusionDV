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
li x13, 0xeae2df62e56745e8
li x14, 0xac6d2bc2aae9d3f0
li x15, 0x2caf142584173f80
li x16, 0x3581373bc7cf56d6
li x17, 0xfeff8b3e3956fd3f
li x18, 0xfe8bd5da4ea6a482
li x19, 0xb819baf087ee33e8
li x20, 0x6d7489d8cf8dfdc1
li x8, 0x40ab8fde81cec287
fmv.d.x f13, x8
li x8, 0x1acc64b29033221c
fmv.d.x f14, x8
li x8, 0xf11196f64cbe4063
fmv.d.x f15, x8
li x8, 0xd3c73475db4341ba
fmv.d.x f16, x8
li x8, 0x9e9717c140b53aec
fmv.d.x f17, x8
li x8, 0x40f39ad94da1ef79
fmv.d.x f18, x8
li x8, 0x8158f94edb2bdf8d
fmv.d.x f19, x8
li x8, 0x53065bad9b61bbde
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd36cfc4facb07276
sd x10, 0(x9)
li x10, 0x6fba681d1104b034
sd x10, 8(x9)
li x10, 0x8124a9480715fd2e
sd x10, 16(x9)
li x10, 0xb5520b59f0f83d2c
sd x10, 24(x9)
li x10, 0x819fcd8e08763ccc
sd x10, 32(x9)
li x10, 0x4d5e632207103114
sd x10, 40(x9)
li x10, 0x84c87446f5a19784
sd x10, 48(x9)
li x10, 0x291872e4cf1f9a95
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
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -21
fsub.d f17, f14, f15, rup
csrrs x13, fflags, x0
flt.s x18, f15, f16
csrrs x13, fflags, x0
li x11, 2415919047
sd x15, 14(x11)
fcvt.l.s x19, f16, rdn
csrrs x16, fflags, x0
fence.i
mulhu x14, x15, x14
fence.i
mulw x15, x13, x19
fli.d f13, 0x1.0p-16
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 23
fence.tso
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 4(x8)
li x9, 2415919063
c.sw x13, 8(x9)
divu x17, x14, x14
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x15, fflags, x0
li x17, -4768647563028759806
csrrs x18, dscratch1, x17
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x14
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f17, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 4
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x19
remu x13, x17, x18
srl x13, x19, x17
li x20, 137
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrs x15, fcsr, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x14, f15
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x17, frm, 5
fence.i
fcvt.d.s f13, f18
csrrs x15, fflags, x0
c.xor x14, x13
fsgnj.d f14, f18, f13
csrrs x14, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x11)
fence.i
fleq.s x16, f20, f15
csrrs x18, fflags, x0
fmul.d f16, f19, f16, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x13
fdiv.s f17, f14, f16, dyn
csrrs x17, fflags, x0
ori x15, x17, 1299
fence.i
c.and x13, x13
remuw x15, x17, x13
fence or, iorw
fminm.s f20, f18, f15
csrrs x18, fflags, x0
flt.s x17, f18, f14
csrrs x17, fflags, x0
fence.tso
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, rmm
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.d f16, f17, rup
csrrs x15, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 3(x8)
fcvt.l.s x15, f14, rmm
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.s f13, f17, rtz
csrrs x17, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 12(x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x18, 3
fcvt.s.lu f20, x17, dyn
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 8(sp)
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x15, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x13, fflags, x0
fsgnj.d f17, f18, f13
csrrs x20, fflags, x0
remu x15, x18, x16
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
fmax.s f14, f15, f13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x13, f16, f17
csrrs x15, fflags, x0
csrrci x20, mscratch, 3
mulh x20, x20, x20
fmul.d f20, f13, f16, rup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 5620515860803971087 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -2986155062929196058 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, dyn
csrrs x13, fflags, x0
divuw x16, x19, x19
c.slli x14, 42
fle.s x17, f18, f15
csrrs x18, fflags, x0
c.slli x20, 58
fnmsub.d f17, f20, f14, f13, dyn
csrrs x20, fflags, x0
li x14, 8
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, fflags, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2051371439249320376 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4070893244102825113 # Pseudo instruction for data-sensitive setup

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
