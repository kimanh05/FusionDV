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
li x13, 0x7bb8e5d4d904a26b
li x14, 0x76dcfc92f18a509
li x15, 0x93fb74100ebf90e6
li x16, 0x581f2ee9cb8e6ae8
li x17, 0x72d1a9bc1390f513
li x18, 0x70f71e6d901381ec
li x19, 0x8161cc78af2b482
li x20, 0x15c1d62c4f8e7226
li x8, 0x9baa05089a475
fmv.d.x f13, x8
li x8, 0xcd65a96b51984216
fmv.d.x f14, x8
li x8, 0xff1a8129a5c17519
fmv.d.x f15, x8
li x8, 0xa519d8ccea75249b
fmv.d.x f16, x8
li x8, 0x9e4e175e56c202af
fmv.d.x f17, x8
li x8, 0xfb441eacfdcc1a3d
fmv.d.x f18, x8
li x8, 0x4cdb12e4a518d31c
fmv.d.x f19, x8
li x8, 0xd852269ba92cc55c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcf526958d6498eaa
sd x10, 0(x9)
li x10, 0x6ba3b4afe7dd71d4
sd x10, 8(x9)
li x10, 0xd0ef43993e2843af
sd x10, 16(x9)
li x10, 0xebc73d6690e82357
sd x10, 24(x9)
li x10, 0xc2f46a39a27ea52
sd x10, 32(x9)
li x10, 0x617606c4d516d927
sd x10, 40(x9)
li x10, 0x42223fd71c9ba210
sd x10, 48(x9)
li x10, 0x945e28b2c179fb71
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
slliw x19, x19, 2
li x9, 2415919064
sw x19, 14(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fli.d f20, 0.4375
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f17, f19, f17
csrrs x20, fflags, x0
froundnx.d f18, f20, dyn
csrrs x17, fflags, x0
xor x13, x19, x14
fcvt.wu.d x14, f13, rne
csrrs x16, fflags, x0
c.li x20, 4
remu x13, x14, x18
fminm.d f20, f19, f15
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2141011932 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1616821202 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.d x19, f18, f16
csrrs x18, fflags, x0
fmaxm.d f18, f13, f19
csrrs x18, fflags, x0
srlw x13, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x14, rmm
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x20, x13
c.add x14, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.d f16, f20, dyn
csrrs x14, fflags, x0
fmv.d.x f15, x14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.slli x15, 4
mul x17, x15, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x15, x17
fmax.s f13, f14, f18
csrrs x14, fflags, x0
li x8, 2415919065
flw f15, 0(x8)
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 35
fcvt.d.l f18, x17, rmm
csrrs x15, fflags, x0
c.srai x15, 57
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
fcvt.s.d f17, f17, dyn
csrrs x15, fflags, x0
rem x20, x17, x17
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsgnj.d f20, f18, f16
csrrs x16, fflags, x0
feq.s x18, f13, f19
csrrs x16, fflags, x0
addw x15, x17, x18
fence.i
mulhu x15, x15, x18
fence.i
add x17, x18, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.d x14, f17
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x20, 14
srai x18, x16, 4
c.nop
c.or x13, x13
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 2(x9)
li x10, 2415919044
sd x15, 7(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fcvt.d.wu f17, x20
csrrs x14, fflags, x0
fmsub.s f15, f17, f14, f16, dyn
csrrs x19, fflags, x0
fcvt.s.lu f15, x16, rup
csrrs x20, fflags, x0
mulh x17, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x14, x19, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919070
c.lwsp x14, 16(sp)
li x10, 2415919060
c.sd x13, 16(x10)
fence.i
c.addiw x15, 20
sltiu x15, x17, -1048
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x15
fcvt.d.s f19, f17
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x16, dyn
csrrs x20, fflags, x0
fmv.d.x f13, x17
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x19, x16
fmv.x.w x16, f17
csrrs x13, fflags, x0
c.lui x13, 0xfffe5
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup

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
