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
li x13, 0x14ccfe1b3101c964
li x14, 0x1e4cb58676701781
li x15, 0x85848ec602745691
li x16, 0x210b4e450eab5b78
li x17, 0xe07fa8203626a799
li x18, 0x94898593cfd349c2
li x19, 0x59d6f614568b29b3
li x20, 0xb9d36065e6317622
li x8, 0xb7da123164600ed7
fmv.d.x f13, x8
li x8, 0xaf7e474401482568
fmv.d.x f14, x8
li x8, 0x8c5993a4533bdb01
fmv.d.x f15, x8
li x8, 0x8183f524bdb717b7
fmv.d.x f16, x8
li x8, 0xbbda26b271641f4d
fmv.d.x f17, x8
li x8, 0xba57b4504b7f9800
fmv.d.x f18, x8
li x8, 0x17f5e3bd7b4c73e7
fmv.d.x f19, x8
li x8, 0xaa1f3d08a82c93cb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5ded9f6f4a90e16d
sd x10, 0(x9)
li x10, 0xc25bacfc1f3f1e3e
sd x10, 8(x9)
li x10, 0x7935f5bc516aa43e
sd x10, 16(x9)
li x10, 0x4e3484694aee41bf
sd x10, 24(x9)
li x10, 0x637b08c942b8d462
sd x10, 32(x9)
li x10, 0x91c180cc78e7f0d
sd x10, 40(x9)
li x10, 0xcbd40de100d138f9
sd x10, 48(x9)
li x10, 0xfb47dc6e541e3917
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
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
li x10, 2415919037
c.sw x14, 16(x10)
fmul.d f19, f14, f18, dyn
csrrs x13, fflags, x0
csrrs x18, fflags, x0
sub x19, x18, x13
fence irw, ow
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x20, fflags, x0
fcvt.lu.s x15, f16, rup
csrrs x14, fflags, x0
remw x18, x20, x15
fnmadd.s f13, f19, f13, f19, rup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
xori x13, x16, 814
sltu x20, x20, x13
fsgnjx.s f18, f15, f20
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x17, x15
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 8(sp)
li x11, 2415919036
sw x13, 3(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x20, x15, x15
fadd.d f17, f15, f13, dyn
csrrs x14, fflags, x0
fmadd.d f16, f18, f19, f18, rmm
csrrs x18, fflags, x0
li x12, 2415919054
lw x13, 9(x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x16, 34
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x16, 53
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remu x13, x18, x14
csrrs x13, fflags, x0
fence.i
fcvt.s.l f18, x15, dyn
csrrs x15, fflags, x0
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2415919072
c.ld x15, 0(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x14
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x20, fflags, x0
li x2, 2415919067
c.swsp x17, 4(sp)
fsgnjn.s f20, f18, f17
csrrs x14, fflags, x0
slt x16, x13, x20
fsgnjx.d f17, f15, f19
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x8)
fdiv.s f16, f13, f19, rtz
csrrs x18, fflags, x0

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
