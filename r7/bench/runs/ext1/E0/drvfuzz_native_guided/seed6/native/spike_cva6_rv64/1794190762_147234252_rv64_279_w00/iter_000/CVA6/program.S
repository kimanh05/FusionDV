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
li x13, 0x1448608c50b04b75
li x14, 0x47a0e18d08ecf020
li x15, 0x4e4e14ffd8617446
li x16, 0x198292bca0f06da8
li x17, 0x456007099ad47879
li x18, 0x5bdb7fb5182aa658
li x19, 0xfdc77464c39c295f
li x20, 0x31dabf98ace2325e
li x8, 0x5ae84e41f56c01c9
fmv.d.x f13, x8
li x8, 0x6e99553f8643123b
fmv.d.x f14, x8
li x8, 0xc220c4d69f95cc8d
fmv.d.x f15, x8
li x8, 0x174684e9f78e70a8
fmv.d.x f16, x8
li x8, 0x1aab2421eb374c3b
fmv.d.x f17, x8
li x8, 0x8c2a9da149102f99
fmv.d.x f18, x8
li x8, 0x9327c4cb80d1ba8a
fmv.d.x f19, x8
li x8, 0xda416c4f7b02b88b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x86ab0979dedb742e
sd x10, 0(x9)
li x10, 0x68bae8129364ced4
sd x10, 8(x9)
li x10, 0x21ab6c72afe30c66
sd x10, 16(x9)
li x10, 0xc50b6c68ba7e43cc
sd x10, 24(x9)
li x10, 0xe8094bd4fe52cee5
sd x10, 32(x9)
li x10, 0x35c4d4c40542a252
sd x10, 40(x9)
li x10, 0x91f31a5fbd43d101
sd x10, 48(x9)
li x10, 0xde1e70affd948d14
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
fle.s x17, f14, f14
csrrs x14, fflags, x0
fmsub.d f16, f14, f16, f16, rne
csrrs x19, fflags, x0
slti x13, x13, 658
mulw x16, x18, x14
fsub.s f17, f16, f16, dyn
csrrs x16, fflags, x0
fle.d x19, f14, f15
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f16, f16, f17, dyn
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 56
fcvt.wu.s x18, f18, rdn
csrrs x20, fflags, x0
mulhsu x14, x19, x17
fsub.d f19, f13, f14, rtz
csrrs x14, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x18, x14
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x14
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.slli x16, 17
rem x15, x17, x14
sraiw x15, x17, 31
fmul.d f20, f13, f13, dyn
csrrs x16, fflags, x0
fsub.d f20, f13, f16, dyn
csrrs x17, fflags, x0
froundnx.d f16, f16, rmm
csrrs x20, fflags, x0
c.lui x16, 0xfffe6
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x16, x13
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x12)
fence.i
li x2, 2415919069
c.swsp x14, 16(sp)
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rmm
csrrs x16, fflags, x0
fcvtmod.w.d x20, f14, rtz
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x17
xori x15, x18, -187
li x12, 2415919034
c.ld x13, 0(x12)
srli x14, x17, 7
fli.s f20, 32768.0
csrrs x13, fflags, x0
li x2, 2415919046
c.sdsp x14, 0(sp)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 4(sp)
fence.i
fround.d f15, f20, rdn
csrrs x15, fflags, x0
li x17, -6253386349693027917
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x17, instret, x17
fmaxm.d f14, f19, f18
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x15, rdn
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919045
c.lwsp x15, 0(sp)
c.nop
mulhsu x18, x13, x14
li x8, 2415919065
c.ld x14, 8(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f14, f17, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 15(x8)
fround.d f16, f17, rtz
csrrs x19, fflags, x0
mulhu x17, x16, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f17, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x15, fflags, x0
csrrci x18, dscratch1, 10
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 14(x12)
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f18, f16, f13, f19, rup
csrrs x13, fflags, x0
fmadd.s f14, f20, f13, f18, rup
csrrs x17, fflags, x0
li x10, 2415919066
sw x17, 3(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x15, x20, 20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x20
csrrsi x14, mcause, 12
li x11, 2415919066
fsw f16, 5(x11)
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 44
mulhsu x19, x19, x18
fence.i
li x12, 2415919053
lhu x17, 6(x12)
li x2, 2415919039
c.swsp x16, 8(sp)
fcvt.l.s x14, f17, rtz
csrrs x15, fflags, x0
fleq.d x14, f17, f13
csrrs x14, fflags, x0
fence.i
fence.i
fmv.w.x f20, x13
csrrs x16, fflags, x0
fnmadd.d f16, f18, f18, f16, rtz
csrrs x20, fflags, x0
fadd.d f14, f18, f17, rmm
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x20
csrrwi x16, time, 20
add x14, x18, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, dyn
csrrs x15, fflags, x0
fcvt.wu.d x13, f19, rup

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
