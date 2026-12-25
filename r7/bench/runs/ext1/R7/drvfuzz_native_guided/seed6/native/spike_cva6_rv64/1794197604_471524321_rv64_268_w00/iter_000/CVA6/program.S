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
li x13, 0x50dd3073a4298229
li x14, 0x6a51c94120b8f518
li x15, 0x97e359703a791963
li x16, 0x25835f2c2ef77c9
li x17, 0x8fa997b404bae989
li x18, 0x90f46f8f833b7b79
li x19, 0x8772eaaf1b91d23a
li x20, 0x55e2eab1e6b6f4e0
li x8, 0x4dfc364b0eaef3ce
fmv.d.x f13, x8
li x8, 0x9453b91e585bd4ef
fmv.d.x f14, x8
li x8, 0xb1ac4b68c1c6f30f
fmv.d.x f15, x8
li x8, 0xf1a82d5f145d945b
fmv.d.x f16, x8
li x8, 0x3ed59d4192c2b4b2
fmv.d.x f17, x8
li x8, 0xc561bff72ce65b7c
fmv.d.x f18, x8
li x8, 0x96f98454da8c4f3d
fmv.d.x f19, x8
li x8, 0xc220ea2a4b87fdb4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5121b163e384aae3
sd x10, 0(x9)
li x10, 0xc436b9033dc06a3a
sd x10, 8(x9)
li x10, 0x2961e2d601c7869b
sd x10, 16(x9)
li x10, 0xadb14a2187358a38
sd x10, 24(x9)
li x10, 0x27c4e5c20c669c62
sd x10, 32(x9)
li x10, 0x51d58dd116400534
sd x10, 40(x9)
li x10, 0x9c9b68f2ca2df679
sd x10, 48(x9)
li x10, 0x321a3f38cfe82e56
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x17, x14, x17
xori x18, x16, 841
fmaxm.d f15, f20, f13
csrrs x13, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 15(x8)
csrrs x20, fflags, x0
fround.s f13, f19, dyn
csrrs x19, fflags, x0
c.li x13, 9
fsgnjn.s f20, f19, f14
csrrs x14, fflags, x0
froundnx.d f13, f13, rdn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.d f14, f14, f16, rne
csrrs x15, fflags, x0
fsgnj.d f16, f17, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x15, x13
fcvt.d.s f16, f18
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x16, x15
fence iorw, io
fence.tso
fence.i
fsqrt.s f13, f20, rtz
csrrs x13, fflags, x0
csrrci x16, dpc, 15
fence.i
fmaxm.s f20, f14, f18
csrrs x20, fflags, x0
divu x13, x14, x19
fence.i
fcvt.w.s x19, f17, rtz
csrrs x14, fflags, x0
mulhu x18, x19, x16
slti x20, x17, -1646
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x14, x19
fltq.d x14, f14, f18
csrrs x20, fflags, x0
fmsub.d f16, f19, f16, f17, dyn
csrrs x20, fflags, x0
li x11, 2415919042
ld x17, 11(x11)
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, 19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
sraw x18, x14, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 6
mulhu x15, x15, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f14, f20, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x15
li x2, 2415919058
c.lwsp x18, 12(sp)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x16, x20
c.lui x19, 0xfffe0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 0(x12)
fleq.d x15, f14, f15
csrrs x16, fflags, x0
fence.i
fence.i
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 11(x12)
csrrs x13, fflags, x0
remu x16, x18, x18
fleq.s x15, f17, f17
csrrs x16, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 13(x8)
csrrs x17, fflags, x0
li x2, 2415919062
c.lwsp x18, 0(sp)
fcvt.d.lu f14, x16, rne
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x8)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 5(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mul x18, x14, x17
fnmadd.d f20, f18, f15, f16, rup
csrrs x19, fflags, x0
fence.i
li x8, 2415919041
fsd f13, 15(x8)
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srli x16, x16, 62
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhsu x16, x14, x18
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x15
c.andi x14, 6
fmax.d f13, f16, f17
csrrs x20, fflags, x0
slt x14, x19, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x18
divu x16, x13, x14
fmin.d f16, f20, f20
csrrs x19, fflags, x0
csrrwi x20, time, 31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.d x16, f16
csrrs x18, fflags, x0
mul x18, x14, x16
fnmadd.s f15, f16, f20, f19, dyn
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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
