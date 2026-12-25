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
li x13, 0x8a09a4984778af31
li x14, 0x13af458db7de9349
li x15, 0xdc0f809328b829fd
li x16, 0x5cb0d558adda4f57
li x17, 0x48c00b02ce8cf912
li x18, 0x550e03a2c4bcd94e
li x19, 0xaabb5027c7a18ab2
li x20, 0xbc41bb79b32427b7
li x8, 0xaa4eb34ec3c5700f
fmv.d.x f13, x8
li x8, 0x72def37237611adf
fmv.d.x f14, x8
li x8, 0x482402916e95a16c
fmv.d.x f15, x8
li x8, 0xef6f7988c70d9e5d
fmv.d.x f16, x8
li x8, 0xf0873dfd35d8bbde
fmv.d.x f17, x8
li x8, 0x3aa67d019e4ce5d2
fmv.d.x f18, x8
li x8, 0x17d05c1732fa332d
fmv.d.x f19, x8
li x8, 0xe82558172f3152f9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf13b6244b27ce033
sd x10, 0(x9)
li x10, 0xd42728de29ac1093
sd x10, 8(x9)
li x10, 0xc2ae036e4803e230
sd x10, 16(x9)
li x10, 0x64970ded9376b81a
sd x10, 24(x9)
li x10, 0xb07ce80d1cda5ded
sd x10, 32(x9)
li x10, 0x44ad4af522c6e6e6
sd x10, 40(x9)
li x10, 0xff3cdaa184d752f4
sd x10, 48(x9)
li x10, 0x3068b4c7ad334a5a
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
divw x19, x15, x16
c.addw x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 27
fmin.s f19, f15, f18
csrrs x15, fflags, x0
c.li x18, 27
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fcvt.s.d f14, f16, dyn
csrrs x18, fflags, x0
srai x13, x17, 6
fence.i
csrrwi x20, mtval2, 17
fnmsub.s f15, f16, f13, f16, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4785205364606933734 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -1184094694478406650 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmin.d f16, f17, f17
csrrs x14, fflags, x0
fnmadd.s f15, f20, f16, f18, dyn
csrrs x13, fflags, x0
fsgnj.d f18, f17, f13
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3445991522 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1065836018 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.s x14, f17, rne
csrrs x15, fflags, x0
c.or x13, x14
mulw x14, x14, x20
fround.d f14, f20, rtz
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 63
fmv.x.d x19, f18
csrrs x20, fflags, x0
xor x18, x20, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x17
fsqrt.d f13, f14, dyn
csrrs x13, fflags, x0
csrrwi x17, time, 17
csrrci x13, fcsr, 19
slti x14, x18, -1153
div x15, x17, x13
remuw x18, x14, x17
fcvt.s.lu f19, x20, rup
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 9(x12)
csrrs x18, fflags, x0
fence ow, rw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -4189597856036626594
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrc x15, mtval, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi16sp sp, 16
li x10, 2415919060
ld x19, 6(x10)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 1(x10)
c.addiw x13, 7
srliw x13, x19, 19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x13, x17, -1292
fnmsub.d f13, f15, f14, f19, dyn
csrrs x15, fflags, x0
fsgnjx.s f16, f15, f19
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, rup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x18, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x2, 2415919049
c.lwsp x16, 8(sp)
subw x14, x13, x14
c.add x19, x14
mulhsu x20, x13, x16
c.li x18, -24
c.lui x19, 0xfffef
mulw x18, x16, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x19, x19
fcvt.s.w f13, x13, rmm
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f20, f17, f15, f14, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
divu x13, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fltq.s x16, f20, f18
csrrs x14, fflags, x0
mulhu x14, x13, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f17, f20, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fence.i
fnmadd.d f19, f16, f20, f17, rdn
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, -17
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 14(x10)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
or x20, x20, x20
fmaxm.d f16, f20, f17
csrrs x18, fflags, x0
csrrsi x19, mscratch, 28
c.srai x14, 62
fcvt.d.w f15, x18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
divuw x14, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.sub x14, x14
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
add x17, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f20, rdn # Post data-sensitive cleanup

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
