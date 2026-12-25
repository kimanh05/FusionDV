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
li x13, 0x8da3d6e7b6643894
li x14, 0x3b61d9f6976602b2
li x15, 0xf0b361e169e2e007
li x16, 0xc0b3c06980102959
li x17, 0xb8b792ec9d27f688
li x18, 0x339be77e21b47432
li x19, 0x7bc47e7055dbede3
li x20, 0x9527a5715e113c58
li x8, 0xc0984ae62c5c4931
fmv.d.x f13, x8
li x8, 0x3e1b74b18b630f62
fmv.d.x f14, x8
li x8, 0x8e98e1040215d842
fmv.d.x f15, x8
li x8, 0xca3df9105d002d54
fmv.d.x f16, x8
li x8, 0x2059af4722b9ca15
fmv.d.x f17, x8
li x8, 0xa5c0bea6ffb517ff
fmv.d.x f18, x8
li x8, 0xf01e27b84c88ddcd
fmv.d.x f19, x8
li x8, 0x700f0ba485584398
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8e768078f52a5e42
sd x10, 0(x9)
li x10, 0xec0e452826febe16
sd x10, 8(x9)
li x10, 0x530108e42c72cf2
sd x10, 16(x9)
li x10, 0x41bb0c833899da2a
sd x10, 24(x9)
li x10, 0x37a82c607c5bfb2d
sd x10, 32(x9)
li x10, 0xd2b031dee940c84f
sd x10, 40(x9)
li x10, 0x17d913268aecf82b
sd x10, 48(x9)
li x10, 0x83aad905466e4f09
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
fcvt.w.s x20, f19, dyn
csrrs x13, fflags, x0
fminm.d f14, f14, f13
csrrs x15, fflags, x0
div x19, x15, x17
li x16, -9065373575877926747
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x15, mtval2, x16
csrrci x18, cycle, 8
li x11, 2415919060
sh x14, 5(x11)
fsqrt.s f18, f18, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3311637562 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2968823160 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, rne
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x16, x14, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, rdn
csrrs x13, fflags, x0
slti x15, x18, 167
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 3(x12)
fdiv.d f16, f14, f15, rmm
csrrs x20, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, rdn
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 0
slliw x18, x14, 0
fle.s x14, f13, f17
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x15, x15
fence.i
fcvt.lu.d x17, f15, rdn
csrrs x16, fflags, x0
fsgnjn.s f19, f13, f16
csrrs x13, fflags, x0
c.lui x17, 0x6
li x2, 2415919032
c.swsp x18, 0(sp)
sra x19, x18, x20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x20, fflags, x0
remu x19, x20, x14
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.or x14, x15
fmsub.s f18, f18, f20, f20, rne
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x16, -1386
srai x15, x16, 35
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
andi x18, x19, -1474
fadd.d f20, f17, f14, rne
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rdn
csrrs x20, fflags, x0
li x17, -7145932605296759950
csrrs x19, time, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.d x18, f18, rne
csrrs x17, fflags, x0
froundnx.s f20, f17, dyn
csrrs x18, fflags, x0
li x11, 2415919040
lh x18, 11(x11)
fsgnjx.d f20, f13, f19
csrrs x19, fflags, x0
divuw x19, x16, x18
fcvt.s.lu f19, x19, rup
csrrs x19, fflags, x0
xor x16, x20, x16
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
add x16, x14, x13
divw x18, x16, x20
fsgnjn.d f15, f14, f14
csrrs x14, fflags, x0
fence.i
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x16, x19
fcvt.l.d x17, f20, dyn
csrrs x19, fflags, x0
fnmsub.d f19, f20, f16, f14, dyn
csrrs x17, fflags, x0
fcvt.l.s x19, f18, rdn
csrrs x17, fflags, x0
fmin.d f14, f14, f13
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x18, x17
fround.s f16, f15, dyn
csrrs x17, fflags, x0
mulw x19, x20, x17
csrrwi x19, frm, 0
c.subw x14, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x18, x18, x15
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x16, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 29
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f17, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f13, f19, rdn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.or x13, x14
csrrwi x19, cycle, 1
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fdiv.s f17, f20, f16, rne
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x14, fflags, x0
fnmsub.s f13, f18, f15, f16, dyn
csrrs x16, fflags, x0
c.sub x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
and x17, x19, x16
mulhsu x18, x18, x13
fnmadd.d f15, f14, f14, f19, dyn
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
