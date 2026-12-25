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
li x13, 0xc790d2f7a02f4557
li x14, 0x7e06067ce7d3e551
li x15, 0x58c32294ca30ec84
li x16, 0xd3d3d23df4ae2fc1
li x17, 0xe7988b1bc196e308
li x18, 0x7737bfb7127ae7f5
li x19, 0x7a81699f4d0699a5
li x20, 0x6848df3f4c8dc032
li x8, 0x2ae0ef40dedbd4d8
fmv.d.x f13, x8
li x8, 0xbe8fc4dc33407865
fmv.d.x f14, x8
li x8, 0xca061f51deb18caa
fmv.d.x f15, x8
li x8, 0xdc6faa8d05076b7d
fmv.d.x f16, x8
li x8, 0x8d205fb6ee82775e
fmv.d.x f17, x8
li x8, 0x494350d2aa4c72f1
fmv.d.x f18, x8
li x8, 0xf7cf4befda9c59a2
fmv.d.x f19, x8
li x8, 0xd7454485dfea9724
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x368f325ab19d837e
sd x10, 0(x9)
li x10, 0x721d94c5565e1bb2
sd x10, 8(x9)
li x10, 0x6984266a4d6fe2cf
sd x10, 16(x9)
li x10, 0xd5060c2e9fce2de6
sd x10, 24(x9)
li x10, 0x9c8629740c12de94
sd x10, 32(x9)
li x10, 0xef81bbcdea611eb6
sd x10, 40(x9)
li x10, 0x420a12f3a9bfa422
sd x10, 48(x9)
li x10, 0x1480ff72a35b1593
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
divuw x18, x17, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 0(x8)
csrrs x15, fflags, x0
addw x19, x13, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x15, x19, x17
fcvt.s.wu f15, x17, rdn
csrrs x19, fflags, x0
li x9, 2415919041
fsw f16, 15(x9)
csrrs x14, fflags, x0
c.xor x14, x15
c.addi16sp sp, 16
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x15, x19, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.s x14, f13, rdn
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1598992652226178692 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -5896253796725266371 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x13, rmm
csrrs x19, fflags, x0
fnmsub.d f14, f18, f18, f17, dyn
csrrs x15, fflags, x0
fence.i
li x16, 608082731588858292
csrrc x17, cycle, x16
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x13, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence ow, rw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x16, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x10)
fsgnjn.d f14, f16, f17
csrrs x15, fflags, x0
froundnx.d f14, f20, rmm
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f20, f15, dyn
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.l.d x17, f15, rmm
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x14, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, dyn
csrrs x16, fflags, x0
li x8, 2415919041
fsw f16, 5(x8)
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f19, f20, f15
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 63
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x16
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x14, x15, 14
fcvt.l.s x17, f19, dyn
csrrs x18, fflags, x0
sra x15, x20, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x19, fflags, x0
li x9, 2415919041
fsw f19, 13(x9)
csrrs x13, fflags, x0
c.lui x14, 0xfffec
li x19, -1 # SDModel boundary_value: integer boundary operand
sll x20, x19, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x15
c.mv x18, x14
fsgnj.s f18, f19, f19
csrrs x14, fflags, x0
fence.i
fltq.s x20, f20, f16
csrrs x16, fflags, x0
c.li x13, -6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f18, f14, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x14
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8423672053049820555 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x17, x17
fdiv.s f19, f16, f17, rup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f15, f18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x18, 2
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x15, x14
fence.i
li x9, 2415919071
c.sd x13, 16(x9)
mul x15, x13, x17
fmsub.s f16, f14, f19, f17, rdn
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x20, f17, rup
csrrs x13, fflags, x0
fence.i
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x9)
fle.d x14, f14, f18
csrrs x13, fflags, x0
divw x18, x20, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x18, 189
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 12
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x20
fdiv.d f17, f16, f16, dyn
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x18, x16, 49
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x13
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
fli.d f15, inf
csrrs x13, fflags, x0
srl x15, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f18, f19, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0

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
