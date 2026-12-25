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
li x13, 0x2c3fcb6ad2492f7b
li x14, 0x59b60f639b2f6f72
li x15, 0xec9b4fa6014e4de2
li x16, 0x294c7c18fae12d31
li x17, 0x967bec4570179028
li x18, 0xbcb5f0a80665a1c3
li x19, 0x6ac83e7a8cfcbaf3
li x20, 0xc9b5559e3f539882
li x8, 0x321ebb360856576b
fmv.d.x f13, x8
li x8, 0x86679320d76a31a3
fmv.d.x f14, x8
li x8, 0x475a5a1f9f580705
fmv.d.x f15, x8
li x8, 0xdea0c353ada77e3f
fmv.d.x f16, x8
li x8, 0x3165523801719759
fmv.d.x f17, x8
li x8, 0xb6a9b3aae631dd0f
fmv.d.x f18, x8
li x8, 0xbe9e4caef15cae61
fmv.d.x f19, x8
li x8, 0xfda7e38d56432b48
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe8eac8cc0782e428
sd x10, 0(x9)
li x10, 0xa02f6949ff09ccf7
sd x10, 8(x9)
li x10, 0xe8f0402881a33de2
sd x10, 16(x9)
li x10, 0x32f76cf503a77ab5
sd x10, 24(x9)
li x10, 0x8f392e8acbec7016
sd x10, 32(x9)
li x10, 0x1f2d30ce51b1e54e
sd x10, 40(x9)
li x10, 0x6dcbdf31ee95643f
sd x10, 48(x9)
li x10, 0x2cc26cad99ab3bf6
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
fsgnj.d f16, f20, f14
csrrs x18, fflags, x0
fmsub.s f18, f16, f16, f16, rmm
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x18, x14
fleq.s x15, f14, f13
csrrs x18, fflags, x0
fence.i
c.addw x15, x14
flt.d x19, f17, f20
csrrs x14, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x18
fence.i
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x18
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 13(x11)
fmadd.s f20, f13, f14, f17, rdn
csrrs x19, fflags, x0
fminm.s f16, f18, f15
csrrs x16, fflags, x0
fadd.d f14, f20, f19, dyn
csrrs x13, fflags, x0
div x14, x17, x16
fence.i
fsgnjx.s f13, f14, f15
csrrs x17, fflags, x0
fleq.d x18, f13, f14
csrrs x17, fflags, x0
fnmsub.s f17, f20, f16, f20, rmm
csrrs x17, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 15(x10)
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x20
c.ebreak
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 9(x11)
srai x16, x15, 9
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x16, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x13, -1253
csrrci x17, dscratch0, 9
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
slliw x18, x17, 0
li x9, 2415919034
c.ld x13, 16(x9)
divuw x13, x17, x14
c.ebreak
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x18, x18
c.ebreak
fnmsub.d f18, f15, f17, f17, rne
csrrs x18, fflags, x0
rem x13, x16, x15
fence.i
c.add x18, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f16, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x18, f16, f17
csrrs x19, fflags, x0
fmsub.d f14, f18, f18, f14, rdn
csrrs x18, fflags, x0
divw x13, x17, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f20, f16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x14, x14
fsqrt.d f13, f14, rtz
csrrs x20, fflags, x0
li x9, 2415919041
lw x14, 0(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x13, 5
flt.d x20, f20, f14
csrrs x14, fflags, x0
li x10, 2415919033
fsw f20, 5(x10)
csrrs x20, fflags, x0
divw x19, x15, x20
fcvt.d.l f14, x20, rdn
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fsgnj.d f20, f18, f20
csrrs x19, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 26
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 19
fence.i
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x19, x16
fnmsub.d f14, f18, f18, f16, rmm
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrci x17, cycle, 16
flt.s x15, f14, f14
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f14, f15, f20
csrrs x16, fflags, x0
li x10, 2415919033
c.lw x15, 0(x10)
csrrsi x20, mcause, 15
fcvt.wu.d x18, f14, rmm
csrrs x19, fflags, x0
c.xor x13, x15
c.or x15, x13
flt.s x17, f19, f14
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x8)
fltq.d x19, f17, f17
csrrs x19, fflags, x0
li x17, -6126058165196142488
csrrs x17, dpc, x17
fence.i
li x12, 2415919037
c.ld x15, 16(x12)
fcvt.lu.d x14, f17, rmm
csrrs x17, fflags, x0
c.ebreak
remuw x16, x18, x18
fcvt.s.l f14, x14, rup
csrrs x19, fflags, x0
srliw x19, x20, 13
fcvt.s.l f20, x17, rmm
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0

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
