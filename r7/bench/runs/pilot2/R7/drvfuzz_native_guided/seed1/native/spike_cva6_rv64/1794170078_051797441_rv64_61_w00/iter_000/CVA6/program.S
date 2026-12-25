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
li x13, 0x4f3b1329398b1740
li x14, 0xaecc38ce54175b39
li x15, 0x4a89a604d7ff6445
li x16, 0x2a1345321de8a3a7
li x17, 0x56a87096cdc0d18b
li x18, 0x4f428a5c41e7bc45
li x19, 0x636318a5ca6cce13
li x20, 0xe9975e064825828c
li x8, 0xb79ded4fa72dc5af
fmv.d.x f13, x8
li x8, 0x230f210937045824
fmv.d.x f14, x8
li x8, 0xd35b44c856d82dc3
fmv.d.x f15, x8
li x8, 0xa9146d0c0fa71231
fmv.d.x f16, x8
li x8, 0x64664c2988f4c1b3
fmv.d.x f17, x8
li x8, 0xcc4e019f210741e
fmv.d.x f18, x8
li x8, 0x889d3e42b9e4acf5
fmv.d.x f19, x8
li x8, 0x8cadfd2d548ce5e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd947fa85c136df74
sd x10, 0(x9)
li x10, 0xb5569e157198f790
sd x10, 8(x9)
li x10, 0xce482d9464750934
sd x10, 16(x9)
li x10, 0x15cf4010fdc6613c
sd x10, 24(x9)
li x10, 0x35b0ad6743b1bc78
sd x10, 32(x9)
li x10, 0xe24f1161b3228829
sd x10, 40(x9)
li x10, 0x791b60b8e5ea897a
sd x10, 48(x9)
li x10, 0x5cab6be3e5646261
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x17, f19, f19
csrrs x13, fflags, x0
fcvt.w.s x16, f20, dyn
csrrs x16, fflags, x0
fround.d f15, f17, rne
csrrs x14, fflags, x0
li x10, 2415919039
fld f14, 11(x10)
csrrs x14, fflags, x0
fclass.s x16, f15
csrrs x13, fflags, x0
c.xor x14, x14
div x15, x17, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, dyn
csrrs x13, fflags, x0
c.addw x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x16
fence.i
fmv.w.x f14, x19
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f17, f15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x17, mcause, 4
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f19, f17, f17
csrrs x13, fflags, x0
li x2, 2415919045
c.sdsp x17, 0(sp)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 9(x12)
csrrs x20, fflags, x0
fence.i
fence.i
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x14, x15, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 16
fmsub.s f20, f20, f16, f15, dyn
csrrs x17, fflags, x0
c.srli x14, 44
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f17, f17, f14
csrrs x15, fflags, x0
c.mv x13, x20
c.and x15, x15
li x16, 1107460172
csrrs x20, dcsr, x16
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x18, x13
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x17, x19
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x16, f20, f13
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.slli x18, 48
c.slli x14, 15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f16, f14, f17
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x17, x15
fcvt.d.l f13, x16, dyn
csrrs x16, fflags, x0
srli x19, x19, 12
fsgnjx.s f19, f18, f13
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x13, x13
li x9, 2415919066
lb x18, 15(x9)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f15, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f18, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 11(x11)
csrrs x19, fflags, x0
c.ebreak
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 11(x10)
csrrs x19, fflags, x0
fence.i
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 13(x10)
fcvt.d.w f16, x14
csrrs x13, fflags, x0
sllw x18, x16, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x20
add x18, x15, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 48
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x17
subw x18, x18, x18
c.ebreak
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x14, x14, 29
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
divw x16, x18, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x13, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x18
fence.tso
slli x19, x19, 55
slliw x17, x15, 26
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3871148053 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3653215322 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f16, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.sub x15, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x18, -466
fcvt.l.s x13, f13, rup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup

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
